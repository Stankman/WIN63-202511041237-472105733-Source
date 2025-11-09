package com.sulake.habbo.ui.handler
{
   import _SafePkg_541._SafeCls_540;
   import _SafePkg_622._SafeCls_708;
   import _SafePkg_622._SafeCls_621;
   import _SafePkg_622._SafeCls_1210;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.IRoomWidgetHandlerContainer;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUpdateEvent;
   import com.sulake.habbo.ui.widget.furniture.friendfurni.FriendFurniConfirmWidget;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMessage;
   import flash.events.Event;
   
   public class _SafeCls_6271 implements IRoomWidgetHandler
   {
      
      private var _disposed:Boolean = false;
      
      private var _container:IRoomWidgetHandlerContainer = null;
      
      private var _SafeStr_6541:FriendFurniConfirmWidget;
      
      private var _SafeStr_2139:IConnection;
      
      private var _SafeStr_8486:IMessageEvent = null;
      
      private var _SafeStr_9239:IMessageEvent = null;
      
      private var _SafeStr_9381:IMessageEvent = null;
      
      public function _SafeCls_6271()
      {
         super();
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function set container(param1:IRoomWidgetHandlerContainer) : void
      {
         _container = param1;
      }
      
      public function set widget(param1:FriendFurniConfirmWidget) : void
      {
         _SafeStr_6541 = param1;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_SafeStr_2139 && _SafeStr_8486)
            {
               _SafeStr_2139.removeMessageEvent(_SafeStr_8486);
               _SafeStr_2139.removeMessageEvent(_SafeStr_9239);
               _SafeStr_2139.removeMessageEvent(_SafeStr_9381);
               _SafeStr_2139 = null;
            }
            _SafeStr_6541 = null;
            _container = null;
            _disposed = true;
         }
      }
      
      public function set connection(param1:IConnection) : void
      {
         _SafeStr_2139 = param1;
         if(!_SafeStr_8486)
         {
            _SafeStr_8486 = new _SafeCls_621(onStartConfirmation);
            _SafeStr_9239 = new _SafeCls_1210(onOtherLockConfirmed);
            _SafeStr_9381 = new _SafeCls_708(onCancelLock);
            _SafeStr_2139.addMessageEvent(_SafeStr_8486);
            _SafeStr_2139.addMessageEvent(_SafeStr_9239);
            _SafeStr_2139.addMessageEvent(_SafeStr_9381);
         }
      }
      
      public function sendLockConfirm(param1:int, param2:Boolean) : void
      {
         _SafeStr_2139.send(new _SafeCls_540(param1,param2));
      }
      
      private function onStartConfirmation(param1:_SafeCls_621) : void
      {
         _SafeStr_6541.open(param1.getParser().stuffId,param1.getParser().isOwner);
      }
      
      private function onOtherLockConfirmed(param1:_SafeCls_1210) : void
      {
         _SafeStr_6541.otherConfirmed(param1.getParser().stuffId);
      }
      
      private function onCancelLock(param1:_SafeCls_708) : void
      {
         _SafeStr_6541.close(param1.getParser().stuffId);
      }
      
      public function get type() : String
      {
         return "";
      }
      
      public function getProcessedEvents() : Array
      {
         return null;
      }
      
      public function processEvent(param1:Event) : void
      {
      }
      
      public function getWidgetMessages() : Array
      {
         return [];
      }
      
      public function processWidgetMessage(param1:RoomWidgetMessage) : RoomWidgetUpdateEvent
      {
         return null;
      }
      
      public function update() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_540 = "_-I12"
 * @identifier _SafeCls_621 = "_-P1E"
 * @identifier _SafeCls_708 = "_-IJ"
 * @identifier _SafeCls_1210 = "_-x1d"
 * @identifier _SafeCls_6271 = "_-91c"
 * @identifier _SafePkg_541 = "_-J1L"
 * @identifier _SafePkg_622 = "_-v1u"
 * @identifier _SafeStr_2139 = "_-2R"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_8486 = "_-21B"
 * @identifier _SafeStr_9239 = "_-82y"
 * @identifier _SafeStr_9381 = "_-d1y"
 */
