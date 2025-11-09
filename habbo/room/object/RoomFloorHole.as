package com.sulake.habbo.room.object
{
   public class RoomFloorHole
   {
      
      private var _SafeStr_2146:int;
      
      private var _SafeStr_2143:int;
      
      private var _width:int;
      
      private var _SafeStr_2160:int;
      
      public function RoomFloorHole(param1:int, param2:int, param3:int, param4:int)
      {
         super();
         _SafeStr_2146 = param1;
         _SafeStr_2143 = param2;
         _width = param3;
         _SafeStr_2160 = param4;
      }
      
      public function get x() : int
      {
         return _SafeStr_2146;
      }
      
      public function get y() : int
      {
         return _SafeStr_2143;
      }
      
      public function get width() : int
      {
         return _width;
      }
      
      public function get height() : int
      {
         return _SafeStr_2160;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2143 = "_-35"
 * @identifier _SafeStr_2146 = "_-B2y"
 * @identifier _SafeStr_2160 = "_-O1k"
 */
