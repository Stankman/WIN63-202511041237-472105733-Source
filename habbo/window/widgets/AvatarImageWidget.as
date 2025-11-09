package com.sulake.habbo.window.widgets
{
   import _SafePkg_166._SafeCls_450;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.iterators.EmptyIterator;
   import com.sulake.core.window.utils.IIterator;
   import com.sulake.core.window.utils.PropertyStruct;
   import com.sulake.habbo.avatar._SafeCls_5991;
   import com.sulake.habbo.avatar._SafeCls_4502;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.filters.ColorMatrixFilter;
   import flash.geom.Point;
   
   public class AvatarImageWidget implements _SafeCls_6167, _SafeCls_4502
   {
      
      public static const TYPE:String = "avatar_image";
      
      private static const FIGURE_KEY:String = "avatar_image:figure";
      
      private static const SCALE_KEY:String = "avatar_image:scale";
      
      private static const _SafeStr_10655:String = "avatar_image:only_head";
      
      private static const CROPPED_KEY:String = "avatar_image:cropped";
      
      private static const _SafeStr_10385:String = "avatar_image:direction";
      
      private static const _SafeStr_8089:Array = ["northeast","east","southeast","south","southwest","west","northwest","north"];
      
      private static const FIGURE_DEFAULT:PropertyStruct = new PropertyStruct("avatar_image:figure","hd-180-1.ch-210-66.lg-270-82.sh-290-81","String");
      
      private static const SCALE_DEFAULT:PropertyStruct = new PropertyStruct("avatar_image:scale","h","String",false,["sh","h"]);
      
      private static const ONLY_HEAD_DEFAULT:PropertyStruct = new PropertyStruct("avatar_image:only_head",false,"Boolean");
      
      private static const CROPPED_DEFAULT:PropertyStruct = new PropertyStruct("avatar_image:cropped",false,"Boolean");
      
      private static const DIRECTION_DEFAULT:PropertyStruct = new PropertyStruct("avatar_image:direction",_SafeStr_8089[2],"String",false,_SafeStr_8089);
      
      private var _disposed:Boolean;
      
      private var _SafeStr_6691:_SafeCls_6062;
      
      private var _windowManager:HabboWindowManagerComponent;
      
      private var _SafeStr_2622:_SafeCls_5986;
      
      private var _bitmap:_SafeCls_6139;
      
      private var _SafeStr_6765:IRegionWindow;
      
      private var _SafeStr_2519:String = String(FIGURE_DEFAULT.value);
      
      private var _SafeStr_9874:Boolean = false;
      
      private var _SafeStr_3537:String = String(SCALE_DEFAULT.value);
      
      private var _SafeStr_7266:Boolean = Boolean(ONLY_HEAD_DEFAULT.value);
      
      private var _cropped:Boolean = Boolean(CROPPED_DEFAULT.value);
      
      private var _SafeStr_3136:int = _SafeStr_8089.indexOf(String(DIRECTION_DEFAULT.value));
      
      private var _SafeStr_2533:int;
      
      private var _SafeStr_8466:Boolean;
      
      private const rc:Number = 0.3333333333333333;
      
      private const gc:Number = 0.3333333333333333;
      
      private const bc:Number = 0.3333333333333333;
      
      public function AvatarImageWidget(param1:_SafeCls_6062, param2:HabboWindowManagerComponent)
      {
         super();
         _SafeStr_6691 = param1;
         _windowManager = param2;
         _SafeStr_2622 = _windowManager.buildFromXML(_windowManager.assets.getAssetByName("avatar_image_xml").content as XML) as _SafeCls_5986;
         _bitmap = _SafeStr_2622.findChildByName("bitmap") as _SafeCls_6139;
         _SafeStr_6765 = _SafeStr_2622.findChildByName("region") as IRegionWindow;
         _SafeStr_6765.addEventListener("WME_CLICK",onClick);
         refresh();
         _SafeStr_6691.rootWindow = _SafeStr_2622;
         _SafeStr_2622.width = _SafeStr_6691.width;
         _SafeStr_2622.height = _SafeStr_6691.height;
      }
      
      private static function cleanupAvatarString(param1:String) : String
      {
         return param1 == null || param1.length == 0 ? String(FIGURE_DEFAULT.value) : param1.replace(/NaN/g,"");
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
            if(_SafeStr_8466)
            {
               _windowManager.avatarRenderer.events.removeEventListener("AVATAR_RENDER_READY",onAvatarRendererReady);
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
         _loc1_.push(FIGURE_DEFAULT.withValue(_SafeStr_2519));
         _loc1_.push(SCALE_DEFAULT.withValue(_SafeStr_3537));
         _loc1_.push(ONLY_HEAD_DEFAULT.withValue(_SafeStr_7266));
         _loc1_.push(CROPPED_DEFAULT.withValue(_cropped));
         _loc1_.push(DIRECTION_DEFAULT.withValue(_SafeStr_8089[_SafeStr_3136]));
         return _loc1_;
      }
      
      public function set properties(param1:Array) : void
      {
         for each(var _loc2_ in param1)
         {
            switch(_loc2_.key)
            {
               case "avatar_image:figure":
                  figure = String(_loc2_.value);
                  break;
               case "avatar_image:scale":
                  scale = String(_loc2_.value);
                  break;
               case "avatar_image:only_head":
                  onlyHead = Boolean(_loc2_.value);
                  break;
               case "avatar_image:cropped":
                  cropped = Boolean(_loc2_.value);
                  break;
               case "avatar_image:direction":
                  direction = _SafeStr_8089.indexOf(String(_loc2_.value));
            }
         }
      }
      
      public function get figure() : String
      {
         return _SafeStr_2519;
      }
      
      public function set figure(param1:String) : void
      {
         if(param1 != _SafeStr_2519)
         {
            _SafeStr_9874 = param1 == null || param1.length == 0;
            _SafeStr_2519 = cleanupAvatarString(param1);
            refresh();
         }
      }
      
      public function get scale() : String
      {
         return _SafeStr_3537;
      }
      
      public function set scale(param1:String) : void
      {
         if(param1 != _SafeStr_3537)
         {
            _SafeStr_3537 = param1;
            refresh();
         }
      }
      
      public function get onlyHead() : Boolean
      {
         return _SafeStr_7266;
      }
      
      public function set onlyHead(param1:Boolean) : void
      {
         if(param1 != _SafeStr_7266)
         {
            _SafeStr_7266 = param1;
            refresh();
         }
      }
      
      public function get cropped() : Boolean
      {
         return _cropped;
      }
      
      public function set cropped(param1:Boolean) : void
      {
         if(param1 != _cropped)
         {
            _cropped = param1;
            refresh();
         }
      }
      
      public function get direction() : int
      {
         return _SafeStr_3136;
      }
      
      public function set direction(param1:int) : void
      {
         if(param1 != _SafeStr_3136)
         {
            _SafeStr_3136 = param1;
            refresh();
         }
      }
      
      public function get userId() : int
      {
         return _SafeStr_2533;
      }
      
      public function set userId(param1:int) : void
      {
         if(_SafeStr_2533 != param1)
         {
            _SafeStr_2533 = param1;
            _SafeStr_6765.visible = _SafeStr_2533 > 0;
         }
      }
      
      public function avatarImageReady(param1:String) : void
      {
         if(cleanupAvatarString(param1) == _SafeStr_2519)
         {
            refresh();
         }
      }
      
      private function onAvatarRendererReady(param1:Event) : void
      {
         _SafeStr_8466 = false;
         _windowManager.avatarRenderer.events.removeEventListener("AVATAR_RENDER_READY",onAvatarRendererReady);
         refresh();
      }
      
      private function refresh() : void
      {
         var _loc3_:Number = NaN;
         var _loc1_:_SafeCls_5991 = null;
         var _loc2_:String = null;
         _bitmap.bitmap = null;
         if(_windowManager.avatarRenderer != null)
         {
            if(!_windowManager.avatarRenderer.isReady)
            {
               if(!_SafeStr_8466)
               {
                  _windowManager.avatarRenderer.events.addEventListener("AVATAR_RENDER_READY",onAvatarRendererReady);
                  _SafeStr_8466 = true;
               }
            }
            else
            {
               _loc3_ = _SafeStr_3537 == "h" ? 1 : 0.5;
               _loc1_ = _windowManager.avatarRenderer.createAvatarImage(_SafeStr_2519,"h",null,this);
               if(_loc1_ != null)
               {
                  _loc1_.setDirection(_SafeStr_7266 ? "head" : "full",_SafeStr_3136);
                  if(_cropped)
                  {
                     _bitmap.bitmap = _loc1_.getCroppedImage(_SafeStr_7266 ? "head" : "full",_loc3_);
                  }
                  else
                  {
                     _bitmap.bitmap = _loc1_.getImage(_SafeStr_7266 ? "head" : "full",true,_loc3_);
                  }
                  if(_SafeStr_9874)
                  {
                     greyBitmap(_bitmap);
                  }
                  _bitmap.disposesBitmap = true;
                  _loc1_.dispose();
               }
            }
         }
         if(_bitmap.bitmap == null || _bitmap.bitmap.width < 2)
         {
            _loc2_ = "placeholder_avatar" + (_SafeStr_3537 == "sh" ? "_small" : "") + (_SafeStr_7266 ? "_head" : "") + (_cropped ? "_cropped" : "") + "_png";
            _bitmap.bitmap = _windowManager.assets.getAssetByName(_loc2_).content as BitmapData;
            _bitmap.disposesBitmap = false;
            greyBitmap(_bitmap);
         }
         _bitmap.invalidate();
         _SafeStr_6691.width = _bitmap.bitmap.width;
         _SafeStr_6691.height = _bitmap.bitmap.height;
      }
      
      private function greyBitmap(param1:_SafeCls_6139) : void
      {
         _bitmap.bitmap.applyFilter(_bitmap.bitmap,_bitmap.bitmap.rect,new Point(),new ColorMatrixFilter([0.3333333333333333,0.3333333333333333,0.3333333333333333,0,0,0.3333333333333333,0.3333333333333333,0.3333333333333333,0,0,0.3333333333333333,0.3333333333333333,0.3333333333333333,0,0,0,0,0,1,0]));
      }
      
      private function onClick(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_2533 > 0)
         {
            _windowManager.communication.connection.send(new _SafeCls_450(_SafeStr_2533));
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_450 = "_-PF"
 * @identifier _SafeCls_4502 = "_-MO"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5991 = "_-Ag"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6167 = "_-AY"
 * @identifier _SafePkg_166 = "_-71J"
 * @identifier _SafeStr_2519 = "_-81N"
 * @identifier _SafeStr_2533 = "_-g1E"
 * @identifier _SafeStr_2622 = "_-w1N"
 * @identifier _SafeStr_3136 = "_-d1l"
 * @identifier _SafeStr_3537 = "_-K1q"
 * @identifier _SafeStr_6691 = "_-f10"
 * @identifier _SafeStr_6765 = "_-y1l"
 * @identifier _SafeStr_7266 = "_-vV"
 * @identifier _SafeStr_8089 = "_-61B"
 * @identifier _SafeStr_8466 = "_-52k"
 * @identifier _SafeStr_9874 = "_-K1c"
 * @identifier _SafeStr_10385 = "_-92G"
 * @identifier _SafeStr_10655 = "_-fJ"
 */
