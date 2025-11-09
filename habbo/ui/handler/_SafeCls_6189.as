package com.sulake.habbo.ui.handler
{
   import _SafePkg_226._SafeCls_619;
   import _SafePkg_226._SafeCls_1313;
   import _SafePkg_226._SafeCls_1121;
   import _SafePkg_1372._SafeCls_1602;
   import _SafePkg_1372._SafeCls_1678;
   import _SafePkg_1372._SafeCls_1912;
   import _SafePkg_211._SafeCls_598;
   import _SafePkg_211._SafeCls_769;
   import _SafePkg_211._SafeCls_210;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.habbo.room.events.RoomEngineToWidgetEvent;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.IRoomWidgetHandlerContainer;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUpdateEvent;
   import com.sulake.habbo.ui.widget.furniture.video.YoutubeDisplayWidget;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMessage;
   import com.sulake.room.object.IRoomObject;
   import flash.events.Event;
   
   public class _SafeCls_6189 implements IRoomWidgetHandler
   {
      
      private static const CONTROL_COMMAND_PREVIOUS_VIDEO:int = 0;
      
      private static const CONTROL_COMMAND_NEXT_VIDEO:int = 1;
      
      private static const CONTROL_COMMAND_PAUSE_VIDEO:int = 2;
      
      private static const CONTROL_COMMAND_CONTINUE_VIDEO:int = 3;
      
      private var _container:IRoomWidgetHandlerContainer;
      
      private var _SafeStr_6541:YoutubeDisplayWidget;
      
      private var _SafeStr_2128:Vector.<IMessageEvent>;
      
      public function _SafeCls_6189()
      {
         super();
      }
      
      public function get type() : String
      {
         return "RWE_YOUTUBE";
      }
      
      public function set container(param1:IRoomWidgetHandlerContainer) : void
      {
         _container = param1;
         addMessageEvent(new _SafeCls_619(onVideo));
         addMessageEvent(new _SafeCls_1121(onPlaylists));
         addMessageEvent(new _SafeCls_1313(onControlVideo));
      }
      
      private function addMessageEvent(param1:IMessageEvent) : void
      {
         if(_SafeStr_2128 == null)
         {
            _SafeStr_2128 = new Vector.<IMessageEvent>(0);
         }
         _SafeStr_2128.push(param1);
         _container.connection.addMessageEvent(param1);
      }
      
      private function removeEvents() : void
      {
         for each(var _loc1_ in _SafeStr_2128)
         {
            _container.connection.removeMessageEvent(_loc1_);
            _loc1_.dispose();
         }
      }
      
      private function onVideo(param1:_SafeCls_619) : void
      {
         var _loc2_:_SafeCls_1602 = param1.getParser();
         _SafeStr_6541.showVideo(_loc2_.furniId,_loc2_.videoId,_loc2_.startAtSeconds,_loc2_.endAtSeconds,_loc2_.state);
      }
      
      private function onControlVideo(param1:_SafeCls_1313) : void
      {
         var _loc2_:_SafeCls_1912 = param1.getParser();
         _SafeStr_6541.controlVideo(_loc2_.furniId,_loc2_.commandId);
      }
      
      private function onPlaylists(param1:_SafeCls_1121) : void
      {
         var _loc2_:_SafeCls_1678 = param1.getParser();
         _SafeStr_6541.populatePlaylists(_loc2_.furniId,_loc2_.playlists,_loc2_.selectedPlaylistId);
      }
      
      public function set widget(param1:YoutubeDisplayWidget) : void
      {
         _SafeStr_6541 = param1;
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
         var _loc4_:RoomEngineToWidgetEvent = param1 as RoomEngineToWidgetEvent;
         if(_loc4_ == null)
         {
            return;
         }
         var _loc2_:IRoomObject = _container.roomEngine.getRoomObject(_loc4_.roomId,_loc4_.objectId,_loc4_.category);
         switch(param1.type)
         {
            case "RETWE_OPEN_WIDGET":
               if(_loc2_ != null)
               {
                  var _loc3_:Boolean = _container.isOwnerOfFurniture(_loc2_) || _container.sessionDataManager.hasSecurity(4);
                  _SafeStr_6541.show(_loc2_,false);
                  _container.connection.send(new _SafeCls_769(_loc2_.getId()));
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
         removeEvents();
         _container = null;
      }
      
      public function get disposed() : Boolean
      {
         return _container == null;
      }
      
      public function selectPlaylist(param1:int, param2:String) : void
      {
         _container.connection.send(new _SafeCls_210(param1,param2));
      }
      
      public function switchToPreviousVideo(param1:int) : void
      {
         _container.connection.send(new _SafeCls_598(param1,0));
      }
      
      public function switchToNextVideo(param1:int) : void
      {
         _container.connection.send(new _SafeCls_598(param1,1));
      }
      
      public function pauseVideo(param1:int) : void
      {
         _container.connection.send(new _SafeCls_598(param1,2));
      }
      
      public function continueVideo(param1:int) : void
      {
         _container.connection.send(new _SafeCls_598(param1,3));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_210 = "_-pe"
 * @identifier _SafeCls_598 = "_-Ai"
 * @identifier _SafeCls_619 = "_-Ej"
 * @identifier _SafeCls_769 = "_-L10"
 * @identifier _SafeCls_1121 = "_-Yd"
 * @identifier _SafeCls_1313 = "_-WE"
 * @identifier _SafeCls_1602 = "_-01L"
 * @identifier _SafeCls_1678 = "_-Id"
 * @identifier _SafeCls_1912 = "_-eO"
 * @identifier _SafeCls_6189 = "_-v1r"
 * @identifier _SafePkg_211 = "_-Q1p"
 * @identifier _SafePkg_226 = "_-K21"
 * @identifier _SafePkg_1372 = "_-N12"
 * @identifier _SafeStr_2128 = "_-125"
 * @identifier _SafeStr_6541 = "_-c1n"
 */
