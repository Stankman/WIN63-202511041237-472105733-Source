package com.sulake.habbo.catalog.viewer.widgets.events
{
   import flash.events.Event;
   
   public class SetExtraPurchaseParameterEvent extends Event
   {
      
      private var _SafeStr_2329:String;
      
      public function SetExtraPurchaseParameterEvent(param1:String, param2:Boolean = false, param3:Boolean = false)
      {
         super("CWE_SET_EXTRA_PARM",param2,param3);
         _SafeStr_2329 = param1;
      }
      
      public function get parameter() : String
      {
         return _SafeStr_2329;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2329 = "_-a1Y"
 */
