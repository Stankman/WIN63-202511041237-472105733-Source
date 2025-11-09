package com.sulake.habbo.roomevents.wired_setup.actiontypes
{
   public class Reset extends DefaultActionType
   {
      
      public function Reset()
      {
         super();
      }
      
      override public function get code() : int
      {
         return _SafeCls_6467.RESET;
      }
      
      override public function get widthModifier() : Number
      {
         return 1.06;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6467 = "_-GY"
 */
