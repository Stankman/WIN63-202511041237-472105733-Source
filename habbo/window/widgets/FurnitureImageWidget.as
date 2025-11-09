package com.sulake.habbo.window.widgets
{
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.iterators.EmptyIterator;
   import com.sulake.core.window.utils.IIterator;
   import com.sulake.core.window.utils.PropertyStruct;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.habbo.room._SafeCls_6123;
   import com.sulake.habbo.room._SafeCls_5993;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   
   public class FurnitureImageWidget implements _SafeCls_6247, _SafeCls_5993
   {
      
      public static const TYPE:String = "furniture_image";
      
      private static const _SafeStr_10796:String = "furniture_image:furnitureType";
      
      private static const SCALE_KEY:String = "furniture_image:scale";
      
      private static const _SafeStr_10385:String = "furniture_image:direction";
      
      private static const ITEM_TYPE_FLOOR:int = 0;
      
      private static const ITEM_TYPE_WALL:int = 1;
      
      private static const _SafeStr_8089:Array = ["northeast","east","southeast","south","southwest","west","northwest","north"];
      
      private static const SCALES:Array = [32,64];
      
      private static const FURNITURE_TYPE_DEFAULT:PropertyStruct = new PropertyStruct("furniture_image:furnitureType","table_plasto_square","String",false);
      
      private static const SCALE_DEFAULT:PropertyStruct = new PropertyStruct("furniture_image:scale",64,"int",false,SCALES);
      
      private static const DIRECTION_DEFAULT:PropertyStruct = new PropertyStruct("furniture_image:direction",_SafeStr_8089[2],"String",false,_SafeStr_8089);
      
      private var _disposed:Boolean;
      
      private var _SafeStr_6691:_SafeCls_6062;
      
      private var _windowManager:HabboWindowManagerComponent;
      
      private var _SafeStr_2622:_SafeCls_5986;
      
      private var _bitmap:_SafeCls_6139;
      
      private var _SafeStr_6765:IRegionWindow;
      
      private var _SafeStr_8022:String = "table_plasto_square";
      
      private var _SafeStr_3537:int = int(SCALE_DEFAULT.value);
      
      private var _SafeStr_3136:int = _SafeStr_8089.indexOf(String(DIRECTION_DEFAULT.value));
      
      private var _SafeStr_7822:_SafeCls_58;
      
      private var _SafeStr_2830:String;
      
      private var _SafeStr_2250:int = 0;
      
      private var _SafeStr_3054:IStuffData = null;
      
      public function FurnitureImageWidget(param1:_SafeCls_6062, param2:HabboWindowManagerComponent)
      {
         super();
         _SafeStr_6691 = param1;
         _windowManager = param2;
         _SafeStr_7822 = new _SafeCls_58();
         _SafeStr_2622 = _windowManager.buildFromXML(_windowManager.assets.getAssetByName("furniture_image_xml").content as XML) as _SafeCls_5986;
         _bitmap = _SafeStr_2622.findChildByName("bitmap") as _SafeCls_6139;
         _SafeStr_6765 = _SafeStr_2622.findChildByName("region") as IRegionWindow;
         _SafeStr_6765.addEventListener("WME_CLICK",onClick);
         refresh();
         _SafeStr_6691.rootWindow = _SafeStr_2622;
         _SafeStr_2622.width = _SafeStr_6691.width;
         _SafeStr_2622.height = _SafeStr_6691.height;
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
         var _loc1_:Array = [];
         if(_disposed)
         {
            return _loc1_;
         }
         _loc1_.push(FURNITURE_TYPE_DEFAULT.withValue(_SafeStr_8022));
         _loc1_.push(SCALE_DEFAULT.withValue(_SafeStr_3537));
         _loc1_.push(DIRECTION_DEFAULT.withValue(_SafeStr_8089[_SafeStr_3136]));
         return _loc1_;
      }
      
      public function set properties(param1:Array) : void
      {
         for each(var _loc2_ in param1)
         {
            switch(_loc2_.key)
            {
               case "furniture_image:furnitureType":
                  furnitureType = String(_loc2_.value);
                  break;
               case "furniture_image:scale":
                  scale = int(_loc2_.value);
                  break;
               case "furniture_image:direction":
                  direction = _SafeStr_8089.indexOf(String(_loc2_.value));
            }
         }
      }
      
      public function get furnitureType() : String
      {
         return _SafeStr_8022;
      }
      
      public function set furnitureType(param1:String) : void
      {
         _SafeStr_8022 = param1;
         refresh();
      }
      
      public function get scale() : int
      {
         return _SafeStr_3537;
      }
      
      public function set scale(param1:int) : void
      {
         _SafeStr_3537 = param1;
         refresh();
      }
      
      public function get direction() : int
      {
         return _SafeStr_3136;
      }
      
      public function set direction(param1:int) : void
      {
         _SafeStr_3136 = param1;
         refresh();
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         var _loc3_:String = _SafeStr_7822.getValue(param1);
         if(_loc3_ == _SafeStr_8022)
         {
            refresh();
         }
      }
      
      public function imageFailed(param1:int) : void
      {
      }
      
      private function refresh() : void
      {
         var _loc1_:_SafeCls_6123 = null;
         var _loc2_:String = null;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:String = null;
         _bitmap.bitmap = null;
         if(_windowManager.roomEngine != null)
         {
            _loc2_ = "std";
            _loc5_ = _windowManager.roomEngine.getFurnitureTypeId(_SafeStr_8022);
            if(_SafeStr_2250 == 0)
            {
               _loc1_ = _windowManager.roomEngine.getFurnitureImage(_loc5_,new Vector3d(_SafeStr_3136 * 45,0,0),_SafeStr_3537,this,0,_SafeStr_2830,-1,-1,_SafeStr_3054);
            }
            else
            {
               _loc1_ = _windowManager.roomEngine.getWallItemImage(_loc5_,new Vector3d(_SafeStr_3136 * 45,0,0),_SafeStr_3537,this,0,_SafeStr_3054 ? _SafeStr_3054.getLegacyString() : "");
            }
            if(_loc1_ != null)
            {
               _loc4_ = _loc1_.id;
               _SafeStr_7822.remove(_loc4_);
               if(_loc4_ > 0)
               {
                  _SafeStr_7822.add(_loc4_,_SafeStr_8022);
               }
               _bitmap.bitmap = _loc1_.data;
               _bitmap.disposesBitmap = true;
            }
         }
         if(_bitmap.bitmap == null || _bitmap.bitmap.width < 2)
         {
            _loc3_ = "placeholder_furni" + (_SafeStr_3537 == 32 ? "_small" : "") + "_png";
            _bitmap.bitmap = _windowManager.assets.getAssetByName(_loc3_).content as BitmapData;
            _bitmap.disposesBitmap = false;
         }
         _bitmap.invalidate();
         _SafeStr_6691.width = _bitmap.bitmap.width;
         _SafeStr_6691.height = _bitmap.bitmap.height;
      }
      
      private function onClick(param1:WindowMouseEvent) : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5993 = "_-y1q"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6123 = "_-d1X"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6247 = "_-52y"
 * @identifier _SafeStr_2250 = "_-E1Q"
 * @identifier _SafeStr_2622 = "_-w1N"
 * @identifier _SafeStr_2830 = "_-84"
 * @identifier _SafeStr_3054 = "_-l1z"
 * @identifier _SafeStr_3136 = "_-d1l"
 * @identifier _SafeStr_3537 = "_-K1q"
 * @identifier _SafeStr_6691 = "_-f10"
 * @identifier _SafeStr_6765 = "_-y1l"
 * @identifier _SafeStr_7822 = "_-ED"
 * @identifier _SafeStr_8022 = "_-W4"
 * @identifier _SafeStr_8089 = "_-61B"
 * @identifier _SafeStr_10385 = "_-92G"
 * @identifier _SafeStr_10796 = "_-D2i"
 */
