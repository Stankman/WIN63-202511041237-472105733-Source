package com.sulake.habbo.game.snowwar.arena
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.habbo.game.snowwar.SnowWarEngine;
   import com.sulake.habbo.game.snowwar._SafeCls_6195;
   
   public class SynchronizedGameArena implements _SafeCls_47
   {
      
      private var _SafeStr_6568:SnowWarEngine;
      
      private var _SafeStr_7098:Array;
      
      protected var _SafeStr_3062:int;
      
      private var _SafeStr_6937:int;
      
      private var _SafeStr_10173:int = 1;
      
      private var _SafeStr_8933:_SafeCls_6194;
      
      private var _SafeStr_7930:_SafeCls_6244;
      
      private var _checkSums:_SafeCls_58;
      
      private var _SafeStr_2472:Boolean = false;
      
      private var _SafeStr_9000:Boolean = false;
      
      private var _numberOfTeams:int;
      
      private var _SafeStr_3379:Array;
      
      public function SynchronizedGameArena()
      {
         super();
      }
      
      public function dispose() : void
      {
         _SafeStr_2472 = true;
         _SafeStr_6568 = null;
         _SafeStr_7098 = null;
         _SafeStr_8933 = null;
         if(_SafeStr_7930 != null)
         {
            _SafeStr_7930.dispose();
            _SafeStr_7930 = null;
         }
         _checkSums = null;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      public function initialize(param1:SnowWarEngine, param2:int) : void
      {
         _SafeStr_6568 = param1;
         _SafeStr_8933 = new _SafeCls_6195();
         _checkSums = new _SafeCls_58();
         _SafeStr_7098 = [];
         _numberOfTeams = param2;
         _SafeStr_3062 = 0;
         _SafeStr_6937 = 0;
         _SafeStr_7098[_SafeStr_3062] = initEmptyEventQueue();
         _checkSums = new _SafeCls_58();
         resetTeamScores();
      }
      
      public function get gameEngine() : SnowWarEngine
      {
         return _SafeStr_6568;
      }
      
      public function pulse() : void
      {
         gamePulse();
      }
      
      public function gamePulse() : void
      {
         var _loc1_:Array = null;
         var _loc4_:ISynchronizedGameEvent = null;
         if(HabboGamesCom.logEnabled)
         {
            HabboGamesCom.log("Turn " + _SafeStr_3062 + " subturn " + (_SafeStr_6937 + 1) + "/" + getNumberOfSubTurns());
         }
         var _loc3_:_SafeCls_6194 = _SafeCls_6194(getCurrentStage());
         var _loc2_:Array = _SafeStr_7098[_SafeStr_3062];
         if(_loc2_)
         {
            _loc1_ = _loc2_[_SafeStr_6937];
            while(_loc1_.length > 0)
            {
               _loc4_ = _loc1_.shift() as ISynchronizedGameEvent;
               if(HabboGamesCom.logEnabled)
               {
                  HabboGamesCom.log("GameInstance::gameTurn: applying event " + _loc4_ + " turn " + _SafeStr_3062 + " subturn " + (_SafeStr_6937 + 1) + "/" + getNumberOfSubTurns());
               }
               _loc4_.apply(_loc3_);
            }
         }
         if(!_SafeStr_9000)
         {
            _loc3_.subturn();
         }
         if(_SafeStr_6937 >= getNumberOfSubTurns() - 1)
         {
            if(_SafeStr_3062 % _SafeStr_10173 == 0)
            {
               _checkSums[_SafeStr_3062] = getCurrentStage().calculateChecksum(_SafeStr_3062);
            }
            _SafeStr_3062 = _SafeStr_3062 + 1;
            _SafeStr_9000 = false;
            if(HabboGamesCom.logEnabled)
            {
               HabboGamesCom.log("Turn:" + _SafeStr_3062);
            }
         }
         _SafeStr_6937 = _SafeStr_6937 + 1;
         if(_SafeStr_6937 >= getNumberOfSubTurns())
         {
            _SafeStr_6937 = 0;
         }
      }
      
      public function addGameEvent(param1:int, param2:int, param3:ISynchronizedGameEvent) : void
      {
         var _loc4_:Array = _SafeStr_7098[param1];
         if(_loc4_ == null)
         {
            _loc4_ = initEmptyEventQueue();
            _SafeStr_7098[param1] = _loc4_;
         }
         _loc4_[param2].push(param3);
         if(HabboGamesCom.logEnabled)
         {
            HabboGamesCom.log("Add game event: " + param3 + " (subturn/turn): " + param2 + "/" + param1);
         }
      }
      
      public function debugEventQueue() : void
      {
         var _loc5_:int = 0;
         var _loc1_:Array = null;
         var _loc6_:int = 0;
         var _loc4_:Array = null;
         var _loc2_:String = "";
         _loc5_ = 0;
         while(_loc5_ < _SafeStr_7098.length)
         {
            _loc1_ = _SafeStr_7098[_loc5_];
            if(_loc1_ != null)
            {
               _loc6_ = 0;
               while(_loc6_ < getNumberOfSubTurns())
               {
                  _loc4_ = _loc1_[_loc6_];
                  if(_loc4_.length != 0)
                  {
                     _loc2_ += _loc5_ + " (" + _loc6_ + ") : ";
                     for each(var _loc3_ in _loc4_)
                     {
                        _loc2_ += _loc3_;
                     }
                     _loc2_ += "\n";
                  }
                  _loc6_++;
               }
            }
            _loc5_++;
         }
         HabboGamesCom.log(_loc2_);
      }
      
      public function getNumberOfSubTurns() : int
      {
         return this.getExtension().getNumberOfSubTurns();
      }
      
      public function getTurnNumber() : int
      {
         return _SafeStr_3062;
      }
      
      public function get subturn() : int
      {
         return _SafeStr_6937;
      }
      
      public function getCurrentStage() : _SafeCls_6194
      {
         return _SafeStr_8933;
      }
      
      public function getExtension() : _SafeCls_6244
      {
         return _SafeStr_7930;
      }
      
      public function setExtension(param1:_SafeCls_6244) : void
      {
         _SafeStr_7930 = param1;
         param1.gameArena = this;
      }
      
      public function getCheckSum(param1:int) : int
      {
         return _checkSums[param1];
      }
      
      public function seekToTurn(param1:int, param2:int) : void
      {
         _SafeStr_3062 = param1;
         _SafeStr_6937 = 0;
         _checkSums[param1] = param2;
         _SafeStr_7098 = [];
         _SafeStr_7098[_SafeStr_3062] = initEmptyEventQueue();
         _SafeStr_9000 = true;
      }
      
      private function initEmptyEventQueue() : Array
      {
         var _loc1_:int = 0;
         var _loc2_:Array = [];
         _loc1_ = 0;
         while(_loc1_ < getNumberOfSubTurns())
         {
            _loc2_[_loc1_] = [];
            _loc1_++;
         }
         return _loc2_;
      }
      
      public function get numberOfTeams() : int
      {
         return _numberOfTeams;
      }
      
      private function resetTeamScores() : void
      {
         _SafeStr_3379 = [];
         var _loc1_:int = 0;
         while(0 < _numberOfTeams)
         {
            _SafeStr_3379[0] = 0;
            _loc1_++;
         }
      }
      
      public function addTeamScore(param1:int, param2:int) : void
      {
         if(param1 > 0 && param1 <= _numberOfTeams)
         {
            var _loc3_:* = param1 - 1;
            var _loc4_:* = _SafeStr_3379[_loc3_] + param2;
            _SafeStr_3379[_loc3_] = _loc4_;
         }
      }
      
      public function getTeamScores() : Array
      {
         return _SafeStr_3379;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_6194 = "_-lv"
 * @identifier _SafeCls_6195 = "_-u1q"
 * @identifier _SafeCls_6244 = "_-61E"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_3062 = "_-nD"
 * @identifier _SafeStr_3379 = "_-lF"
 * @identifier _SafeStr_6568 = "_-Yr"
 * @identifier _SafeStr_6937 = "_-nU"
 * @identifier _SafeStr_7098 = "_-3d"
 * @identifier _SafeStr_7930 = "_-kt"
 * @identifier _SafeStr_8933 = "_-O2X"
 * @identifier _SafeStr_9000 = "_-E27"
 * @identifier _SafeStr_10173 = "_-M11"
 */
