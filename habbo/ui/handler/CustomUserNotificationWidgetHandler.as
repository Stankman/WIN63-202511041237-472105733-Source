package com.sulake.habbo.ui.handler
{
   import _SafePkg_226._SafeCls_392;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.IRoomWidgetHandlerContainer;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUpdateEvent;
   import com.sulake.habbo.ui.widget.furniture.requirementsmissing.CustomUserNotificationWidget;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMessage;
   import flash.events.Event;
   
   public class CustomUserNotificationWidgetHandler implements IRoomWidgetHandler
   {
      
      private var _container:IRoomWidgetHandlerContainer = null;
      
      private var _SafeStr_2472:Boolean = false;
      
      private var _SafeStr_6541:CustomUserNotificationWidget;
      
      private var _SafeStr_7967:IMessageEvent;
      
      public function CustomUserNotificationWidgetHandler()
      {
         super();
      }
      
      public function get type() : String
      {
         return "RWE_CUSTOM_USER_NOTIFICATION";
      }
      
      public function set widget(param1:CustomUserNotificationWidget) : void
      {
         _SafeStr_6541 = param1;
      }
      
      public function set container(param1:IRoomWidgetHandlerContainer) : void
      {
         _container = param1;
         if(!_SafeStr_7967)
         {
            _SafeStr_7967 = new _SafeCls_392(onFurnitureUsageRequirementMissingMessage);
            _container.connection.addMessageEvent(_SafeStr_7967);
         }
      }
      
      public function get container() : IRoomWidgetHandlerContainer
      {
         return _container;
      }
      
      public function getWidgetMessages() : Array
      {
         return [];
      }
      
      public function processWidgetMessage(param1:RoomWidgetMessage) : RoomWidgetUpdateEvent
      {
         return null;
      }
      
      public function getProcessedEvents() : Array
      {
         return null;
      }
      
      public function processEvent(param1:Event) : void
      {
      }
      
      public function update() : void
      {
      }
      
      public function dispose() : void
      {
         if(!disposed)
         {
            if(_container.connection && _SafeStr_7967)
            {
               _container.connection.removeMessageEvent(_SafeStr_7967);
            }
            _SafeStr_7967 = null;
            _SafeStr_6541 = null;
            _container = null;
            _SafeStr_2472 = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      public function onFurnitureUsageRequirementMissingMessage(param1:_SafeCls_392) : void
      {
         var _loc2_:int = param1.getParser().code;
         if(_SafeStr_6541)
         {
            switch(_loc2_ - 1)
            {
               case 0:
                  _SafeStr_6541.open("costumehopper");
                  break;
               case 1:
                  _SafeStr_6541.open("viphopper");
                  break;
               case 2:
                  _SafeStr_6541.open("vipgate");
                  break;
               case 3:
                  _SafeStr_6541.open("respectfailedstage");
                  break;
               case 4:
                  _SafeStr_6541.open("respectfailedaudience");
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_392 = "_-XA"
 * @identifier _SafePkg_226 = "_-K21"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_7967 = "_-k"
 */
