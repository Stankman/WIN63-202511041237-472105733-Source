package com.sulake.habbo.ui.handler
{
   import _SafePkg_474._SafeCls_929;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.communication.messages.outgoing.camera._SafeCls_915;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.IRoomWidgetHandlerContainer;
   import com.sulake.habbo.ui.RoomDesktop;
   import com.sulake.habbo.ui.widget.camera.RoomThumbnailCameraWidget;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUpdateEvent;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMessage;
   import flash.events.Event;
   
   public class RoomThumbnailCameraWidgetHandler implements IRoomWidgetHandler, _SafeCls_47
   {
      
      private var _container:IRoomWidgetHandlerContainer = null;
      
      private var _SafeStr_7491:RoomDesktop;
      
      private var _SafeStr_6541:RoomThumbnailCameraWidget;
      
      private var _SafeStr_9059:_SafeCls_929;
      
      public function RoomThumbnailCameraWidgetHandler(param1:RoomDesktop)
      {
         super();
         _SafeStr_7491 = param1;
      }
      
      public function get roomDesktop() : RoomDesktop
      {
         return _SafeStr_7491;
      }
      
      public function getProcessedEvents() : Array
      {
         return [];
      }
      
      public function getWidgetMessages() : Array
      {
         return null;
      }
      
      public function processWidgetMessage(param1:RoomWidgetMessage) : RoomWidgetUpdateEvent
      {
         return null;
      }
      
      public function set widget(param1:RoomThumbnailCameraWidget) : void
      {
         _SafeStr_6541 = param1;
      }
      
      public function set container(param1:IRoomWidgetHandlerContainer) : void
      {
         _container = param1;
         _SafeStr_9059 = new _SafeCls_929(onThumbnailStatus);
         _container.connection.addMessageEvent(_SafeStr_9059);
      }
      
      public function dispose() : void
      {
         if(_container && _container.connection && _SafeStr_9059)
         {
            _container.connection.removeMessageEvent(_SafeStr_9059);
         }
      }
      
      public function get disposed() : Boolean
      {
         return false;
      }
      
      public function processEvent(param1:Event) : void
      {
      }
      
      public function update() : void
      {
      }
      
      public function get type() : String
      {
         return "RWE_ROOM_THUMBNAIL_CAMERA";
      }
      
      public function get container() : IRoomWidgetHandlerContainer
      {
         return _container;
      }
      
      public function collectPhotoData() : _SafeCls_915
      {
         return _SafeCls_915(_SafeStr_7491.roomEngine.getRenderRoomMessage(_SafeStr_6541.viewPort,_SafeStr_7491.roomBackgroundColor,true));
      }
      
      public function sendPhotoData(param1:_SafeCls_915) : void
      {
         _container.connection.send(param1);
      }
      
      private function onThumbnailStatus(param1:_SafeCls_929) : void
      {
         _SafeStr_6541.destroy();
         if(param1.getParser().isOk())
         {
            _container.windowManager.alert("${navigator.thumbnail.camera.title}","${navigator.thumbnail.camera.success}",16,null);
         }
         else if(param1.getParser().isRenderLimitHit())
         {
            _container.windowManager.alert("${generic.alert.title}","${camera.render.count.info}",0,null);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_915 = "_-42X"
 * @identifier _SafeCls_929 = "_-s7"
 * @identifier _SafePkg_474 = "_-A29"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_7491 = "_-1Y"
 * @identifier _SafeStr_9059 = "_-v1m"
 */
