package com.sulake.habbo.tracking
{
   public class ToolbarClickTracker
   {
      
      private var _tracking:HabboTracking;
      
      private var _SafeStr_9348:int = 0;
      
      public function ToolbarClickTracker(param1:HabboTracking)
      {
         super();
         _tracking = param1;
      }
      
      public function track(param1:String) : void
      {
         if(!_tracking.getBoolean("toolbar.tracking.enabled"))
         {
            return;
         }
         _SafeStr_9348 = _SafeStr_9348 + 1;
         if(_SafeStr_9348 <= _tracking.getInteger("toolbar.tracking.max.events",100))
         {
            _tracking.trackGoogle("toolbar",param1);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_9348 = "_-f1n"
 */
