package com.sulake.habbo.avatar.pets
{
   public class PetCustomPart
   {
      
      private var _SafeStr_8958:int;
      
      private var _SafeStr_3551:int;
      
      private var _SafeStr_3698:int;
      
      public function PetCustomPart(param1:int, param2:int, param3:int)
      {
         super();
         _SafeStr_8958 = param1;
         _SafeStr_3551 = param2;
         _SafeStr_3698 = param3;
      }
      
      public function get paletteId() : int
      {
         return _SafeStr_3698;
      }
      
      public function set paletteId(param1:int) : void
      {
         _SafeStr_3698 = param1;
      }
      
      public function get partId() : int
      {
         return _SafeStr_3551;
      }
      
      public function set partId(param1:int) : void
      {
         _SafeStr_3551 = param1;
      }
      
      public function get layerId() : int
      {
         return _SafeStr_8958;
      }
      
      public function set layerId(param1:int) : void
      {
         _SafeStr_8958 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_3551 = "_-WY"
 * @identifier _SafeStr_3698 = "_-Jt"
 * @identifier _SafeStr_8958 = "_-2A"
 */
