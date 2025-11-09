package com.sulake.habbo.room.object.visualization.furniture
{
   public class FurnitureValRandomizerVisualization extends AnimatedFurnitureVisualization
   {
      
      private static const ANIMATION_ID_OFFSET_SLOW1:int = 20;
      
      private static const ANIMATION_ID_OFFSET_SLOW2:int = 10;
      
      private static const _SafeStr_10319:int = 31;
      
      private static const _SafeStr_10381:int = 32;
      
      private static const _SafeStr_10534:int = 30;
      
      private var _SafeStr_6950:Array = [];
      
      private var _SafeStr_2202:Boolean = false;
      
      public function FurnitureValRandomizerVisualization()
      {
         super();
         super.setAnimation(30);
      }
      
      override protected function setAnimation(param1:int) : void
      {
         if(param1 == 0)
         {
            if(!_SafeStr_2202)
            {
               _SafeStr_2202 = true;
               _SafeStr_6950 = [];
               _SafeStr_6950.push(31);
               _SafeStr_6950.push(32);
               return;
            }
         }
         if(param1 > 0 && param1 <= 10)
         {
            if(_SafeStr_2202)
            {
               _SafeStr_2202 = false;
               _SafeStr_6950 = [];
               if(direction == 2)
               {
                  _SafeStr_6950.push(20 + 5 - param1);
                  _SafeStr_6950.push(10 + 5 - param1);
               }
               else
               {
                  _SafeStr_6950.push(20 + param1);
                  _SafeStr_6950.push(10 + param1);
               }
               _SafeStr_6950.push(30);
               return;
            }
            super.setAnimation(30);
         }
      }
      
      override protected function updateAnimation(param1:Number) : int
      {
         if(super.getLastFramePlayed(11))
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
 * @identifier _SafeStr_10319 = "_-32T"
 * @identifier _SafeStr_10381 = "_-O1"
 * @identifier _SafeStr_10534 = "_-QZ"
 */
