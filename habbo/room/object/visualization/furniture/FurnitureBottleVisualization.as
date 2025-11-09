package com.sulake.habbo.room.object.visualization.furniture
{
   public class FurnitureBottleVisualization extends AnimatedFurnitureVisualization
   {
      
      private static const ANIMATION_ID_OFFSET_SLOW1:int = 20;
      
      private static const ANIMATION_ID_OFFSET_SLOW2:int = 9;
      
      private static const _SafeStr_10381:int = -1;
      
      private var _SafeStr_6950:Array = [];
      
      private var _SafeStr_2202:Boolean = false;
      
      public function FurnitureBottleVisualization()
      {
         super();
      }
      
      override protected function setAnimation(param1:int) : void
      {
         if(param1 == -1)
         {
            if(!_SafeStr_2202)
            {
               _SafeStr_2202 = true;
               _SafeStr_6950 = [];
               _SafeStr_6950.push(-1);
               return;
            }
         }
         if(param1 >= 0 && param1 <= 7)
         {
            if(_SafeStr_2202)
            {
               _SafeStr_2202 = false;
               _SafeStr_6950 = [];
               _SafeStr_6950.push(20);
               _SafeStr_6950.push(9 + param1);
               _SafeStr_6950.push(param1);
               return;
            }
            super.setAnimation(param1);
         }
      }
      
      override protected function updateAnimation(param1:Number) : int
      {
         if(super.getLastFramePlayed(0))
         {
            if(_SafeStr_6950.length > 0)
            {
               super.setAnimation(_SafeStr_6950.shift());
            }
         }
         return super.updateAnimation(param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2202 = "_-A1C"
 * @identifier _SafeStr_6950 = "_-BY"
 * @identifier _SafeStr_10381 = "_-O1"
 */
