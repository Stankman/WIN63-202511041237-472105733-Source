package com.sulake.core.utils.profiler.tracking
{
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class TrackedBitmapData extends BitmapData
   {
      
      private static const MAX_PIXELS:int = 16777215;
      
      private static const MAX_WIDTH:int = 8191;
      
      private static const MAX_HEIGHT:int = 8191;
      
      private static const MIN_WIDTH:int = 1;
      
      private static const MIN_HEIGHT:int = 1;
      
      public static const DEFAULT_SIZE:int = 4095;
      
      private static var _SafeStr_2317:uint = 0;
      
      private static var _SafeStr_2338:uint = 0;
      
      private static const ZERO_POINT:Point = new Point();
      
      private var _SafeStr_2664:Object;
      
      private var _disposed:Boolean = false;
      
      public function TrackedBitmapData(param1:*, param2:int, param3:int, param4:Boolean = true, param5:uint = 4294967295)
      {
         if(param2 * param3 > 16777215)
         {
            param2 = 4095;
            param3 = 4095;
         }
         else
         {
            if(param2 > 8191)
            {
               param2 = 8191;
            }
            else if(param2 < 1)
            {
               param2 = 1;
            }
            if(param3 > 8191)
            {
               param3 = 8191;
            }
            else if(param3 < 1)
            {
               param3 = 1;
            }
         }
         super(param2,param3,param4,param5);
         _SafeStr_2317 = _SafeStr_2317 + 1;
         _SafeStr_2338 += param2 * param3 * 4;
         _SafeStr_2664 = param1;
      }
      
      public static function get numInstances() : uint
      {
         return _SafeStr_2317;
      }
      
      public static function get allocatedByteCount() : uint
      {
         return _SafeStr_2338;
      }
      
      override public function dispose() : void
      {
         if(!_disposed)
         {
            _SafeStr_2338 -= width * height * 4;
            _SafeStr_2317 = _SafeStr_2317 - 1;
            _disposed = true;
            _SafeStr_2664 = null;
            super.dispose();
         }
      }
      
      override public function clone() : BitmapData
      {
         if(_disposed)
         {
            return null;
         }
         var _loc1_:TrackedBitmapData = new TrackedBitmapData(_SafeStr_2664,width,height,transparent);
         _loc1_.copyPixels(this,rect,ZERO_POINT);
         return _loc1_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2317 = "_-dm"
 * @identifier _SafeStr_2338 = "_-o6"
 * @identifier _SafeStr_2664 = "_-tD"
 */
