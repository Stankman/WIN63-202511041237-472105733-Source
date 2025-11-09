package com.sulake.habbo.ui.widget.furniture.dimmer
{
   public class DimmerFurniWidgetPresetItem
   {
      
      private var _SafeStr_2485:int = 0;
      
      private var _SafeStr_2391:int = 0;
      
      private var _color:uint = 0;
      
      private var _SafeStr_3568:uint = 0;
      
      public function DimmerFurniWidgetPresetItem(param1:int, param2:int, param3:uint, param4:uint)
      {
         super();
         _SafeStr_2485 = param1;
         _SafeStr_2391 = param2;
         _color = param3;
         _SafeStr_3568 = param4;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get type() : int
      {
         return _SafeStr_2391;
      }
      
      public function get color() : uint
      {
         return _color;
      }
      
      public function get light() : uint
      {
         return _SafeStr_3568;
      }
      
      public function set type(param1:int) : void
      {
         _SafeStr_2391 = param1;
      }
      
      public function set color(param1:uint) : void
      {
         _color = param1;
      }
      
      public function set light(param1:uint) : void
      {
         _SafeStr_3568 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_3568 = "_-g1J"
 */
