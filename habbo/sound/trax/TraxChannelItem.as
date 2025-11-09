package com.sulake.habbo.sound.trax
{
   public class TraxChannelItem
   {
      
      private var _SafeStr_2485:int;
      
      private var _length:int;
      
      public function TraxChannelItem(param1:int, param2:int)
      {
         super();
         _SafeStr_2485 = param1;
         _length = param2;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get length() : int
      {
         return _length;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2485 = "_-O1N"
 */
