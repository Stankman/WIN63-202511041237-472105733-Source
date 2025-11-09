package com.sulake.core.window
{
   import com.sulake.core.runtime._SafeCls_47;
   import flash.geom.ColorTransform;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class WindowModel implements _SafeCls_47
   {
      
      private static var POINT_ZERO:Point = new Point(0,0);
      
      protected var _offsetX:int;
      
      protected var _offsetY:int;
      
      protected var _SafeStr_2146:int;
      
      protected var _SafeStr_2143:int;
      
      protected var _SafeStr_6551:int;
      
      protected var _SafeStr_6554:int;
      
      protected var _SafeStr_6909:Rectangle;
      
      protected var _SafeStr_6579:Rectangle;
      
      protected var _SafeStr_6756:Rectangle;
      
      protected var _SafeStr_6767:Rectangle;
      
      protected var _context:WindowContext;
      
      protected var _background:Boolean = false;
      
      protected var _fillColor:uint = 16777215;
      
      protected var _SafeStr_9233:ColorTransform;
      
      protected var _alphaColor:uint;
      
      protected var _SafeStr_7476:uint = 10;
      
      protected var _ignoreMouseEvents:Boolean = false;
      
      protected var _SafeStr_8325:Boolean = true;
      
      protected var _SafeStr_3008:Boolean = true;
      
      protected var _SafeStr_7248:Number = 1;
      
      protected var _SafeStr_3101:uint;
      
      protected var _SafeStr_2288:uint;
      
      protected var _style:uint;
      
      protected var _SafeStr_2391:uint;
      
      protected var _caption:String = "";
      
      protected var _name:String;
      
      protected var _SafeStr_2485:uint;
      
      protected var _SafeStr_2379:Array;
      
      protected var _disposed:Boolean = false;
      
      protected var _SafeStr_7633:String = "";
      
      public function WindowModel(param1:uint, param2:String, param3:uint, param4:uint, param5:uint, param6:WindowContext, param7:Rectangle, param8:Array = null, param9:String = "")
      {
         super();
         _SafeStr_2485 = param1;
         _name = param2;
         _SafeStr_2391 = param3;
         _SafeStr_3101 = param5;
         _SafeStr_2288 = 0;
         _style = param4;
         _SafeStr_2379 = param8;
         _context = param6;
         _SafeStr_7633 = param9;
         _SafeStr_2146 = param7.x;
         _SafeStr_2143 = param7.y;
         _SafeStr_6551 = param7.width;
         _SafeStr_6554 = param7.height;
         _SafeStr_6909 = param7.clone();
         _SafeStr_6579 = param7.clone();
      }
      
      public function get x() : int
      {
         return _SafeStr_2146;
      }
      
      public function get y() : int
      {
         return _SafeStr_2143;
      }
      
      public function get width() : int
      {
         return _SafeStr_6551;
      }
      
      public function get height() : int
      {
         return _SafeStr_6554;
      }
      
      public function get position() : Point
      {
         return new Point(_SafeStr_2146,_SafeStr_2143);
      }
      
      public function get rectangle() : Rectangle
      {
         return new Rectangle(_SafeStr_2146,_SafeStr_2143,_SafeStr_6551,_SafeStr_6554);
      }
      
      public function get context() : _SafeCls_6018
      {
         return _context;
      }
      
      public function get mouseThreshold() : uint
      {
         return _SafeStr_7476;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get background() : Boolean
      {
         return _background;
      }
      
      public function get clipping() : Boolean
      {
         return _SafeStr_8325;
      }
      
      public function get visible() : Boolean
      {
         return _SafeStr_3008;
      }
      
      public function get color() : uint
      {
         return _fillColor;
      }
      
      public function get alpha() : uint
      {
         return _alphaColor >>> 24;
      }
      
      public function get blend() : Number
      {
         return _SafeStr_7248;
      }
      
      public function get param() : uint
      {
         return _SafeStr_3101;
      }
      
      public function get state() : uint
      {
         return _SafeStr_2288;
      }
      
      public function get style() : uint
      {
         return _style;
      }
      
      public function get type() : uint
      {
         return _SafeStr_2391;
      }
      
      public function get caption() : String
      {
         return _caption;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get tags() : Array
      {
         return _SafeStr_2379 ? _SafeStr_2379 : (_SafeStr_2379 = []);
      }
      
      public function get left() : int
      {
         return _SafeStr_2146;
      }
      
      public function get top() : int
      {
         return _SafeStr_2143;
      }
      
      public function get right() : int
      {
         return _SafeStr_2146 + _SafeStr_6551;
      }
      
      public function get bottom() : int
      {
         return _SafeStr_2143 + _SafeStr_6554;
      }
      
      public function get renderingX() : int
      {
         return _offsetX + _SafeStr_2146;
      }
      
      public function get renderingY() : int
      {
         return _offsetY + _SafeStr_2143;
      }
      
      public function get renderingWidth() : int
      {
         return _SafeStr_6551 + Math.abs(etchingPoint.x);
      }
      
      public function get renderingHeight() : int
      {
         return _SafeStr_6554 + Math.abs(etchingPoint.y);
      }
      
      public function get renderingRectangle() : Rectangle
      {
         return new Rectangle(renderingX,renderingY,renderingWidth,renderingHeight);
      }
      
      public function get etchingPoint() : Point
      {
         return POINT_ZERO;
      }
      
      public function get dynamicStyle() : String
      {
         return _SafeStr_7633;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            _disposed = true;
            _context = null;
            _SafeStr_2288 = 1073741824;
            _SafeStr_2379 = null;
            _SafeStr_2146 = _SafeStr_2143 = _SafeStr_6551 = _SafeStr_6554 = 0;
         }
      }
      
      public function invalidate(param1:Rectangle = null) : void
      {
      }
      
      public function getInitialWidth() : int
      {
         return _SafeStr_6909.width;
      }
      
      public function getInitialHeight() : int
      {
         return _SafeStr_6909.height;
      }
      
      public function getPreviousWidth() : int
      {
         return _SafeStr_6579.width;
      }
      
      public function getPreviousHeight() : int
      {
         return _SafeStr_6579.height;
      }
      
      public function getMinimizedWidth() : int
      {
         return _SafeStr_6756 ? _SafeStr_6756.width : 0;
      }
      
      public function getMinimizedHeight() : int
      {
         return _SafeStr_6756 ? _SafeStr_6756.height : 0;
      }
      
      public function getMaximizedWidth() : int
      {
         return _SafeStr_6767 ? _SafeStr_6767.width : 2147483647;
      }
      
      public function getMaximizedHeight() : int
      {
         return _SafeStr_6767 ? _SafeStr_6767.height : 2147483647;
      }
      
      public function testTypeFlag(param1:uint, param2:uint = 0) : Boolean
      {
         if(param2 > 0)
         {
            return (_SafeStr_2391 & param2 ^ param1) == 0;
         }
         return (_SafeStr_2391 & param1) == param1;
      }
      
      public function testStateFlag(param1:uint, param2:uint = 0) : Boolean
      {
         if(param2 > 0)
         {
            return (_SafeStr_2288 & param2 ^ param1) == 0;
         }
         return (_SafeStr_2288 & param1) == param1;
      }
      
      public function testStyleFlag(param1:uint, param2:uint = 0) : Boolean
      {
         if(param2 > 0)
         {
            return (_style & param2 ^ param1) == 0;
         }
         return (_style & param1) == param1;
      }
      
      public function testParamFlag(param1:uint, param2:uint = 0) : Boolean
      {
         if(param2 > 0)
         {
            return (_SafeStr_3101 & param2 ^ param1) == 0;
         }
         return (_SafeStr_3101 & param1) == param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_6018 = "_-kc"
 * @identifier _SafeStr_2143 = "_-35"
 * @identifier _SafeStr_2146 = "_-B2y"
 * @identifier _SafeStr_2288 = "_-6c"
 * @identifier _SafeStr_2379 = "_-51n"
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_3008 = "_-Te"
 * @identifier _SafeStr_3101 = "_-rJ"
 * @identifier _SafeStr_6551 = "_-m1U"
 * @identifier _SafeStr_6554 = "_-NP"
 * @identifier _SafeStr_6579 = "_-ZH"
 * @identifier _SafeStr_6756 = "_-z1m"
 * @identifier _SafeStr_6767 = "_-C1v"
 * @identifier _SafeStr_6909 = "_-hL"
 * @identifier _SafeStr_7248 = "_-g8"
 * @identifier _SafeStr_7476 = "_-FM"
 * @identifier _SafeStr_7633 = "_-62h"
 * @identifier _SafeStr_8325 = "_-N2E"
 * @identifier _SafeStr_9233 = "_-56"
 */
