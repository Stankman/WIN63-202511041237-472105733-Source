package com.sulake.habbo.roomevents.wired_setup.common.utils
{
   public class ChronoFieldMaskFilter
   {
      
      private var _name:String;
      
      private var _SafeStr_6776:int;
      
      private var _amount:int;
      
      public function ChronoFieldMaskFilter(param1:String, param2:int, param3:int)
      {
         super();
         _name = param1;
         _SafeStr_6776 = param2;
         _amount = param3;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get mask() : int
      {
         return _SafeStr_6776;
      }
      
      public function get amount() : int
      {
         return _amount;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6776 = "_-O1L"
 */
