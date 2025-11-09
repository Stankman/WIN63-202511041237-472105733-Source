package com.sulake.habbo.room.object.visualization.room
{
   public class RoomPlaneRectangleMask
   {
      
      private var _SafeStr_3659:Number = 0;
      
      private var _SafeStr_3178:Number = 0;
      
      private var _leftSideLength:Number = 0;
      
      private var _rightSideLength:Number = 0;
      
      public function RoomPlaneRectangleMask(param1:Number, param2:Number, param3:Number, param4:Number)
      {
         super();
         _SafeStr_3659 = param1;
         _SafeStr_3178 = param2;
         _leftSideLength = param3;
         _rightSideLength = param4;
      }
      
      public function get leftSideLoc() : Number
      {
         return _SafeStr_3659;
      }
      
      public function get rightSideLoc() : Number
      {
         return _SafeStr_3178;
      }
      
      public function get leftSideLength() : Number
      {
         return _leftSideLength;
      }
      
      public function get rightSideLength() : Number
      {
         return _rightSideLength;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_3178 = "_-Q1l"
 * @identifier _SafeStr_3659 = "_-2D"
 */
