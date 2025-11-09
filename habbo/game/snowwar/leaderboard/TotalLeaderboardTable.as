package com.sulake.habbo.game.snowwar.leaderboard
{
   import _SafePkg_251.Game2GetTotalLeaderboardComposer;
   import _SafePkg_1460._SafeCls_2053;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.habbo.game.snowwar.SnowWarEngine;
   
   public class TotalLeaderboardTable extends LeaderboardTable
   {
      
      private var _ownEntry:_SafeCls_2053;
      
      public function TotalLeaderboardTable(param1:SnowWarEngine)
      {
         super(param1);
         _SafeStr_6700 -= 1;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _ownEntry = null;
      }
      
      override public function addEntries(param1:Array, param2:int) : void
      {
         _ownEntry = param1.pop();
         super.addEntries(param1,param2);
      }
      
      override protected function getMessageComposer(param1:int, param2:int, param3:int) : IMessageComposer
      {
         return new Game2GetTotalLeaderboardComposer(param1,param2,param3,_SafeStr_6700,_SafeStr_7265);
      }
      
      override public function getVisibleEntries() : Array
      {
         var _loc1_:Array = super.getVisibleEntries();
         if(_ownEntry)
         {
            _loc1_.push(_ownEntry);
         }
         return _loc1_;
      }
      
      override protected function initializeList() : void
      {
         _SafeStr_6633 = 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2053 = "_-71a"
 * @identifier _SafePkg_251 = "_-G1S"
 * @identifier _SafePkg_1460 = "_-KJ"
 * @identifier _SafeStr_6633 = "_-Hx"
 * @identifier _SafeStr_6700 = "_-f5"
 * @identifier _SafeStr_7265 = "_-FE"
 */
