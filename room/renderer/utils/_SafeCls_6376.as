package com.sulake.room.renderer.utils
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_6376 extends Bitmap
   {
      
      private var _SafeStr_8881:int = 128;
      
      private var _basePoint:Point;
      
      private var _SafeStr_3232:String = "";
      
      private var _SafeStr_2529:String = "";
      
      private var _SafeStr_9110:Boolean = false;
      
      private var _SafeStr_9521:Boolean = false;
      
      private var _varyingDepth:Boolean = false;
      
      private var _bitmapData:_SafeCls_6456 = null;
      
      private var _width:int = 0;
      
      private var _SafeStr_2160:int = 0;
      
      private var _updateID1:int = -1;
      
      private var _updateID2:int = -1;
      
      private var _offsetRefX:int = 0;
      
      private var _offsetRefY:int = 0;
      
      public function _SafeCls_6376()
      {
         super();
         _basePoint = new Point();
         cacheAsBitmap = false;
      }
      
      public function get alphaTolerance() : int
      {
         return _SafeStr_8881;
      }
      
      public function set alphaTolerance(param1:int) : void
      {
         _SafeStr_8881 = param1;
      }
      
      public function get tag() : String
      {
         return _SafeStr_3232;
      }
      
      public function set tag(param1:String) : void
      {
         _SafeStr_3232 = param1;
      }
      
      public function get identifier() : String
      {
         return _SafeStr_2529;
      }
      
      public function set identifier(param1:String) : void
      {
         _SafeStr_2529 = param1;
      }
      
      public function get varyingDepth() : Boolean
      {
         return _varyingDepth;
      }
      
      public function set varyingDepth(param1:Boolean) : void
      {
         _varyingDepth = param1;
      }
      
      public function get clickHandling() : Boolean
      {
         return _SafeStr_9110;
      }
      
      public function set clickHandling(param1:Boolean) : void
      {
         _SafeStr_9110 = param1;
      }
      
      public function get skipMouseHandling() : Boolean
      {
         return _SafeStr_9521;
      }
      
      public function set skipMouseHandling(param1:Boolean) : void
      {
         _SafeStr_9521 = param1;
      }
      
      public function get offsetRefX() : int
      {
         return _offsetRefX;
      }
      
      public function set offsetRefX(param1:int) : void
      {
         _offsetRefX = param1;
      }
      
      public function get offsetRefY() : int
      {
         return _offsetRefY;
      }
      
      public function set offsetRefY(param1:int) : void
      {
         _offsetRefY = param1;
      }
      
      public function dispose() : void
      {
         if(_bitmapData != null)
         {
            _bitmapData.dispose();
            _bitmapData = null;
         }
      }
      
      override public function set bitmapData(param1:BitmapData) : void
      {
         if(param1 == bitmapData)
         {
            return;
         }
         if(_bitmapData != null)
         {
            _bitmapData.dispose();
            _bitmapData = null;
         }
         if(param1 != null)
         {
            _width = param1.width;
            _SafeStr_2160 = param1.height;
            var _loc2_:_SafeCls_6456 = param1 as _SafeCls_6456;
         }
         else
         {
            _width = 0;
            _SafeStr_2160 = 0;
            _updateID1 = -1;
            _updateID2 = -1;
         }
         super.bitmapData = param1;
      }
      
      public function needsUpdate(param1:int, param2:int) : Boolean
      {
         if(param1 != _updateID1 || param2 != _updateID2)
         {
            _updateID1 = param1;
            _updateID2 = param2;
            return true;
         }
         if(_bitmapData != null && _bitmapData.disposed)
         {
            return true;
         }
         return false;
      }
      
      override public function hitTestPoint(param1:Number, param2:Number, param3:Boolean = false) : Boolean
      {
         return hitTest(param1,param2);
      }
      
      public function hitTest(param1:int, param2:int) : Boolean
      {
         if(_SafeStr_8881 > 255 || bitmapData == null)
         {
            return false;
         }
         if(param1 < 0 || param2 < 0 || param1 >= _width || param2 >= _SafeStr_2160)
         {
            return false;
         }
         return hitTestBitmapData(param1,param2);
      }
      
      private function hitTestBitmapData(param1:int, param2:int) : Boolean
      {
         var _loc4_:* = 0;
         var _loc3_:* = false;
         try
         {
            _loc4_ = bitmapData.getPixel32(param1,param2);
            _loc4_ = uint(_loc4_ >> 24);
            _loc3_ = _loc4_ > _SafeStr_8881;
         }
         catch(e:Error)
         {
         }
         return _loc3_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6376 = "_-FQ"
 * @identifier _SafeCls_6456 = "_-dg"
 * @identifier _SafeStr_2160 = "_-O1k"
 * @identifier _SafeStr_2529 = "_-Db"
 * @identifier _SafeStr_3232 = "_-x1Z"
 * @identifier _SafeStr_8881 = "_-gL"
 * @identifier _SafeStr_9110 = "_-P1e"
 * @identifier _SafeStr_9521 = "_-K1V"
 */
