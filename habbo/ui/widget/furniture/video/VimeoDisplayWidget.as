package com.sulake.habbo.ui.widget.furniture.video
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6051;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.handler._SafeCls_6269;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.room.object.IRoomObject;
   import com.vimeo.api.VimeoPlayer;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class VimeoDisplayWidget extends RoomWidgetBase
   {
      
      private static const _SafeStr_10607:String = "9a106b76302cbce891b714afdc6a0c93";
      
      private var _SafeStr_2270:VimeoPlayer;
      
      private var _window:_SafeCls_5986;
      
      private var _roomObject:IRoomObject;
      
      public function VimeoDisplayWidget(param1:IRoomWidgetHandler, param2:_SafeCls_4295, param3:_SafeCls_55, param4:_SafeCls_52)
      {
         super(param1,param2,param3,param4);
         ownHandler.widget = this;
      }
      
      private function get ownHandler() : _SafeCls_6269
      {
         return _SafeStr_6562 as _SafeCls_6269;
      }
      
      override public function get mainWindow() : _SafeCls_5959
      {
         return _window;
      }
      
      public function show(param1:IRoomObject, param2:Boolean, param3:int) : void
      {
         _roomObject = param1;
         createWindow(param2,param3);
         _window.visible = true;
      }
      
      private function createWindow(param1:Boolean, param2:int) : void
      {
         if(_window != null)
         {
            return;
         }
         _window = windowManager.buildFromXML(XML(assets.getAssetByName("vimeo_viewer_xml").content)) as _SafeCls_5986;
         _window.findChildByName("video_id_editor").visible = param1;
         _window.findChildByName("video_wrapper").visible = param2 > 0;
         _window.procedure = windowProcedure;
         _window.center();
         var _loc3_:_SafeCls_6051 = _SafeCls_6051(_window.findChildByName("video_wrapper"));
         _SafeStr_2270 = new VimeoPlayer("9a106b76302cbce891b714afdc6a0c93",param2,_loc3_.width,_loc3_.height);
         _loc3_.setDisplayObject(_SafeStr_2270);
         _SafeStr_2270.addEventListener("mouseUp",onVideoMouseEvent);
         _SafeStr_2270.addEventListener("mouseMove",onVideoMouseEvent);
      }
      
      private function onVideoMouseEvent(param1:MouseEvent) : void
      {
         if(_window != null)
         {
            DisplayObject(param1.target).stage.dispatchEvent(param1);
         }
      }
      
      private function windowProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         switch(param1.type)
         {
            case "WME_CLICK":
               var _loc4_:* = param2.name;
               if("header_button_close" !== _loc4_)
               {
                  break;
               }
               hide(_roomObject);
               break;
            case "WE_RESIZE":
               _loc4_ = param2.name;
               if("video_wrapper" !== _loc4_)
               {
                  break;
               }
               if(_SafeStr_2270 != null)
               {
                  _SafeStr_2270.setSize(param2.width,param2.height);
               }
               break;
            case "WKE_KEY_DOWN":
               if(WindowKeyboardEvent(param1).charCode == 13)
               {
                  var _loc3_:int = int(_window.findChildByName("video_id").caption);
                  ownHandler.setVideo(_roomObject,0);
                  _window.findChildByName("video_wrapper").visible = 0 > 0;
                  _SafeStr_2270.loadVideo(0);
               }
         }
      }
      
      public function hide(param1:IRoomObject) : void
      {
         if(_roomObject != param1)
         {
            return;
         }
         if(_SafeStr_2270 != null)
         {
            _SafeStr_2270.destroy();
            _SafeStr_2270 = null;
         }
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
         _roomObject = null;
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
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6051 = "_-dD"
 * @identifier _SafeCls_6269 = "_-V1Z"
 * @identifier _SafeStr_2270 = "_-22D"
 * @identifier _SafeStr_6562 = "_-61m"
 * @identifier _SafeStr_10607 = "_-G2q"
 */
