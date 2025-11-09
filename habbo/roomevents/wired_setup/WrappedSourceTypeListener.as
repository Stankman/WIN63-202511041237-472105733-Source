package com.sulake.habbo.roomevents.wired_setup
{
   import com.sulake.habbo.roomevents.wired_setup.inputsources._SafeCls_6191;
   
   public class WrappedSourceTypeListener implements _SafeCls_6191
   {
      
      private var _SafeStr_6806:DefaultElement;
      
      private var _SafeStr_2485:int;
      
      public function WrappedSourceTypeListener(param1:DefaultElement, param2:int)
      {
         super();
         _SafeStr_6806 = param1;
         _SafeStr_2485 = param2;
      }
      
      public function set sourceType(param1:int) : void
      {
         _SafeStr_6806.roomEvents.wiredCtrl.setMergedSourceType(_SafeStr_2485,param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6191 = "_-vK"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_6806 = "_-qs"
 */
