package com.sulake.habbo.window.widgets
{
   import _SafePkg_162._SafeCls_203;
   import _SafePkg_162._SafeCls_783;
   import _SafePkg_166._SafeCls_286;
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
   import com.sulake.habbo.window.enum._SafeCls_6177;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class BadgeImageWidget implements _SafeCls_6241
   {
      
      public static const TYPE:String = "badge_image";
      
      private static const _SafeStr_11009:String = "badge_image:type";
      
      private static const _SafeStr_10593:String = "badge_image:badge_id";
      
      private static const TYPE_DEFAULT:PropertyStruct = new PropertyStruct("badge_image:type","normal","String",false,_SafeCls_6177.ALL);
      
      private static const ID_DEFAULT:PropertyStruct = new PropertyStruct("badge_image:badge_id","","String");
      
      private var _disposed:Boolean;
      
      private var _SafeStr_6691:_SafeCls_6062;
      
      private var _windowManager:HabboWindowManagerComponent;
      
      private var _SafeStr_8151:Boolean;
      
      private var _SafeStr_2622:_SafeCls_5986;
      
      private var _bitmap:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_6765:IRegionWindow;
      
      private var _SafeStr_2391:String = String(TYPE_DEFAULT.value);
      
      private var _SafeStr_2649:String = String(ID_DEFAULT.value);
      
      private var _groupId:int;
      
      private var _SafeStr_8642:_SafeCls_203;
      
      private var _SafeStr_7780:_SafeCls_783;
      
      public function BadgeImageWidget(param1:_SafeCls_6062, param2:HabboWindowManagerComponent)
      {
         super();
         _SafeStr_6691 = param1;
         _windowManager = param2;
         _SafeStr_2622 = _windowManager.buildFromXML(_windowManager.assets.getAssetByName("badge_image_xml").content as XML) as _SafeCls_5986;
         _bitmap = _SafeStr_2622.findChildByName("bitmap") as IStaticBitmapWrapperWindow;
         _SafeStr_6765 = _SafeStr_2622.findChildByName("region") as IRegionWindow;
         _SafeStr_6765.addEventListener("WME_CLICK",onClick);
         _SafeStr_6691.rootWindow = _SafeStr_2622;
         _SafeStr_2622.width = _SafeStr_6691.width;
         _SafeStr_2622.height = _SafeStr_6691.height;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            groupId = 0;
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
         _loc2_.push(TYPE_DEFAULT.withValue(_SafeStr_2391));
         _loc2_.push(ID_DEFAULT.withValue(_SafeStr_2649));
         for each(var _loc1_ in _bitmap.properties)
         {
            if(_loc1_.key != "asset_uri")
            {
               _loc2_.push(_loc1_.withNameSpace("badge_image"));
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
            switch(_loc2_.key)
            {
               case "badge_image:type":
                  type = String(_loc2_.value);
                  break;
               case "badge_image:badge_id":
                  badgeId = String(_loc2_.value);
            }
            if(_loc2_.key != "badge_image:asset_uri")
            {
               _loc3_.push(_loc2_.withoutNameSpace());
            }
         }
         _bitmap.properties = _loc3_;
         _SafeStr_8151 = false;
         refresh();
      }
      
      public function get type() : String
      {
         return _SafeStr_2391;
      }
      
      public function set type(param1:String) : void
      {
         _SafeStr_2391 = param1;
         refresh();
      }
      
      public function get badgeId() : String
      {
         return _SafeStr_2649;
      }
      
      public function set badgeId(param1:String) : void
      {
         _SafeStr_2649 = param1;
         refresh();
      }
      
      public function get groupId() : int
      {
         return _groupId;
      }
      
      public function set groupId(param1:int) : void
      {
         _groupId = param1;
         var _loc2_:Boolean = _SafeStr_2391 == "group" && _groupId > 0;
         if(_windowManager != null && _windowManager.communication != null)
         {
            if(!_loc2_ && _SafeStr_7780 != null)
            {
               _windowManager.communication.removeHabboConnectionMessageEvent(_SafeStr_8642);
               _windowManager.communication.removeHabboConnectionMessageEvent(_SafeStr_7780);
               _SafeStr_8642 = null;
               _SafeStr_7780 = null;
            }
            else if(_loc2_ && _SafeStr_7780 == null)
            {
               _SafeStr_8642 = new _SafeCls_203(onGroupDetailsChanged);
               _SafeStr_7780 = new _SafeCls_783(onHabboGroupBadges);
               _windowManager.communication.addHabboConnectionMessageEvent(_SafeStr_8642);
               _windowManager.communication.addHabboConnectionMessageEvent(_SafeStr_7780);
            }
         }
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
      
      private function onClick(param1:WindowMouseEvent) : void
      {
         if(_groupId > 0)
         {
            _windowManager.communication.connection.send(new _SafeCls_286(_groupId,true));
         }
      }
      
      public function refresh() : void
      {
         if(_SafeStr_8151)
         {
            return;
         }
         _bitmap.assetUri = assetUri;
         _bitmap.blend = _SafeStr_6691.blend;
         _bitmap.invalidate();
      }
      
      private function get assetUri() : String
      {
         var _loc1_:String = "";
         if(_SafeStr_2649 != null && _SafeStr_2649.length > 0)
         {
            switch(_SafeStr_2391)
            {
               case "normal":
                  _loc1_ = "${image.library.url}album1584/" + _SafeStr_2649 + ".png";
                  break;
               case "group":
                  _loc1_ = _windowManager.getProperty("group.badge.url").replace("%imagerdata%",_SafeStr_2649);
                  break;
               case "perk":
                  _loc1_ = "${image.library.url}perk/" + _SafeStr_2649 + ".png";
            }
         }
         return _loc1_;
      }
      
      private function forceRefresh(param1:int, param2:String) : void
      {
         if(param1 != _groupId)
         {
            return;
         }
         _SafeStr_2649 = param2;
         _windowManager.resourceManager.removeAsset(assetUri);
         refresh();
      }
      
      private function onGroupDetailsChanged(param1:_SafeCls_203) : void
      {
         forceRefresh(param1.groupId,_SafeStr_2649);
      }
      
      private function onHabboGroupBadges(param1:_SafeCls_783) : void
      {
         if(param1.badges.hasKey(_groupId))
         {
            forceRefresh(_groupId,param1.badges[_groupId]);
         }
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
 * @identifier _SafeCls_203 = "_-i3"
 * @identifier _SafeCls_286 = "_-62b"
 * @identifier _SafeCls_783 = "_-oe"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6125 = "_-O1n"
 * @identifier _SafeCls_6177 = "_-L2B"
 * @identifier _SafeCls_6241 = "_-aM"
 * @identifier _SafePkg_162 = "_-529"
 * @identifier _SafePkg_166 = "_-71J"
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_2622 = "_-w1N"
 * @identifier _SafeStr_2649 = "_-vB"
 * @identifier _SafeStr_6691 = "_-f10"
 * @identifier _SafeStr_6765 = "_-y1l"
 * @identifier _SafeStr_7780 = "_-Vk"
 * @identifier _SafeStr_8151 = "_-a1h"
 * @identifier _SafeStr_8642 = "_-u4"
 * @identifier _SafeStr_10593 = "_-b8"
 * @identifier _SafeStr_11009 = "_-N2m"
 */
