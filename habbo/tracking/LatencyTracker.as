package com.sulake.habbo.tracking
{
   import _SafePkg_1597._SafeCls_1596;
   import _SafePkg_1085._SafeCls_1084;
   import _SafePkg_296._SafeCls_604;
   import _SafePkg_296._SafeCls_662;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_58;
   import flash.utils.getTimer;
   
   public class LatencyTracker implements _SafeCls_47
   {
      
      private var _SafeStr_2288:Boolean = false;
      
      private var _SafeStr_9020:int = 0;
      
      private var _SafeStr_9132:int = 0;
      
      private var _SafeStr_9224:int = 0;
      
      private var _SafeStr_10064:int = 0;
      
      private var _lastTestTime:int = 0;
      
      private var _SafeStr_9258:int = 0;
      
      private var _SafeStr_6787:Array;
      
      private var _SafeStr_7460:_SafeCls_58;
      
      private var _habboTracking:HabboTracking;
      
      public function LatencyTracker(param1:HabboTracking)
      {
         super();
         _habboTracking = param1;
      }
      
      public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         _SafeStr_2288 = false;
         if(_SafeStr_7460 != null)
         {
            _SafeStr_7460.dispose();
            _SafeStr_7460 = null;
         }
         _SafeStr_6787 = null;
         _habboTracking = null;
      }
      
      public function init() : void
      {
         _SafeStr_9132 = _habboTracking.getInteger("latencytest.interval",20000);
         _SafeStr_9224 = _habboTracking.getInteger("latencytest.report.index",100);
         _SafeStr_10064 = _habboTracking.getInteger("latencytest.report.delta",3);
         if(_SafeStr_9132 < 1)
         {
            return;
         }
         _SafeStr_7460 = new _SafeCls_58();
         _SafeStr_6787 = [];
         _SafeStr_2288 = true;
      }
      
      public function update(param1:uint, param2:int) : void
      {
         if(!_SafeStr_2288)
         {
            return;
         }
         if(param2 - _lastTestTime > _SafeStr_9132)
         {
            testLatency();
         }
      }
      
      private function testLatency() : void
      {
         _lastTestTime = getTimer();
         _SafeStr_7460.add(_SafeStr_9020,_lastTestTime);
         _habboTracking.send(new _SafeCls_604(_SafeStr_9020));
         _SafeStr_9020 = _SafeStr_9020 + 1;
      }
      
      public function onPingResponse(param1:_SafeCls_1084) : void
      {
         var _loc7_:int = 0;
         var _loc2_:int = 0;
         var _loc10_:int = 0;
         var _loc8_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         if(_SafeStr_7460 == null || _SafeStr_6787 == null)
         {
            return;
         }
         var _loc4_:_SafeCls_1596 = param1.getParser();
         var _loc9_:int = _SafeStr_7460.getValue(_loc4_.requestId);
         _SafeStr_7460.remove(_loc4_.requestId);
         var _loc6_:int = getTimer() - _loc9_;
         _SafeStr_6787.push(_loc6_);
         if(_SafeStr_6787.length == _SafeStr_9224 && _SafeStr_9224 > 0)
         {
            _loc7_ = 0;
            _loc2_ = 0;
            _loc10_ = 0;
            _loc8_ = 0;
            while(_loc8_ < _SafeStr_6787.length)
            {
               _loc7_ += _SafeStr_6787[_loc8_];
               _loc8_++;
            }
            _loc5_ = _loc7_ / _SafeStr_6787.length;
            _loc8_ = 0;
            while(_loc8_ < _SafeStr_6787.length)
            {
               if(_SafeStr_6787[_loc8_] < _loc5_ * 2)
               {
                  _loc2_ += _SafeStr_6787[_loc8_];
                  _loc10_++;
               }
               _loc8_++;
            }
            if(_loc10_ == 0)
            {
               _SafeStr_6787 = [];
               return;
            }
            _loc3_ = _loc2_ / _loc10_;
            if(Math.abs(_loc5_ - _SafeStr_9258) > _SafeStr_10064 || _SafeStr_9258 == 0)
            {
               _SafeStr_9258 = _loc5_;
               var _loc11_:_SafeCls_662 = new _SafeCls_662(_loc5_,_loc3_,_SafeStr_6787.length);
               _habboTracking.send(null);
            }
            _SafeStr_6787 = [];
         }
      }
      
      public function get disposed() : Boolean
      {
         return _habboTracking == null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_604 = "_-314"
 * @identifier _SafeCls_662 = "_-X10"
 * @identifier _SafeCls_1084 = "_-y1B"
 * @identifier _SafeCls_1596 = "_-B28"
 * @identifier _SafePkg_296 = "_-x1E"
 * @identifier _SafePkg_1085 = "_-w1S"
 * @identifier _SafePkg_1597 = "_-M1w"
 * @identifier _SafeStr_2288 = "_-6c"
 * @identifier _SafeStr_6787 = "_-q19"
 * @identifier _SafeStr_7460 = "_-T11"
 * @identifier _SafeStr_9020 = "_-Xq"
 * @identifier _SafeStr_9132 = "_-91b"
 * @identifier _SafeStr_9224 = "_-RR"
 * @identifier _SafeStr_9258 = "_-nL"
 * @identifier _SafeStr_10064 = "_-z2"
 */
