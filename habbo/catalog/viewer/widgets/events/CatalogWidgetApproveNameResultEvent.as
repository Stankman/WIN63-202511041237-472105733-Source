package com.sulake.habbo.catalog.viewer.widgets.events
{
   import flash.events.Event;
   
   public class CatalogWidgetApproveNameResultEvent extends Event
   {
      
      private var _SafeStr_2263:int;
      
      private var _nameValidationInfo:String;
      
      public function CatalogWidgetApproveNameResultEvent(param1:int, param2:String, param3:Boolean = false, param4:Boolean = false)
      {
         super("CWE_APPROVE_RESULT",param3,param4);
         _SafeStr_2263 = param1;
         _nameValidationInfo = param2;
      }
      
      public function get result() : int
      {
         return _SafeStr_2263;
      }
      
      public function get nameValidationInfo() : String
      {
         return _nameValidationInfo;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2263 = "_-32D"
 */
