package com.sulake.habbo.navigator.roomsettings
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.navigator.Util;
   import com.sulake.habbo.navigator._SafeCls_4297;
   import flash.geom.Rectangle;
   
   public class ConfirmDialogView implements _SafeCls_47
   {
      
      private var _window:_SafeCls_6138;
      
      private var _SafeStr_9156:Function;
      
      public function ConfirmDialogView(param1:_SafeCls_4297, param2:Function, param3:String, param4:String)
      {
         super();
         this._window = _SafeCls_6138(param1.getXmlWindow("ros_confirm"));
         this._SafeStr_9156 = param2;
         _window.findChildByTag("close").addEventListener("WME_CLICK",onCancel);
         _window.findChildByName("ok").addEventListener("WME_CLICK",onOk);
         _window.caption = param3;
         _window.findChildByName("message").caption = param4;
         var _loc5_:Rectangle = Util.getLocationRelativeTo(_window.desktop,_window.width,_window.height);
         _window.x = _loc5_.x;
         _window.y = _loc5_.y;
         _window.visible = true;
         _window.activate();
      }
      
      private function onCancel(param1:WindowMouseEvent) : void
      {
         dispose();
      }
      
      private function onOk(param1:WindowMouseEvent) : void
      {
         _SafeStr_9156.apply();
         dispose();
      }
      
      public function dispose() : void
      {
         if(_window != null)
         {
            _window.destroy();
            _window = null;
         }
         _SafeStr_9156 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _window == null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_4297 = "_-AX"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeStr_9156 = "_-Nz"
 */
