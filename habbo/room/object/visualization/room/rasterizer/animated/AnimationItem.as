package com.sulake.habbo.room.object.visualization.room.rasterizer.animated
{
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class AnimationItem
   {
      
      private var _SafeStr_2146:Number = 0;
      
      private var _SafeStr_2143:Number = 0;
      
      private var _SafeStr_8597:Number = 0;
      
      private var _SafeStr_8385:Number = 0;
      
      private var _bitmapData:BitmapData = null;
      
      public function AnimationItem(param1:Number, param2:Number, param3:Number, param4:Number, param5:BitmapData)
      {
         super();
         _SafeStr_2146 = param1;
         _SafeStr_2143 = param2;
         _SafeStr_8597 = param3;
         _SafeStr_8385 = param4;
         if(isNaN(_SafeStr_2146))
         {
            _SafeStr_2146 = 0;
         }
         if(isNaN(_SafeStr_2143))
         {
            _SafeStr_2143 = 0;
         }
         if(isNaN(_SafeStr_8597))
         {
            _SafeStr_8597 = 0;
         }
         if(isNaN(_SafeStr_8385))
         {
            _SafeStr_8385 = 0;
         }
         _bitmapData = param5;
      }
      
      public function get bitmapData() : BitmapData
      {
         return _bitmapData;
      }
      
      public function dispose() : void
      {
         _bitmapData = null;
      }
      
      public function getPosition(param1:int, param2:int, param3:Number, param4:Number, param5:int) : Point
      {
         var _loc6_:Number = _SafeStr_2146;
         var _loc7_:Number = _SafeStr_2143;
         if(param3 > 0)
         {
            _loc6_ += _SafeStr_8597 / param3 * param5 / 1000;
         }
         if(param4 > 0)
         {
            _loc7_ += _SafeStr_8385 / param4 * param5 / 1000;
         }
         var _loc8_:int = _loc6_ % 1 * param1;
         var _loc9_:int = _loc7_ % 1 * param2;
         return new Point(_loc8_,_loc9_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2143 = "_-35"
 * @identifier _SafeStr_2146 = "_-B2y"
 * @identifier _SafeStr_8385 = "_-Z1l"
 * @identifier _SafeStr_8597 = "_-MA"
 */
