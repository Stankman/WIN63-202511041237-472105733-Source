package com.sulake.habbo.game.snowwar.leaderboard
{
   import _SafePkg_251.Game2GetFriendsLeaderboardComposer;
   import _SafePkg_1460._SafeCls_2053;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.habbo.game.snowwar.SnowWarEngine;
   
   public class LeaderboardTable
   {
      
      public static const SCROLL_DOWN:int = 0;
      
      public static const SCROLL_UP:int = 1;
      
      protected var _SafeStr_6568:SnowWarEngine;
      
      protected var _SafeStr_10591:Boolean;
      
      protected var _SafeStr_9220:int;
      
      protected var _SafeStr_2692:int = -1;
      
      protected var _disposed:Boolean;
      
      protected var _SafeStr_2203:Array;
      
      protected var _SafeStr_6633:int = -1;
      
      protected var _SafeStr_2747:int;
      
      protected var _SafeStr_6700:int = 8;
      
      protected var _SafeStr_7265:int = 50;
      
      protected var _SafeStr_6893:Boolean = true;
      
      protected var _SafeStr_9286:int;
      
      public function LeaderboardTable(param1:SnowWarEngine)
      {
         super();
         _SafeStr_6568 = param1;
         _SafeStr_9220 = _SafeStr_6568.sessionDataManager.userId;
         _SafeStr_6700 = _SafeStr_6568.config.getInteger("games.highscores.viewSize",8);
         _SafeStr_7265 = _SafeStr_6568.config.getInteger("games.highscores.windowSize",50);
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         disposeTable();
         _SafeStr_6568 = null;
         _SafeStr_2203 = null;
         _disposed = true;
      }
      
      public function disposeTable() : void
      {
         _SafeStr_6633 = -1;
         _SafeStr_2203 = null;
         _SafeStr_2747 = -1;
         _SafeStr_6893 = true;
      }
      
      public function addEntries(param1:Array, param2:int) : void
      {
         _SafeStr_2747 = param2;
         if(!_SafeStr_2203)
         {
            _SafeStr_2203 = param1;
            initializeList();
         }
         else
         {
            _SafeStr_2203 = param1;
            updateCurrentIndex();
         }
         _SafeStr_6893 = false;
      }
      
      public function addGroupEntries(param1:Array, param2:int, param3:int) : void
      {
         _SafeStr_2692 = param3;
         _SafeStr_2747 = param2;
         if(!_SafeStr_2203)
         {
            _SafeStr_2203 = param1;
            initializeList();
         }
         else
         {
            _SafeStr_2203 = param1;
            updateCurrentIndex();
         }
         _SafeStr_6893 = false;
      }
      
      protected function initializeList() : void
      {
         var _loc3_:int = 0;
         var _loc1_:* = false;
         var _loc2_:* = 0;
         _loc3_ = 0;
         while(_loc3_ < _SafeStr_2203.length)
         {
            _loc1_ = (_SafeStr_2203[_loc3_] as _SafeCls_2053).gender == "g";
            if(!_loc1_ && (_SafeStr_2203[_loc3_] as _SafeCls_2053).userId == _SafeStr_9220)
            {
               _loc2_ = _loc3_;
               break;
            }
            if(_loc1_ && (_SafeStr_2203[_loc3_] as _SafeCls_2053).userId == _SafeStr_2692)
            {
               _loc2_ = _loc3_;
               break;
            }
            _loc3_++;
         }
         if(_loc2_ >= _SafeStr_6700)
         {
            _SafeStr_6633 = _loc2_ - _SafeStr_6700 / 2;
         }
         else
         {
            _SafeStr_6633 = 0;
         }
      }
      
      private function updateCurrentIndex() : void
      {
         if(_SafeStr_6633 < 0)
         {
            _SafeStr_6633 += _SafeStr_7265;
         }
         else
         {
            _SafeStr_6633 -= _SafeStr_7265;
         }
      }
      
      public function isInitialized() : Boolean
      {
         return _SafeStr_2203 != null;
      }
      
      public function scrollUp() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:IMessageComposer = null;
         if(_SafeStr_6893)
         {
            return false;
         }
         _SafeStr_6633 -= _SafeStr_6700;
         if(_SafeStr_6633 < 0)
         {
            if(_SafeStr_2203[0].rank > 1)
            {
               _loc2_ = Math.max(1,_SafeStr_2203[0].rank - _SafeStr_7265);
               _loc1_ = getMessageComposer(_SafeStr_9286,_loc2_,1);
               _SafeStr_6568.communication.connection.send(_loc1_);
               _SafeStr_6893 = true;
               return false;
            }
            _SafeStr_6633 = 0;
         }
         return true;
      }
      
      protected function getMessageComposer(param1:int, param2:int, param3:int) : IMessageComposer
      {
         return new Game2GetFriendsLeaderboardComposer(param1,param2,param3,_SafeStr_6700,_SafeStr_7265);
      }
      
      public function scrollDown() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:IMessageComposer = null;
         if(_SafeStr_6893)
         {
            return false;
         }
         _SafeStr_6633 += _SafeStr_6700;
         if(_SafeStr_6633 + _SafeStr_6700 >= _SafeStr_2203.length)
         {
            if(_SafeStr_2203[_SafeStr_2203.length - 1].rank < _SafeStr_2747)
            {
               _loc2_ = _SafeStr_2203[_SafeStr_2203.length - 1].rank + 1;
               _loc1_ = getMessageComposer(_SafeStr_9286,_loc2_,0);
               _SafeStr_6568.communication.connection.send(_loc1_);
               _SafeStr_6893 = true;
               return false;
            }
         }
         return true;
      }
      
      public function revertToDefaultView(param1:int) : void
      {
         disposeTable();
         var _loc2_:IMessageComposer = getMessageComposer(param1,-1,0);
         _SafeStr_6568.communication.connection.send(_loc2_);
         _SafeStr_6893 = true;
         _SafeStr_9286 = param1;
      }
      
      public function getVisibleEntries() : Array
      {
         var _loc2_:int = 0;
         var _loc1_:Array = [];
         if(!_SafeStr_2203)
         {
            return _loc1_;
         }
         var _loc3_:int = Math.min(_SafeStr_2203.length,_SafeStr_6633 + _SafeStr_6700);
         _loc2_ = _SafeStr_6633;
         while(_loc2_ < _loc3_)
         {
            _loc1_.push(_SafeStr_2203[_loc2_]);
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function canScrollUp() : Boolean
      {
         if(_SafeStr_6893 || !_SafeStr_2203 || _SafeStr_2203.length == 0)
         {
            return false;
         }
         if(_SafeStr_2203[0].rank == 1 && _SafeStr_6633 <= 0)
         {
            return false;
         }
         return true;
      }
      
      public function canScrollDown() : Boolean
      {
         if(_SafeStr_6893 || !_SafeStr_2203 || _SafeStr_2203.length == 0)
         {
            return false;
         }
         if(_SafeStr_2203[_SafeStr_2203.length - 1].rank >= _SafeStr_2747 && _SafeStr_6633 + _SafeStr_6700 >= _SafeStr_2203.length)
         {
            return false;
         }
         return true;
      }
      
      public function get viewSize() : int
      {
         return _SafeStr_6700;
      }
      
      public function get favouriteGroupId() : int
      {
         return _SafeStr_2692;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2053 = "_-71a"
 * @identifier _SafePkg_251 = "_-G1S"
 * @identifier _SafePkg_1460 = "_-KJ"
 * @identifier _SafeStr_2203 = "_-Rm"
 * @identifier _SafeStr_2692 = "_-qt"
 * @identifier _SafeStr_2747 = "_-dz"
 * @identifier _SafeStr_6568 = "_-Yr"
 * @identifier _SafeStr_6633 = "_-Hx"
 * @identifier _SafeStr_6700 = "_-f5"
 * @identifier _SafeStr_6893 = "_-61U"
 * @identifier _SafeStr_7265 = "_-FE"
 * @identifier _SafeStr_9220 = "_-41d"
 * @identifier _SafeStr_9286 = "_-ZC"
 * @identifier _SafeStr_10591 = "_-N1h"
 */
