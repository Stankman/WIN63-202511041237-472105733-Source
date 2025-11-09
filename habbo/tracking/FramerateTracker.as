package com.sulake.habbo.tracking
{
   public class FramerateTracker
   {
      
      private var _SafeStr_8701:int;
      
      private var _SafeStr_7612:int;
      
      private var _SafeStr_7153:Number;
      
      private var _SafeStr_9162:int;
      
      private var _habboTracking:HabboTracking;
      
      public function FramerateTracker(param1:HabboTracking)
      {
         super();
         _habboTracking = param1;
      }
      
      public function get frameRate() : int
      {
         return Math.round(1000 / _SafeStr_7153);
      }
      
      public function trackUpdate(param1:uint, param2:int) : void
      {
         var _loc3_:Number = NaN;
         _SafeStr_7612 = _SafeStr_7612 + 1;
         if(_SafeStr_7612 == 1)
         {
            _SafeStr_7153 = param1;
            _SafeStr_8701 = param2;
         }
         else
         {
            _loc3_ = _SafeStr_7612;
            _SafeStr_7153 = _SafeStr_7153 * (_loc3_ - 1) / _loc3_ + param1 / _loc3_;
         }
         if(param2 - _SafeStr_8701 >= _habboTracking.getInteger("tracking.framerate.reportInterval.seconds",300) * 1000)
         {
            _SafeStr_7612 = 0;
            if(_SafeStr_9162 < _habboTracking.getInteger("tracking.framerate.maximumEvents",5))
            {
               _habboTracking.trackGoogle("performance","averageFramerate",frameRate);
               _SafeStr_9162 = _SafeStr_9162 + 1;
               _SafeStr_8701 = param2;
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_7153 = "_-ax"
 * @identifier _SafeStr_7612 = "_-2j"
 * @identifier _SafeStr_8701 = "_-PJ"
 * @identifier _SafeStr_9162 = "_-V8"
 */
