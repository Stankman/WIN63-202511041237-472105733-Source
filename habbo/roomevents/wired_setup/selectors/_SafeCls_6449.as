package com.sulake.habbo.roomevents.wired_setup.selectors
{
   import com.sulake.habbo.roomevents.wired_setup.inputsources.WiredInputSourcePicker;
   
   public class _SafeCls_6449 extends _SafeCls_6434
   {
      
      public function _SafeCls_6449()
      {
         super();
      }
      
      override public function get code() : int
      {
         return SelectorCodes.USERS_WITH_VARIABLE;
      }
      
      override protected function get variableSource() : int
      {
         return WiredInputSourcePicker.USER_SOURCE;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6434 = "_-nJ"
 * @identifier _SafeCls_6449 = "_-9Y"
 */
