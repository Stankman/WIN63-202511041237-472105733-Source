package com.sulake.habbo.ui.handler
{
   import _SafePkg_474._SafeCls_790;
   import _SafePkg_474._SafeCls_632;
   import _SafePkg_474._SafeCls_473;
   import _SafePkg_474._SafeCls_699;
   import _SafePkg_474._SafeCls_1320;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.communication.messages.outgoing.camera._SafeCls_1209;
   import com.sulake.habbo.communication.messages.outgoing.camera._SafeCls_1290;
   import com.sulake.habbo.communication.messages.outgoing.camera._SafeCls_1115;
   import com.sulake.habbo.communication.messages.outgoing.camera._SafeCls_1183;
   import com.sulake.habbo.communication.messages.outgoing.camera._SafeCls_914;
   import com.sulake.habbo.toolbar.events.HabboToolbarEvent;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.IRoomWidgetHandlerContainer;
   import com.sulake.habbo.ui.RoomDesktop;
   import com.sulake.habbo.ui.widget.camera.CameraWidget;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUpdateEvent;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMessage;
   import flash.events.Event;
   
   public class CameraWidgetHandler implements IRoomWidgetHandler, _SafeCls_47
   {
      
      private var _disposed:Boolean = false;
      
      private var _container:IRoomWidgetHandlerContainer = null;
      
      private var _SafeStr_6541:CameraWidget;
      
      private var _SafeStr_8995:_SafeCls_473;
      
      private var _SafeStr_8832:_SafeCls_1320;
      
      private var _SafeStr_9026:_SafeCls_632;
      
      private var _SafeStr_8977:_SafeCls_699;
      
      private var _SafeStr_8730:_SafeCls_790;
      
      private var _SafeStr_7491:RoomDesktop;
      
      private var _SafeStr_2727:int = 999;
      
      private var _SafeStr_2659:int = 999;
      
      private var _SafeStr_2509:int = 999;
      
      public function CameraWidgetHandler(param1:RoomDesktop)
      {
         super();
         _SafeStr_7491 = param1;
         _SafeStr_8995 = new _SafeCls_473(onCameraStorageUrlEvent);
         _SafeStr_8832 = new _SafeCls_1320(onPurchaseOK);
         _SafeStr_9026 = new _SafeCls_632(onPublishStatus);
         _SafeStr_8977 = new _SafeCls_699(onCompetitionStatus);
         _SafeStr_8730 = new _SafeCls_790(onInitCameraEvent);
      }
      
      public function get creditPrice() : int
      {
         return _SafeStr_2727;
      }
      
      public function get ducketPrice() : int
      {
         return _SafeStr_2659;
      }
      
      public function get publishDucketPrice() : int
      {
         return _SafeStr_2509;
      }
      
      public function get type() : String
      {
         return "RWE_CAMERA";
      }
      
      public function get roomDesktop() : RoomDesktop
      {
         return _SafeStr_7491;
      }
      
      public function set roomDesktop(param1:RoomDesktop) : void
      {
         _SafeStr_7491 = param1;
      }
      
      public function set container(param1:IRoomWidgetHandlerContainer) : void
      {
         if(_container && _container.toolbar)
         {
            _container.toolbar.events.removeEventListener("HTE_ICON_CAMERA",onCameraRequested);
         }
         if(_container && _container.connection)
         {
            _container.connection.removeMessageEvent(_SafeStr_8995);
            _container.connection.removeMessageEvent(_SafeStr_8832);
            _container.connection.removeMessageEvent(_SafeStr_9026);
            _container.connection.removeMessageEvent(_SafeStr_8977);
            _container.connection.removeMessageEvent(_SafeStr_8730);
         }
         _container = param1;
         if(_container && _container.toolbar)
         {
            _container.toolbar.events.addEventListener("HTE_ICON_CAMERA",onCameraRequested);
         }
         if(_container)
         {
            _container.connection.addMessageEvent(_SafeStr_8995);
            _container.connection.addMessageEvent(_SafeStr_8832);
            _container.connection.addMessageEvent(_SafeStr_9026);
            _container.connection.addMessageEvent(_SafeStr_8977);
            _container.connection.addMessageEvent(_SafeStr_8730);
         }
      }
      
      public function sendInitCameraMessage() : void
      {
         if(_container.sessionDataManager.isPerkAllowed("CAMERA"))
         {
            _container.connection.send(new _SafeCls_1115());
         }
      }
      
      private function onInitCameraEvent(param1:_SafeCls_790) : void
      {
         _SafeStr_2727 = param1.getParser().getCreditPrice();
         _SafeStr_2659 = param1.getParser().getDucketPrice();
         _SafeStr_2509 = param1.getParser().getPublishDucketPrice();
      }
      
      private function onPurchaseOK(param1:_SafeCls_1320) : void
      {
         if(_SafeStr_6541)
         {
            _SafeStr_6541.purchaseSuccessful();
         }
      }
      
      private function onPublishStatus(param1:_SafeCls_632) : void
      {
         if(_SafeStr_6541)
         {
            _SafeStr_6541.publishingStatus(param1);
         }
      }
      
      private function onCompetitionStatus(param1:_SafeCls_699) : void
      {
         if(_SafeStr_6541)
         {
            _SafeStr_6541.competitionStatus(param1);
         }
      }
      
      private function onCameraStorageUrlEvent(param1:_SafeCls_473) : void
      {
         if(!_SafeStr_6541)
         {
            return;
         }
         var _loc2_:String = param1.getParser().url;
         _SafeStr_6541.setRenderedPhotoUrl(_loc2_);
      }
      
      public function get container() : IRoomWidgetHandlerContainer
      {
         return _container;
      }
      
      public function getWidgetMessages() : Array
      {
         return null;
      }
      
      public function processWidgetMessage(param1:RoomWidgetMessage) : RoomWidgetUpdateEvent
      {
         return null;
      }
      
      public function getProcessedEvents() : Array
      {
         return [];
      }
      
      public function processEvent(param1:Event) : void
      {
      }
      
      public function update() : void
      {
      }
      
      public function dispose() : void
      {
         if(_container && container.connection)
         {
            _container.connection.removeMessageEvent(_SafeStr_8995);
            _container.connection.removeMessageEvent(_SafeStr_8832);
            _container.connection.removeMessageEvent(_SafeStr_9026);
            _container.connection.removeMessageEvent(_SafeStr_8977);
            _container.connection.removeMessageEvent(_SafeStr_8730);
         }
         _disposed = true;
         _container = null;
         _SafeStr_7491 = null;
         _SafeStr_6541 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function set widget(param1:CameraWidget) : void
      {
         _SafeStr_6541 = param1;
      }
      
      private function onCameraRequested(param1:HabboToolbarEvent) : void
      {
         if(param1.type == "HTE_ICON_CAMERA")
         {
            if(_SafeStr_6541)
            {
               _SafeStr_6541.startTakingPhoto(param1.iconName);
            }
         }
      }
      
      public function confirmPhotoPurchase() : void
      {
         _container.connection.send(new _SafeCls_1209());
      }
      
      public function confirmPhotoPublish() : void
      {
         _container.connection.send(new _SafeCls_1290());
      }
      
      public function confirmPhotoCompetitionSubmit() : void
      {
         _container.connection.send(new _SafeCls_1183());
      }
      
      public function collectPhotoData() : _SafeCls_914
      {
         if(_SafeStr_7491 == null)
         {
            return null;
         }
         return _SafeStr_7491.roomEngine.getRenderRoomMessage(_SafeStr_6541.getViewPort(),_SafeStr_7491.roomBackgroundColor) as _SafeCls_914;
      }
      
      public function sendPhotoData(param1:_SafeCls_914) : void
      {
         _container.connection.send(param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_473 = "_-E2k"
 * @identifier _SafeCls_632 = "_-C19"
 * @identifier _SafeCls_699 = "_-P1T"
 * @identifier _SafeCls_790 = "_-325"
 * @identifier _SafeCls_914 = "_-l1j"
 * @identifier _SafeCls_1115 = "_-V1c"
 * @identifier _SafeCls_1183 = "_-Y1f"
 * @identifier _SafeCls_1209 = "_-91i"
 * @identifier _SafeCls_1290 = "_-G2v"
 * @identifier _SafeCls_1320 = "_-dw"
 * @identifier _SafePkg_474 = "_-A29"
 * @identifier _SafeStr_2509 = "_-F1n"
 * @identifier _SafeStr_2659 = "_-Am"
 * @identifier _SafeStr_2727 = "_-Uk"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_7491 = "_-1Y"
 * @identifier _SafeStr_8730 = "_-vC"
 * @identifier _SafeStr_8832 = "_-Ih"
 * @identifier _SafeStr_8977 = "_-i1L"
 * @identifier _SafeStr_8995 = "_-Is"
 * @identifier _SafeStr_9026 = "_-c8"
 */
