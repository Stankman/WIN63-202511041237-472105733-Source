package com.sulake.habbo.ui.handler
{
   import _SafePkg_226._SafeCls_891;
   import _SafePkg_1372._SafeCls_1620;
   import com.sulake.habbo.room.events.RoomEngineToWidgetEvent;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.IRoomWidgetHandlerContainer;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUpdateEvent;
   import com.sulake.habbo.ui.widget.furniture.CustomStackHeightWidget;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMessage;
   import com.sulake.room.object.IRoomObject;
   import flash.events.Event;
   
   public class _SafeCls_6219 implements IRoomWidgetHandler
   {
      
      private var _container:IRoomWidgetHandlerContainer;
      
      private var _SafeStr_6541:CustomStackHeightWidget;
      
      private var _SafeStr_9300:int = -1;
      
      public function _SafeCls_6219()
      {
         super();
      }
      
      public function set widget(param1:CustomStackHeightWidget) : void
      {
         _SafeStr_6541 = param1;
      }
      
      public function get type() : String
      {
         return "RWE_CUSTOM_STACK_HEIGHT";
      }
      
      public function set container(param1:IRoomWidgetHandlerContainer) : void
      {
         _container = param1;
         _container.connection.addMessageEvent(new _SafeCls_891(onStackHeightUpdate));
      }
      
      private function onStackHeightUpdate(param1:_SafeCls_891) : void
      {
         var _loc2_:_SafeCls_1620 = param1.getParser();
         if(_SafeStr_6541 && validateRights())
         {
            _SafeStr_6541.updateHeight(_loc2_.furniId,_loc2_.height);
         }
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
         var _loc6_:RoomEngineToWidgetEvent = null;
         switch(param1.type)
         {
            case "RETWE_OPEN_WIDGET":
               _loc6_ = param1 as RoomEngineToWidgetEvent;
               if(param1 != null && _container.roomEngine != null)
               {
                  _SafeStr_9300 = _loc6_.objectId;
                  var _loc3_:IRoomObject = _container.roomEngine.getRoomObject(_loc6_.roomId,_loc6_.objectId,_loc6_.category);
               }
               break;
            case "RETWE_CLOSE_WIDGET":
               _loc6_ = param1 as RoomEngineToWidgetEvent;
               if(param1 != null && _container.roomEngine != null && _SafeStr_6541 != null)
               {
                  if(_SafeStr_9300 == _loc6_.objectId)
                  {
                     _SafeStr_6541.hide();
                  }
               }
         }
      }
      
      public function update() : void
      {
      }
      
      public function dispose() : void
      {
         _container = null;
         _SafeStr_6541 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _container == null;
      }
      
      private function validateRights(param1:IRoomObject = null) : Boolean
      {
         var _loc2_:Boolean = _container.roomSession.isRoomOwner;
         var _loc3_:* = _container.roomSession.roomControllerLevel >= 1;
         var _loc4_:Boolean = _container.sessionDataManager.isAnyRoomController;
         var _loc5_:Boolean = param1 && _container.isOwnerOfFurniture(param1);
         return _loc2_ || _loc4_ || _loc3_ || _loc5_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_891 = "_-22h"
 * @identifier _SafeCls_1620 = "_-R15"
 * @identifier _SafeCls_6219 = "_-q"
 * @identifier _SafePkg_226 = "_-K21"
 * @identifier _SafePkg_1372 = "_-N12"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_9300 = "_-V1a"
 */
