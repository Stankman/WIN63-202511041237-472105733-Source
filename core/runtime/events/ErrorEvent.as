package com.sulake.core.runtime.events
{
   public class ErrorEvent extends WarningEvent
   {
      
      protected var _SafeStr_2537:int;
      
      protected var _SafeStr_3638:Boolean;
      
      protected var _SafeStr_2293:Error;
      
      public function ErrorEvent(param1:String, param2:String, param3:Boolean, param4:int, param5:Error = null)
      {
         _SafeStr_3638 = param3;
         _SafeStr_2537 = param4;
         _SafeStr_2293 = param5;
         super(param1,param2);
      }
      
      public function get category() : int
      {
         return _SafeStr_2537;
      }
      
      public function get critical() : Boolean
      {
         return _SafeStr_3638;
      }
      
      public function get error() : Error
      {
         return _SafeStr_2293;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2293 = "_-81j"
 * @identifier _SafeStr_2537 = "_-mx"
 * @identifier _SafeStr_3638 = "_-lu"
 */
