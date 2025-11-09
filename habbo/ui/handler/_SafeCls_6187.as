package com.sulake.habbo.ui.handler
{
   import _SafePkg_226._SafeCls_768;
   import _SafePkg_226._SafeCls_792;
   import _SafePkg_226._SafeCls_1004;
   import _SafePkg_1372._SafeCls_1755;
   import _SafePkg_1372._SafeCls_1693;
   import _SafePkg_211._SafeCls_306;
   import _SafePkg_211._SafeCls_387;
   import _SafePkg_211._SafeCls_810;
   import com.sulake.habbo.room.events.RoomEngineToWidgetEvent;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.IRoomWidgetHandlerContainer;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUpdateEvent;
   import com.sulake.habbo.ui.widget.furniture.rentablespace.RentableSpaceDisplayWidget;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMessage;
   import com.sulake.room.object.IRoomObject;
   import flash.events.Event;
   
   public class _SafeCls_6187 implements IRoomWidgetHandler
   {
      
      private var _container:IRoomWidgetHandlerContainer;
      
      private var _SafeStr_6541:RentableSpaceDisplayWidget;
      
      private var _SafeStr_8202:_SafeCls_1004;
      
      private var _SafeStr_8012:_SafeCls_768;
      
      private var _SafeStr_8011:_SafeCls_792;
      
      public function _SafeCls_6187()
      {
         super();
      }
      
      public function get type() : String
      {
         return "RWE_RENTABLESPACE";
      }
      
      public function set widget(param1:RentableSpaceDisplayWidget) : void
      {
         _SafeStr_6541 = param1;
      }
      
      public function set container(param1:IRoomWidgetHandlerContainer) : void
      {
         _container = param1;
         _SafeStr_8202 = new _SafeCls_1004(onRentableSpaceStatusMessage);
         _container.connection.addMessageEvent(_SafeStr_8202);
         _SafeStr_8012 = new _SafeCls_768(onRentableSpaceRentOkMessage);
         _container.connection.addMessageEvent(_SafeStr_8012);
         _SafeStr_8011 = new _SafeCls_792(onRentableSpaceRentFailedMessage);
         _container.connection.addMessageEvent(_SafeStr_8011);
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
         if(_container.roomEngine == null)
         {
            return;
         }
         var _loc3_:RoomEngineToWidgetEvent = param1 as RoomEngineToWidgetEvent;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:IRoomObject = _container.roomEngine.getRoomObject(_loc3_.roomId,_loc3_.objectId,_loc3_.category);
         switch(param1.type)
         {
            case "RETWE_OPEN_WIDGET":
               if(_loc2_ != null)
               {
                  _SafeStr_6541.show(_loc2_);
               }
               break;
            case "RETWE_CLOSE_WIDGET":
               _SafeStr_6541.hide(_loc2_);
         }
      }
      
      public function update() : void
      {
      }
      
      public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_SafeStr_8202 != null)
         {
            _container.connection.removeMessageEvent(_SafeStr_8202);
            _SafeStr_8202 = null;
         }
         if(_SafeStr_8012 != null)
         {
            _container.connection.removeMessageEvent(_SafeStr_8012);
            _SafeStr_8012 = null;
         }
         if(_SafeStr_8011 != null)
         {
            _container.connection.removeMessageEvent(_SafeStr_8011);
            _SafeStr_8011 = null;
         }
         _container = null;
      }
      
      public function get disposed() : Boolean
      {
         return _container == null;
      }
      
      public function onRentableSpaceRentOkMessage(param1:_SafeCls_768) : void
      {
         _SafeStr_6541.updateWidgetState();
      }
      
      public function onRentableSpaceRentFailedMessage(param1:_SafeCls_792) : void
      {
         var _loc2_:_SafeCls_1755 = param1.getParser();
         _SafeStr_6541.showErrorView(_loc2_.reason);
      }
      
      public function onRentableSpaceStatusMessage(param1:_SafeCls_1004) : void
      {
         var _loc2_:_SafeCls_1693 = param1.getParser();
         _SafeStr_6541.populateRentInfo(_loc2_.rented,_loc2_.canRent,_loc2_.canRentErrorCode,_loc2_.renterId,_loc2_.renterName,_loc2_.timeRemaining,_loc2_.price);
      }
      
      public function getRentableSpaceStatus(param1:int) : void
      {
         _container.connection.send(new _SafeCls_810(param1));
      }
      
      public function cancelRent(param1:int) : void
      {
         _container.connection.send(new _SafeCls_306(param1));
      }
      
      public function rentSpace(param1:int) : void
      {
         _container.connection.send(new _SafeCls_387(param1));
      }
      
      public function getUsersClubLevel() : int
      {
         return _container.sessionDataManager.clubLevel;
      }
      
      public function getUsersCreditAmount() : int
      {
         return _container.catalog.getPurse().credits;
      }
      
      public function get container() : IRoomWidgetHandlerContainer
      {
         return _container;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_306 = "_-01P"
 * @identifier _SafeCls_387 = "_-dR"
 * @identifier _SafeCls_768 = "_-6G"
 * @identifier _SafeCls_792 = "_-ga"
 * @identifier _SafeCls_810 = "_-wM"
 * @identifier _SafeCls_1004 = "_-n1v"
 * @identifier _SafeCls_1693 = "_-9j"
 * @identifier _SafeCls_1755 = "_-2U"
 * @identifier _SafeCls_6187 = "_-3t"
 * @identifier _SafePkg_211 = "_-Q1p"
 * @identifier _SafePkg_226 = "_-K21"
 * @identifier _SafePkg_1372 = "_-N12"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_8011 = "_-H2i"
 * @identifier _SafeStr_8012 = "_-82a"
 * @identifier _SafeStr_8202 = "_-N1X"
 */
