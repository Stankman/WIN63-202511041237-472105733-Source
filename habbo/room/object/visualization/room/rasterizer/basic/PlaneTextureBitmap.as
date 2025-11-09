package com.sulake.habbo.room.object.visualization.room.rasterizer.basic
{
   import flash.display.BitmapData;
   
   public class PlaneTextureBitmap
   {
      
      public static const _SafeStr_8887:Number = -1;
      
      public static const MAX_NORMAL_COORDINATE_VALUE:Number = 1;
      
      private var _bitmap:BitmapData = null;
      
      private var _SafeStr_9706:Number = -1;
      
      private var _SafeStr_9456:Number = 1;
      
      private var _SafeStr_9532:Number = -1;
      
      private var _SafeStr_9509:Number = 1;
      
      private var _assetName:String = null;
      
      public function PlaneTextureBitmap(param1:BitmapData, param2:Number = -1, param3:Number = 1, param4:Number = -1, param5:Number = 1, param6:String = null)
      {
         super();
         _SafeStr_9706 = param2;
         _SafeStr_9456 = param3;
         _SafeStr_9532 = param4;
         _SafeStr_9509 = param5;
         _assetName = param6;
         _bitmap = param1;
      }
      
      public function get bitmap() : BitmapData
      {
         return _bitmap;
      }
      
      public function get normalMinX() : Number
      {
         return _SafeStr_9706;
      }
      
      public function get normalMaxX() : Number
      {
         return _SafeStr_9456;
      }
      
      public function get normalMinY() : Number
      {
         return _SafeStr_9532;
      }
      
      public function get normalMaxY() : Number
      {
         return _SafeStr_9509;
      }
      
      public function get assetName() : String
      {
         return _assetName;
      }
      
      public function dispose() : void
      {
         _bitmap = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_8887 = "_-i1Y"
 * @identifier _SafeStr_9456 = "_-SK"
 * @identifier _SafeStr_9509 = "_-K1l"
 * @identifier _SafeStr_9532 = "_-J2Q"
 * @identifier _SafeStr_9706 = "_-Z0"
 */
