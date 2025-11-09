package com.sulake.room.object.visualization
{
   import com.sulake.room.object.enum.RoomObjectSpriteType;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public final class RoomObjectSprite implements IRoomObjectSprite
   {
      
      private static var _SafeStr_9462:int = 0;
      
      private var _asset:BitmapData = null;
      
      private var _assetName:String = "";
      
      private var _libraryAssetName:String = "";
      
      private var _SafeStr_9615:String = null;
      
      private var _SafeStr_9627:String = null;
      
      private var _SafeStr_3008:Boolean = true;
      
      private var _SafeStr_3232:String = "";
      
      private var _alpha:int = 255;
      
      private var _color:int = 16777215;
      
      private var _SafeStr_9226:String = "normal";
      
      private var _flipH:Boolean = false;
      
      private var _flipV:Boolean = false;
      
      private var _SafeStr_3136:int = 0;
      
      private var _offset:Point = new Point(0,0);
      
      private var _width:int = 0;
      
      private var _SafeStr_2160:int = 0;
      
      private var _depth:Number = 0;
      
      private var _SafeStr_9887:int = 0;
      
      private var _varyingDepth:Boolean = false;
      
      private var _SafeStr_9346:int = 128;
      
      private var _SafeStr_9110:Boolean = false;
      
      private var _SafeStr_9521:Boolean = false;
      
      private var _SafeStr_6570:int = 0;
      
      private var _SafeStr_9218:int = 0;
      
      private var _filters:Array = null;
      
      protected var _SafeStr_8936:int = RoomObjectSpriteType.DEFAULT;
      
      private var _SafeStr_8574:String;
      
      public function RoomObjectSprite()
      {
         super();
         _SafeStr_9218 = _SafeStr_9462++;
      }
      
      public function dispose() : void
      {
         _asset = null;
         _width = 0;
         _SafeStr_2160 = 0;
      }
      
      public function get asset() : BitmapData
      {
         return _asset;
      }
      
      public function get assetName() : String
      {
         return _assetName;
      }
      
      public function get assetPosture() : String
      {
         return _SafeStr_9615;
      }
      
      public function set assetPosture(param1:String) : void
      {
         _SafeStr_9615 = param1;
      }
      
      public function get assetGesture() : String
      {
         return _SafeStr_9627;
      }
      
      public function set assetGesture(param1:String) : void
      {
         _SafeStr_9627 = param1;
      }
      
      public function get visible() : Boolean
      {
         return _SafeStr_3008;
      }
      
      public function get tag() : String
      {
         return _SafeStr_3232;
      }
      
      public function get alpha() : int
      {
         return _alpha;
      }
      
      public function get color() : int
      {
         return _color;
      }
      
      public function get blendMode() : String
      {
         return _SafeStr_9226;
      }
      
      public function get flipV() : Boolean
      {
         return _flipV;
      }
      
      public function get flipH() : Boolean
      {
         return _flipH;
      }
      
      public function get direction() : int
      {
         return _SafeStr_3136;
      }
      
      public function get offsetX() : int
      {
         return _offset.x;
      }
      
      public function get offsetY() : int
      {
         return _offset.y;
      }
      
      public function get width() : int
      {
         return _width;
      }
      
      public function get height() : int
      {
         return _SafeStr_2160;
      }
      
      public function get relativeDepth() : Number
      {
         return _depth;
      }
      
      public function get varyingDepth() : Boolean
      {
         return _varyingDepth;
      }
      
      public function get clickHandling() : Boolean
      {
         return _SafeStr_9110;
      }
      
      public function get instanceId() : int
      {
         return _SafeStr_9218;
      }
      
      public function get updateId() : int
      {
         return _SafeStr_6570;
      }
      
      public function get filters() : Array
      {
         return _filters;
      }
      
      public function get spriteType() : int
      {
         return _SafeStr_8936;
      }
      
      public function get objectType() : String
      {
         return _SafeStr_8574;
      }
      
      public function set objectType(param1:String) : void
      {
         _SafeStr_8574 = param1;
      }
      
      public function get planeId() : int
      {
         return _SafeStr_9887;
      }
      
      public function set planeId(param1:int) : void
      {
         _SafeStr_9887 = param1;
      }
      
      public function set spriteType(param1:int) : void
      {
         _SafeStr_8936 = param1;
      }
      
      public function set asset(param1:BitmapData) : void
      {
         if(param1 == _asset)
         {
            return;
         }
         if(param1 != null)
         {
            _width = param1.width;
            _SafeStr_2160 = param1.height;
         }
         _asset = param1;
         _SafeStr_6570 = _SafeStr_6570 + 1;
      }
      
      public function set assetName(param1:String) : void
      {
         if(param1 == _assetName)
         {
            return;
         }
         _assetName = param1;
         _SafeStr_6570 = _SafeStr_6570 + 1;
      }
      
      public function set visible(param1:Boolean) : void
      {
         if(param1 == _SafeStr_3008)
         {
            return;
         }
         _SafeStr_3008 = param1;
         _SafeStr_6570 = _SafeStr_6570 + 1;
      }
      
      public function set tag(param1:String) : void
      {
         if(param1 == _SafeStr_3232)
         {
            return;
         }
         _SafeStr_3232 = param1;
         _SafeStr_6570 = _SafeStr_6570 + 1;
      }
      
      public function set alpha(param1:int) : void
      {
         param1 &= 255;
         if(param1 == _alpha)
         {
            return;
         }
         _alpha = param1;
         _SafeStr_6570 = _SafeStr_6570 + 1;
      }
      
      public function set color(param1:int) : void
      {
         param1 &= 16777215;
         if(param1 == _color)
         {
            return;
         }
         _color = param1;
         _SafeStr_6570 = _SafeStr_6570 + 1;
      }
      
      public function set blendMode(param1:String) : void
      {
         if(param1 == _SafeStr_9226)
         {
            return;
         }
         _SafeStr_9226 = param1;
         _SafeStr_6570 = _SafeStr_6570 + 1;
      }
      
      public function set filters(param1:Array) : void
      {
         if(param1 == _filters)
         {
            return;
         }
         _filters = param1;
         _SafeStr_6570 = _SafeStr_6570 + 1;
      }
      
      public function set flipH(param1:Boolean) : void
      {
         if(param1 == _flipH)
         {
            return;
         }
         _flipH = param1;
         _SafeStr_6570 = _SafeStr_6570 + 1;
      }
      
      public function set flipV(param1:Boolean) : void
      {
         if(param1 == _flipV)
         {
            return;
         }
         _flipV = param1;
         _SafeStr_6570 = _SafeStr_6570 + 1;
      }
      
      public function set direction(param1:int) : void
      {
         _SafeStr_3136 = param1;
      }
      
      public function set offsetX(param1:int) : void
      {
         if(param1 == _offset.x)
         {
            return;
         }
         _offset.x = param1;
         _SafeStr_6570 = _SafeStr_6570 + 1;
      }
      
      public function set offsetY(param1:int) : void
      {
         if(param1 == _offset.y)
         {
            return;
         }
         _offset.y = param1;
         _SafeStr_6570 = _SafeStr_6570 + 1;
      }
      
      public function set relativeDepth(param1:Number) : void
      {
         if(param1 == _depth)
         {
            return;
         }
         _depth = param1;
         _SafeStr_6570 = _SafeStr_6570 + 1;
      }
      
      public function set varyingDepth(param1:Boolean) : void
      {
         if(param1 == _varyingDepth)
         {
            return;
         }
         _varyingDepth = param1;
         _SafeStr_6570 = _SafeStr_6570 + 1;
      }
      
      public function set clickHandling(param1:Boolean) : void
      {
         if(_SafeStr_9110 == param1)
         {
            return;
         }
         _SafeStr_9110 = param1;
         _SafeStr_6570 = _SafeStr_6570 + 1;
      }
      
      public function get alphaTolerance() : int
      {
         return _SafeStr_9346;
      }
      
      public function set alphaTolerance(param1:int) : void
      {
         if(_SafeStr_9346 == param1)
         {
            return;
         }
         _SafeStr_9346 = param1;
         _SafeStr_6570 = _SafeStr_6570 + 1;
      }
      
      public function get libraryAssetName() : String
      {
         return _libraryAssetName;
      }
      
      public function set libraryAssetName(param1:String) : void
      {
         _libraryAssetName = param1;
      }
      
      public function get skipMouseHandling() : Boolean
      {
         return _SafeStr_9521;
      }
      
      public function set skipMouseHandling(param1:Boolean) : void
      {
         _SafeStr_9521 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2160 = "_-O1k"
 * @identifier _SafeStr_3008 = "_-Te"
 * @identifier _SafeStr_3136 = "_-d1l"
 * @identifier _SafeStr_3232 = "_-x1Z"
 * @identifier _SafeStr_6570 = "_-l1w"
 * @identifier _SafeStr_8574 = "_-QE"
 * @identifier _SafeStr_8936 = "_-uZ"
 * @identifier _SafeStr_9110 = "_-P1e"
 * @identifier _SafeStr_9218 = "_-C1h"
 * @identifier _SafeStr_9226 = "_-Z1x"
 * @identifier _SafeStr_9346 = "_-A1n"
 * @identifier _SafeStr_9462 = "_-81Z"
 * @identifier _SafeStr_9521 = "_-K1V"
 * @identifier _SafeStr_9615 = "_-B1P"
 * @identifier _SafeStr_9627 = "_-V7"
 * @identifier _SafeStr_9887 = "_-72P"
 */
