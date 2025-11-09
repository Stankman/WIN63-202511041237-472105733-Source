package com.sulake.habbo.room.object.visualization.furniture
{
   public class _SafeCls_5995 extends AnimatedFurnitureVisualization
   {
      
      private var _SafeStr_9235:int = 1;
      
      private var _SafeStr_8244:Number = 0;
      
      public function _SafeCls_5995()
      {
         super();
      }
      
      override protected function get frameIncrease() : int
      {
         return _SafeStr_9235;
      }
      
      override protected function updateAnimations(param1:Number) : int
      {
         _SafeStr_8244 += object.getModel().getNumber("furniture_soundblock_relative_animation_speed");
         _SafeStr_9235 = _SafeStr_8244;
         _SafeStr_8244 -= _SafeStr_9235;
         return super.updateAnimations(param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5995 = "_-429"
 * @identifier _SafeStr_8244 = "_-B2U"
 * @identifier _SafeStr_9235 = "_-Xj"
 */
