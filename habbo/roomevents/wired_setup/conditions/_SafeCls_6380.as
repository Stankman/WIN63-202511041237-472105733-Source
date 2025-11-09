package com.sulake.habbo.roomevents.wired_setup.conditions
{
   public class _SafeCls_6380 extends DefaultConditionType
   {
      
      public function _SafeCls_6380()
      {
         super();
      }
      
      override public function get code() : int
      {
         return _SafeCls_6492.TRIGGERER_IS_ON_FURNI;
      }
      
      override public function get negativeCode() : int
      {
         return _SafeCls_6492.NOT_TRIGGERER_IS_ON_FURNI;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6380 = "_-XL"
 * @identifier _SafeCls_6492 = "_-32x"
 */
