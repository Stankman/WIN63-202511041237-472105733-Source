package com.sulake.habbo.room.object.visualization.data
{
   public class AnimationFrameData
   {
      
      private var _SafeStr_2485:int = 0;
      
      private var _SafeStr_2146:int = 0;
      
      private var _SafeStr_2143:int = 0;
      
      private var _SafeStr_9655:int = 0;
      
      private var _SafeStr_9517:int = 0;
      
      private var _SafeStr_2500:int = 1;
      
      public function AnimationFrameData(param1:int, param2:int, param3:int, param4:int, param5:int, param6:int)
      {
         super();
         _SafeStr_2485 = param1;
         _SafeStr_2146 = param2;
         _SafeStr_2143 = param3;
         _SafeStr_9655 = param4;
         _SafeStr_9517 = param5;
         _SafeStr_2500 = param6;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function hasDirectionalOffsets() : Boolean
      {
         return false;
      }
      
      public function getX(param1:int) : int
      {
         return _SafeStr_2146;
      }
      
      public function getY(param1:int) : int
      {
         return _SafeStr_2143;
      }
      
      public function get x() : int
      {
         return _SafeStr_2146;
      }
      
      public function get y() : int
      {
         return _SafeStr_2146;
      }
      
      public function get randomX() : int
      {
         return _SafeStr_9655;
      }
      
      public function get randomY() : int
      {
         return _SafeStr_9517;
      }
      
      public function get repeats() : int
      {
         return _SafeStr_2500;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2143 = "_-35"
 * @identifier _SafeStr_2146 = "_-B2y"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_2500 = "_-Z4"
 * @identifier _SafeStr_9517 = "_-lg"
 * @identifier _SafeStr_9655 = "_-I1"
 */
