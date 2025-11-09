package com.sulake.habbo.room.object.visualization.furniture
{
   public class FurnitureQueueTileVisualization extends AnimatedFurnitureVisualization
   {
      
      private static const _SafeStr_10381:int = 3;
      
      private static const _SafeStr_10306:int = 2;
      
      private static const ANIMATION_ID_NORMAL:int = 1;
      
      private static const _SafeStr_10267:int = 15;
      
      private var _SafeStr_6950:Array = [];
      
      private var _SafeStr_7107:int;
      
      public function FurnitureQueueTileVisualization()
      {
         super();
      }
      
      override protected function setAnimation(param1:int) : void
      {
         if(param1 == 2)
         {
            _SafeStr_6950 = [];
            _SafeStr_6950.push(1);
            _SafeStr_7107 = 15;
         }
         super.setAnimation(param1);
      }
      
      override protected function updateAnimation(param1:Number) : int
      {
         if(_SafeStr_7107 > 0)
         {
            _SafeStr_7107 = _SafeStr_7107 - 1;
         }
         if(_SafeStr_7107 == 0)
         {
            if(_SafeStr_6950.length > 0)
            {
               super.setAnimation(_SafeStr_6950.shift());
            }
         }
         return super.updateAnimation(param1);
      }
      
      override protected function usesAnimationResetting() : Boolean
      {
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6950 = "_-BY"
 * @identifier _SafeStr_7107 = "_-t1p"
 * @identifier _SafeStr_10267 = "_-3c"
 * @identifier _SafeStr_10306 = "_-11f"
 * @identifier _SafeStr_10381 = "_-O1"
 */
