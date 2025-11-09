package com.sulake.habbo.ui.handler
{
   import com.sulake.habbo.room.events.RoomEngineObjectEvent;
   import com.sulake.habbo.room.object.data.StringArrayStuffData;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.IRoomWidgetHandlerContainer;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUpdateEvent;
   import com.sulake.habbo.ui.widget.furniture.friendfurni.FriendFurniEngravingWidget;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMessage;
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.object.IRoomObjectModel;
   import flash.events.Event;
   
   public class _SafeCls_6188 implements IRoomWidgetHandler
   {
      
      private var _SafeStr_2472:Boolean = false;
      
      private var _container:IRoomWidgetHandlerContainer = null;
      
      private var _SafeStr_6541:FriendFurniEngravingWidget = null;
      
      public function _SafeCls_6188()
      {
         super();
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      public function get type() : String
      {
         return "RWE_FRIEND_FURNI_ENGRAVING";
      }
      
      public function get container() : IRoomWidgetHandlerContainer
      {
         return _container;
      }
      
      public function set container(param1:IRoomWidgetHandlerContainer) : void
      {
         _container = param1;
      }
      
      public function set widget(param1:FriendFurniEngravingWidget) : void
      {
         _SafeStr_6541 = param1;
      }
      
      public function dispose() : void
      {
         _SafeStr_2472 = true;
         _container = null;
         _SafeStr_6541 = null;
      }
      
      public function getProcessedEvents() : Array
      {
         return ["RETWE_REQUEST_FRIEND_FURNITURE_ENGRAVING"];
      }
      
      public function processEvent(param1:Event) : void
      {
         var _loc4_:RoomEngineObjectEvent = null;
         var _loc2_:IRoomObject = null;
         var _loc5_:IRoomObjectModel = null;
         var _loc3_:StringArrayStuffData = null;
         if(disposed || param1 == null)
         {
            return;
         }
         var _loc6_:* = param1.type;
         if("RETWE_REQUEST_FRIEND_FURNITURE_ENGRAVING" === _loc6_)
         {
            _loc4_ = RoomEngineObjectEvent(param1);
            _loc2_ = _container.roomEngine.getRoomObject(_loc4_.roomId,_loc4_.objectId,_loc4_.category);
            if(_loc2_ != null)
            {
               _loc5_ = _loc2_.getModel();
               if(_loc5_ != null)
               {
                  _loc3_ = new StringArrayStuffData();
                  _loc3_.initializeFromRoomObjectModel(_loc5_);
                  _SafeStr_6541.open(_loc2_.getId(),_loc5_.getNumber("furniture_friendfurni_engraving_type"),_loc3_);
               }
            }
         }
      }
      
      public function update() : void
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
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6188 = "_-RW"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_6541 = "_-c1n"
 */
