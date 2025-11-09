package com.sulake.habbo.catalog.recycler
{
   public class FurniSlotItem
   {
      
      private var _SafeStr_2485:int = 0;
      
      private var _SafeStr_2537:int = 0;
      
      private var _SafeStr_3609:int = 0;
      
      private var _SafeStr_9676:String = null;
      
      public function FurniSlotItem(param1:int, param2:int, param3:int = 0, param4:String = null)
      {
         super();
         _SafeStr_2485 = param1;
         _SafeStr_2537 = param2;
         _SafeStr_3609 = param3;
         _SafeStr_9676 = param4;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get category() : int
      {
         return _SafeStr_2537;
      }
      
      public function get typeId() : int
      {
         return _SafeStr_3609;
      }
      
      public function get xxxExtra() : String
      {
         return _SafeStr_9676;
      }
      
      public function set id(param1:int) : void
      {
         _SafeStr_2485 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_2537 = "_-mx"
 * @identifier _SafeStr_3609 = "_-71G"
 * @identifier _SafeStr_9676 = "_-Ne"
 */
