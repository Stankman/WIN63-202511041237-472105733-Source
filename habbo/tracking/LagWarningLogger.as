package com.sulake.habbo.tracking
{
   import _SafePkg_296._SafeCls_364;
   
   public class LagWarningLogger
   {
      
      private var _SafeStr_3680:int;
      
      private var _SafeStr_3736:int;
      
      private var _habboTracking:HabboTracking;
      
      public function LagWarningLogger(param1:HabboTracking)
      {
         super();
         _habboTracking = param1;
      }
      
      public function chatLagDetected(param1:int) : void
      {
         if(!enabled || warningInterval <= 0)
         {
            return;
         }
         _SafeStr_3736 = _SafeStr_3736 + 1;
         reportWarningsAsNeeded(param1);
      }
      
      public function update(param1:int) : void
      {
         reportWarningsAsNeeded(param1);
      }
      
      private function reportWarningsAsNeeded(param1:int) : void
      {
         var _loc2_:_SafeCls_364 = null;
         if(_SafeStr_3736 == 0)
         {
            return;
         }
         if(_SafeStr_3680 == 0 || param1 - _SafeStr_3680 > warningInterval)
         {
            _loc2_ = new _SafeCls_364(_SafeStr_3736);
            _habboTracking.send(_loc2_);
            _SafeStr_3680 = param1;
            _SafeStr_3736 = 0;
         }
      }
      
      private function get enabled() : Boolean
      {
         return _habboTracking.getBoolean("lagWarningLog.enabled");
      }
      
      private function get warningInterval() : int
      {
         return _habboTracking.getInteger("lagWarningLog.interval.seconds",10) * 1000;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_364 = "_-F20"
 * @identifier _SafePkg_296 = "_-x1E"
 * @identifier _SafeStr_3680 = "_-92p"
 * @identifier _SafeStr_3736 = "_-v11"
 */
