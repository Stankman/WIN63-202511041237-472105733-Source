package com.sulake.habbo.friendbar.view.tabs.tokens
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.motion.DropBounce;
   import com.sulake.core.window.motion._SafeCls_6228;
   import com.sulake.habbo.friendbar.data._SafeCls_6148;
   import com.sulake.habbo.game._SafeCls_4299;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.geom.Rectangle;
   
   public class Token implements _SafeCls_47
   {
      
      protected static var _WINDOW_MANAGER:_SafeCls_4295;
      
      protected static var _SafeStr_10062:_SafeCls_55;
      
      protected static var _GAMES:_SafeCls_4299;
      
      protected static const TITLE:String = "title";
      
      protected static const MESSAGE:String = "message";
      
      protected static const ICON_RECTANGLE:Rectangle = new Rectangle(0,0,25,25);
      
      protected var _icon:IRegionWindow;
      
      protected var _window:_SafeCls_5986;
      
      protected var _disposed:Boolean;
      
      protected var _SafeStr_8034:_SafeCls_6148;
      
      public function Token(param1:_SafeCls_6148)
      {
         super();
         _SafeStr_8034 = param1;
      }
      
      public static function set WINDOWING(param1:_SafeCls_4295) : void
      {
         _WINDOW_MANAGER = param1;
      }
      
      public static function set ASSETS(param1:_SafeCls_55) : void
      {
         _SafeStr_10062 = param1;
      }
      
      public static function set GAMES(param1:_SafeCls_4299) : void
      {
         _GAMES = param1;
      }
      
      public function get typeCode() : int
      {
         return _SafeStr_8034.typeCode;
      }
      
      public function get viewOnce() : Boolean
      {
         return _SafeStr_8034.viewOnce;
      }
      
      public function get notification() : _SafeCls_6148
      {
         return _SafeStr_8034;
      }
      
      public function get iconElement() : _SafeCls_5959
      {
         return _icon;
      }
      
      public function get windowElement() : _SafeCls_5959
      {
         return _window;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         if(_icon)
         {
            _icon.dispose();
            _icon = null;
         }
         _SafeStr_8034 = null;
         _disposed = true;
      }
      
      protected function prepare(param1:String, param2:String, param3:String, param4:String) : void
      {
         _window = _WINDOW_MANAGER.buildFromXML(_SafeStr_10062.getAssetByName(param3).content as XML) as _SafeCls_5986;
         _window.findChildByName("title").caption = param1;
         _window.findChildByName("message").caption = param2 ? param2 : "";
         _icon = _WINDOW_MANAGER.create("ICON_" + typeCode,5,0,1,Token.ICON_RECTANGLE) as IRegionWindow;
         _icon.mouseThreshold = 0;
         var _loc5_:IStaticBitmapWrapperWindow = _WINDOW_MANAGER.create("BITMAP_" + typeCode,23,0,0,Token.ICON_RECTANGLE) as IStaticBitmapWrapperWindow;
         _loc5_.assetUri = param4;
         _icon.addChild(_loc5_);
         if(_SafeCls_6228.getMotionByTarget(_icon) == null)
         {
            _SafeCls_6228.runMotion(new DropBounce(_icon,600,32));
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4299 = "_-k1A"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6148 = "_-w1I"
 * @identifier _SafeCls_6228 = "_-W1e"
 * @identifier _SafeStr_8034 = "_-nI"
 * @identifier _SafeStr_10062 = "_-qY"
 */
