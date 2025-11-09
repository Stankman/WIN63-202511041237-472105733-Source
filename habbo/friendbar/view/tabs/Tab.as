package com.sulake.habbo.friendbar.view.tabs
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.avatar._SafeCls_4301;
   import com.sulake.habbo.friendbar.data._SafeCls_5987;
   import com.sulake.habbo.friendbar.view._SafeCls_6047;
   import com.sulake.habbo.friendbar.view.utils.TextCropper;
   import com.sulake.habbo.friendlist._SafeCls_4501;
   import com.sulake.habbo.game._SafeCls_4299;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.tracking._SafeCls_4304;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.geom.Point;
   
   public class Tab implements ITab
   {
      
      public static var WIDTH:int = 127;
      
      public static var HEIGHT:int = 36;
      
      public static var DATA:_SafeCls_5987;
      
      public static var FRIENDS:_SafeCls_4501;
      
      public static var GAMES:_SafeCls_4299;
      
      public static var VIEW:_SafeCls_6047;
      
      public static var ASSETS:_SafeCls_55;
      
      public static var WINDOWING:_SafeCls_4295;
      
      public static var _SafeStr_6888:_SafeCls_52;
      
      public static var TRACKING:_SafeCls_4304;
      
      public static var CROPPER:TextCropper;
      
      public static var AVATAR_RENDER_MANAGER:_SafeCls_4301;
      
      protected static const _SafeStr_10656:Boolean = false;
      
      protected static const _MOTION_TIME:int = 80;
      
      protected static const _SafeStr_10357:int = 3;
      
      protected var _window:_SafeCls_5986;
      
      protected var _SafeStr_6627:Boolean;
      
      private var _SafeStr_8972:Boolean;
      
      private var _selected:Boolean;
      
      private var _disposed:Boolean;
      
      public function Tab()
      {
         super();
      }
      
      public function get window() : _SafeCls_5986
      {
         return _window;
      }
      
      public function get selected() : Boolean
      {
         return _selected;
      }
      
      public function get recycled() : Boolean
      {
         return _SafeStr_6627;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      protected function get exposed() : Boolean
      {
         return _SafeStr_8972;
      }
      
      public function select(param1:Boolean) : void
      {
         conceal();
         _selected = true;
      }
      
      public function deselect(param1:Boolean) : void
      {
         _selected = false;
      }
      
      public function recycle() : void
      {
         conceal();
         _SafeStr_6627 = true;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_window)
            {
               _window.dispose();
               _window = null;
            }
            _disposed = true;
         }
      }
      
      protected function expose() : void
      {
         _SafeStr_8972 = true;
      }
      
      protected function conceal() : void
      {
         _SafeStr_8972 = false;
      }
      
      protected function onMouseClick(param1:WindowMouseEvent) : void
      {
         if(disposed || recycled)
         {
            return;
         }
         if(selected)
         {
            VIEW.deSelect(true);
         }
         else
         {
            VIEW.selectTab(this,true);
         }
      }
      
      protected function onMouseOver(param1:WindowMouseEvent) : void
      {
         if(disposed || recycled)
         {
            return;
         }
         if(!selected)
         {
            expose();
         }
      }
      
      protected function onMouseOut(param1:WindowMouseEvent) : void
      {
         if(disposed || recycled || _window == null)
         {
            return;
         }
         if(!selected)
         {
            if(!_window.hitTestGlobalPoint(new Point(param1.stageX,param1.stageY)))
            {
               conceal();
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4299 = "_-k1A"
 * @identifier _SafeCls_4301 = "_-82z"
 * @identifier _SafeCls_4304 = "_-SA"
 * @identifier _SafeCls_4501 = "_-b1J"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5987 = "_-y1Q"
 * @identifier _SafeCls_6047 = "_-01F"
 * @identifier _SafeStr_6627 = "_-Sk"
 * @identifier _SafeStr_6888 = "_-826"
 * @identifier _SafeStr_8972 = "_-df"
 * @identifier _SafeStr_10357 = "_-n1x"
 * @identifier _SafeStr_10656 = "_-c1B"
 */
