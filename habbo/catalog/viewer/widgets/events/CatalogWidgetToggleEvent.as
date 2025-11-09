package com.sulake.habbo.catalog.viewer.widgets.events
{
   import flash.events.Event;
   
   public class CatalogWidgetToggleEvent extends Event
   {
      
      private var _SafeStr_9838:String;
      
      private var _SafeStr_2628:Boolean;
      
      public function CatalogWidgetToggleEvent(param1:String, param2:Boolean, param3:Boolean = false, param4:Boolean = false)
      {
         super("CWE_TOGGLE",param3,param4);
         _SafeStr_9838 = param1;
         _SafeStr_2628 = param2;
      }
      
      public function get widgetId() : String
      {
         return _SafeStr_9838;
      }
      
      public function get enabled() : Boolean
      {
         return _SafeStr_2628;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2628 = "_-51a"
 * @identifier _SafeStr_9838 = "_-q1w"
 */
