package com.sulake.habbo.window.widgets
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.iterators.EmptyIterator;
   import com.sulake.core.window.utils.IIterator;
   import com.sulake.core.window.utils.PropertyStruct;
   import com.sulake.core.window.utils._SafeCls_6125;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class PixelLimitWidget implements _SafeCls_6155
   {
      
      public static const TYPE:String = "pixel_limit";
      
      private static const LIMIT_KEY:String = "pixel_limit:limit";
      
      private static const LIMIT_DEFAULT:PropertyStruct = new PropertyStruct("pixel_limit:limit",0,"String",false,null);
      
      private var _disposed:Boolean;
      
      private var _SafeStr_6691:_SafeCls_6062;
      
      private var _windowManager:HabboWindowManagerComponent;
      
      private var _SafeStr_8151:Boolean;
      
      private var _SafeStr_2622:_SafeCls_5986;
      
      private var _bitmap:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_6765:IRegionWindow;
      
      private var _SafeStr_3476:int = int(LIMIT_DEFAULT.value);
      
      public function PixelLimitWidget(param1:_SafeCls_6062, param2:HabboWindowManagerComponent)
      {
         super();
         _SafeStr_6691 = param1;
         _windowManager = param2;
         _SafeStr_2622 = _windowManager.buildFromXML(_windowManager.assets.getAssetByName("badge_image_xml").content as XML) as _SafeCls_5986;
         _bitmap = _SafeStr_2622.findChildByName("bitmap") as IStaticBitmapWrapperWindow;
         _SafeStr_6691.rootWindow = _SafeStr_2622;
         _SafeStr_2622.width = _SafeStr_6691.width;
         _SafeStr_2622.height = _SafeStr_6691.height;
      }
      
      public function get limit() : int
      {
         return _SafeStr_3476;
      }
      
      public function set limit(param1:int) : void
      {
         _SafeStr_3476 = Math.max(0,Math.min(100,param1));
         refresh();
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_SafeStr_6765 != null)
            {
               _SafeStr_6765.removeEventListener("WME_CLICK",onClick);
               _SafeStr_6765.dispose();
               _SafeStr_6765 = null;
            }
            _bitmap = null;
            if(_SafeStr_2622 != null)
            {
               _SafeStr_2622.dispose();
               _SafeStr_2622 = null;
            }
            if(_SafeStr_6691 != null)
            {
               _SafeStr_6691.rootWindow = null;
               _SafeStr_6691 = null;
            }
            _windowManager = null;
            _disposed = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get iterator() : IIterator
      {
         return EmptyIterator.INSTANCE;
      }
      
      public function get properties() : Array
      {
         var _loc2_:Array = [];
         if(_disposed)
         {
            return _loc2_;
         }
         _loc2_.push(LIMIT_DEFAULT.withValue(_SafeStr_3476));
         for each(var _loc1_ in _bitmap.properties)
         {
            if(_loc1_.key != "asset_uri")
            {
               _loc2_.push(_loc1_.withNameSpace("pixel_limit"));
            }
         }
         return _loc2_;
      }
      
      public function set properties(param1:Array) : void
      {
         _SafeStr_8151 = true;
         var _loc3_:Array = [];
         for each(var _loc2_ in param1)
         {
            var _loc4_:* = _loc2_.key;
            if("pixel_limit:limit" === _loc4_)
            {
               limit = int(_loc2_.value);
            }
            if(_loc2_.key != "pixel_limit:asset_uri")
            {
               _loc3_.push(_loc2_.withoutNameSpace());
            }
         }
         _bitmap.properties = _loc3_;
         _SafeStr_8151 = false;
         refresh();
      }
      
      private function refresh() : void
      {
         if(_SafeStr_8151)
         {
            return;
         }
         _bitmap.assetUri = assetUri;
         _bitmap.invalidate();
      }
      
      private function get assetUri() : String
      {
         var _loc2_:String = null;
         var _loc1_:int = Math.floor(_SafeStr_3476 / 20) * 20;
         _loc1_ = Math.max(_loc1_,20);
         _loc2_ = "${image.library.url}reception/challenge_meter_%amount%.png";
         return _loc2_.replace("%amount%",_loc1_.toString());
      }
      
      private function onClick(param1:WindowMouseEvent) : void
      {
      }
      
      public function get bitmapData() : BitmapData
      {
         return _SafeCls_6125(_bitmap).bitmapData;
      }
      
      public function get pivotPoint() : uint
      {
         return _bitmap.pivotPoint;
      }
      
      public function set pivotPoint(param1:uint) : void
      {
         _bitmap.pivotPoint = param1;
         _bitmap.invalidate();
      }
      
      public function get stretchedX() : Boolean
      {
         return _bitmap.stretchedX;
      }
      
      public function set stretchedX(param1:Boolean) : void
      {
         _bitmap.stretchedX = param1;
         _bitmap.invalidate();
      }
      
      public function get stretchedY() : Boolean
      {
         return _bitmap.stretchedY;
      }
      
      public function set stretchedY(param1:Boolean) : void
      {
         _bitmap.stretchedY = param1;
         _bitmap.invalidate();
      }
      
      public function get zoomX() : Number
      {
         return _bitmap.zoomX;
      }
      
      public function set zoomX(param1:Number) : void
      {
         _bitmap.zoomX = param1;
         _bitmap.invalidate();
      }
      
      public function get zoomY() : Number
      {
         return _bitmap.zoomY;
      }
      
      public function set zoomY(param1:Number) : void
      {
         _bitmap.zoomY = param1;
         _bitmap.invalidate();
      }
      
      public function get greyscale() : Boolean
      {
         return _bitmap.greyscale;
      }
      
      public function set greyscale(param1:Boolean) : void
      {
         _bitmap.greyscale = param1;
         _bitmap.invalidate();
      }
      
      public function get etchingColor() : uint
      {
         return _bitmap.etchingColor;
      }
      
      public function set etchingColor(param1:uint) : void
      {
         _bitmap.etchingColor = param1;
         _bitmap.invalidate();
      }
      
      public function get fitSizeToContents() : Boolean
      {
         return _bitmap.fitSizeToContents;
      }
      
      public function set fitSizeToContents(param1:Boolean) : void
      {
         _bitmap.fitSizeToContents = param1;
         _bitmap.invalidate();
      }
      
      public function get etchingPoint() : Point
      {
         return new Point(0,1);
      }
      
      public function get wrapX() : Boolean
      {
         return false;
      }
      
      public function set wrapX(param1:Boolean) : void
      {
      }
      
      public function get wrapY() : Boolean
      {
         return false;
      }
      
      public function set wrapY(param1:Boolean) : void
      {
      }
      
      public function get rotation() : Number
      {
         return 0;
      }
      
      public function set rotation(param1:Number) : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6125 = "_-O1n"
 * @identifier _SafeCls_6155 = "_-cK"
 * @identifier _SafeStr_2622 = "_-w1N"
 * @identifier _SafeStr_3476 = "_-D1q"
 * @identifier _SafeStr_6691 = "_-f10"
 * @identifier _SafeStr_6765 = "_-y1l"
 * @identifier _SafeStr_8151 = "_-a1h"
 */
