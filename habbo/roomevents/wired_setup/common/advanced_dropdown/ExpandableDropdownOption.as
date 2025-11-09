package com.sulake.habbo.roomevents.wired_setup.common.advanced_dropdown
{
   public class ExpandableDropdownOption
   {
      
      private var _SafeStr_2485:int;
      
      private var _displayString:String;
      
      private var _SafeStr_9941:Boolean;
      
      public function ExpandableDropdownOption(param1:int, param2:String, param3:Boolean = false)
      {
         super();
         _SafeStr_2485 = param1;
         _displayString = param2;
         _SafeStr_9941 = param3;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get displayString() : String
      {
         return _displayString;
      }
      
      public function get isAdvanced() : Boolean
      {
         return _SafeStr_9941;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_9941 = "_-dv"
 */
