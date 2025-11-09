package com.sulake.habbo.ui.widget.furniture.friendfurni
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.handler._SafeCls_6271;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.window._SafeCls_4295;
   
   public class FriendFurniConfirmWidget extends RoomWidgetBase
   {
      
      private var _stuffId:int = -1;
      
      private var _window:_SafeCls_6138;
      
      private var _SafeStr_9795:int = -1;
      
      public function FriendFurniConfirmWidget(param1:IRoomWidgetHandler, param2:_SafeCls_4295, param3:_SafeCls_55, param4:_SafeCls_52)
      {
         super(param1,param2,param3,param4);
         confirmWidgetHandler.widget = this;
      }
      
      override public function dispose() : void
      {
         _stuffId = -1;
         destroyWindow();
         super.dispose();
      }
      
      override public function get mainWindow() : _SafeCls_5959
      {
         return _window;
      }
      
      public function open(param1:int, param2:Boolean) : void
      {
         if(_window && _window.visible && _stuffId != -1)
         {
            confirmWidgetHandler.sendLockConfirm(_stuffId,false);
            destroyWindow();
         }
         _stuffId = param1;
         createWindow();
         if(!param2)
         {
            _window.findChildByName("other_locked_container").height = 0;
         }
         else
         {
            _window.findChildByName("other_locked_container").height = _SafeStr_9795;
            _window.findChildByName("message").visible = false;
         }
         mainWindow.visible = true;
      }
      
      public function close(param1:int) : void
      {
         if(param1 == _stuffId)
         {
            destroyWindow();
         }
      }
      
      public function otherConfirmed(param1:int) : void
      {
         if(_window != null && param1 == _stuffId)
         {
            IStaticBitmapWrapperWindow(_window.findChildByName("lock")).assetUri = "${image.library.url}furniextras/locked_image.png";
            _window.findChildByName("message").visible = true;
         }
      }
      
      private function createWindow() : void
      {
         if(_window != null)
         {
            return;
         }
         _window = _SafeCls_6138(windowManager.buildFromXML(XML(assets.getAssetByName("lock_confirm_xml").content)));
         _window.procedure = windowProcedure;
         _SafeStr_9795 = _window.findChildByName("other_locked_container").height;
         _window.center();
      }
      
      private function destroyWindow() : void
      {
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      private function get confirmWidgetHandler() : _SafeCls_6271
      {
         return _SafeCls_6271(_SafeStr_6562);
      }
      
      private function windowProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            switch(param2.name)
            {
               case "header_button_close":
               case "cancel_button":
                  confirmWidgetHandler.sendLockConfirm(_stuffId,false);
                  destroyWindow();
                  break;
               case "confirm_button":
                  confirmWidgetHandler.sendLockConfirm(_stuffId,true);
                  destroyWindow();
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
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6271 = "_-91c"
 * @identifier _SafeStr_6562 = "_-61m"
 * @identifier _SafeStr_9795 = "_-Jd"
 */
