package com.sulake.habbo.tracking
{
   import _SafePkg_1436._SafeCls_1629;
   import _SafePkg_164._SafeCls_644;
   import _SafePkg_1398._SafeCls_1552;
   import _SafePkg_199._SafeCls_674;
   import _SafePkg_1085._SafeCls_1084;
   import _SafePkg_296._SafeCls_1158;
   import _SafePkg_232._SafeCls_292;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_53;
   import com.sulake.core.runtime.events.ErrorEvent;
   import com.sulake.core.runtime.exceptions.Exception;
   import com.sulake.core.utils.ErrorReportStorage;
   import com.sulake.habbo.advertisement.events.AdEvent;
   import com.sulake.habbo.catalog.navigation.events.CatalogPageOpenedEvent;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.events.RoomEngineEvent;
   import com.sulake.habbo.room.events.RoomObjectRoomAdEvent;
   import com.sulake.habbo.toolbar.events.HabboToolbarEvent;
   import com.sulake.iid.*;
   import flash.events.Event;
   import flash.events.IEventDispatcher;
   import flash.events.TimerEvent;
   import flash.external.ExternalInterface;
   import flash.system.System;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   public class HabboTracking extends _SafeCls_54 implements _SafeCls_4304, _SafeCls_75
   {
      
      private static const ERROR_DATA_FLAG_COUNT:uint = 11;
      
      private static var _SafeStr_2152:HabboTracking;
      
      private var _communication:_SafeCls_59;
      
      private var _SafeStr_9055:Array;
      
      private var _SafeStr_3637:Boolean = false;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_7704:PerformanceTracker = null;
      
      private var _SafeStr_7925:FramerateTracker = null;
      
      private var _SafeStr_7179:LatencyTracker = null;
      
      private var _SafeStr_8920:LagWarningLogger = null;
      
      private var _SafeStr_7836:ToolbarClickTracker = null;
      
      private var _roomEngine:IRoomEngine = null;
      
      private var _SafeStr_9515:Boolean = false;
      
      private var _currentTime:int = -1;
      
      private var _SafeStr_9307:int = 0;
      
      private var _SafeStr_9403:int = 0;
      
      private var _SafeStr_6951:Timer;
      
      private var _SafeStr_9577:int = 0;
      
      private var _SafeStr_8916:int = -1;
      
      private var onceTrackedEvents:Vector.<String> = new Vector.<String>(0);
      
      public function HabboTracking(param1:_SafeCls_65, param2:uint = 0, param3:_SafeCls_55 = null)
      {
         if(_SafeStr_2152 == null)
         {
            _SafeStr_2152 = this;
         }
         _SafeStr_9055 = new Array(11);
         var _loc5_:uint = 0;
         while(true)
         {
            _SafeStr_9055[0] = 0;
            _loc5_ = 0 + 1;
         }
      }
      
      public static function getInstance() : HabboTracking
      {
         return _SafeStr_2152;
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_59):void
         {
            _communication = param1;
         }),new ComponentDependency(new IIDHabboConfigurationManager(),function(param1:_SafeCls_53):void
         {
            if(param1 != null)
            {
               setErrorContextFlag(1,0);
            }
         },false,[{
            "type":"complete",
            "callback":onConfigurationComplete
         }]),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_52):void
         {
            if(param1 != null)
            {
               setErrorContextFlag(1,1);
            }
         },false),new ComponentDependency(new IIDHabboWindowManager(),null,false,[{
            "type":"HABBO_WINDOW_TRACKING_EVENT_INPUT",
            "callback":onWindowTrackingEvent
         },{
            "type":"HABBO_WINDOW_TRACKING_EVENT_RENDER",
            "callback":onWindowTrackingEvent
         },{
            "type":"HABBO_WINDOW_TRACKING_EVENT_SLEEP",
            "callback":onWindowTrackingEvent
         }]),new ComponentDependency(new IIDHabboNavigator(),null,false,[{
            "type":"HABBO_NAVIGATOR_TRACKING_EVENT_CLOSED",
            "callback":onNavigatorTrackingEvent
         },{
            "type":"HABBO_NAVIGATOR_TRACKING_EVENT_EVENTS",
            "callback":onNavigatorTrackingEvent
         },{
            "type":"HABBO_NAVIGATOR_TRACKING_EVENT_ROOMS",
            "callback":onNavigatorTrackingEvent
         },{
            "type":"HABBO_NAVIGATOR_TRACKING_EVENT_ME",
            "callback":onNavigatorTrackingEvent
         },{
            "type":"HABBO_NAVIGATOR_TRACKING_EVENT_SEARCH",
            "callback":onNavigatorTrackingEvent
         },{
            "type":"HABBO_NAVIGATOR_TRACKING_EVENT_OFFICIAL",
            "callback":onNavigatorTrackingEvent
         },{
            "type":"HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_MY_FAVOURITES",
            "callback":onNavigatorTrackingEvent
         },{
            "type":"HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_MY_FRIENDS_ROOMS",
            "callback":onNavigatorTrackingEvent
         },{
            "type":"HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_MY_HISTORY",
            "callback":onNavigatorTrackingEvent
         },{
            "type":"HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_MY_ROOMS",
            "callback":onNavigatorTrackingEvent
         },{
            "type":"HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_OFFICIALROOMS",
            "callback":onNavigatorTrackingEvent
         },{
            "type":"HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_POPULAR_ROOMS",
            "callback":onNavigatorTrackingEvent
         },{
            "type":"HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_ROOMS_WHERE_MY_FRIENDS_ARE",
            "callback":onNavigatorTrackingEvent
         },{
            "type":"HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_ROOMS_WITH_HIGHEST_SCORE",
            "callback":onNavigatorTrackingEvent
         },{
            "type":"HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_TAG_SEARCH",
            "callback":onNavigatorTrackingEvent
         },{
            "type":"HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_TEXT_SEARCH",
            "callback":onNavigatorTrackingEvent
         },{
            "type":"HABBO_ROOM_SETTINGS_TRACKING_EVENT_CLOSED",
            "callback":onRoomSettingsTrackingEvent
         },{
            "type":"HABBO_ROOM_SETTINGS_TRACKING_EVENT_DEFAULT",
            "callback":onRoomSettingsTrackingEvent
         },{
            "type":"HABBO_ROOM_SETTINGS_TRACKING_EVENT_ADVANCED",
            "callback":onRoomSettingsTrackingEvent
         },{
            "type":"HABBO_ROOM_SETTINGS_TRACKING_EVENT_THUMBS",
            "callback":onRoomSettingsTrackingEvent
         },{
            "type":"HTIE_ICON_ZOOM",
            "callback":onZoomToggle
         }]),new ComponentDependency(new IIDHabboCatalog(),null,false,[{
            "type":"CATALOG_PAGE_OPENED",
            "callback":onCatalogPageOpened
         },{
            "type":"HABBO_CATALOG_TRACKING_EVENT_OPEN",
            "callback":onCatalogTrackingEvent
         },{
            "type":"HABBO_CATALOG_TRACKING_EVENT_CLOSE",
            "callback":onCatalogTrackingEvent
         },{
            "type":"CATALOG_FURNI_PURCHASE",
            "callback":onCatalogTrackingEvent
         }]),new ComponentDependency(new IIDHabboInventory(),null,false,[{
            "type":"HABBO_INVENTORY_TRACKING_EVENT_CLOSED",
            "callback":onInventoryTrackingEvent
         },{
            "type":"HABBO_INVENTORY_TRACKING_EVENT_FURNI",
            "callback":onInventoryTrackingEvent
         },{
            "type":"HABBO_INVENTORY_TRACKING_EVENT_POSTERS",
            "callback":onInventoryTrackingEvent
         },{
            "type":"HABBO_INVENTORY_TRACKING_EVENT_BADGES",
            "callback":onInventoryTrackingEvent
         },{
            "type":"HABBO_INVENTORY_TRACKING_EVENT_ACHIEVEMENTS",
            "callback":onInventoryTrackingEvent
         },{
            "type":"HABBO_INVENTORY_TRACKING_EVENT_TRADING",
            "callback":onInventoryTrackingEvent
         }]),new ComponentDependency(new IIDHabboFriendList(),null,false,[{
            "type":"HABBO_FRIENDLIST_TRACKING_EVENT_CLOSED",
            "callback":onFriendlistTrackingEvent
         },{
            "type":"HABBO_FRIENDLIST_TRACKING_EVENT_FRIENDS",
            "callback":onFriendlistTrackingEvent
         },{
            "type":"HABBO_FRIENDLIST_TRACKING_EVENT_SEARCH",
            "callback":onFriendlistTrackingEvent
         },{
            "type":"HABBO_FRIENDLIST_TRACKING_EVENT_REQUEST",
            "callback":onFriendlistTrackingEvent
         },{
            "type":"HABBO_FRIENDLIST_TRACKING_EVENT_MINIMZED",
            "callback":onFriendlistTrackingEvent
         }]),new ComponentDependency(new IIDHabboHelp(),null,false,[{
            "type":"HABBO_HELP_TRACKING_EVENT_CLOSED",
            "callback":onHelpTrackingEvent
         },{
            "type":"HABBO_HELP_TRACKING_EVENT_DEFAULT",
            "callback":onHelpTrackingEvent
         }]),new ComponentDependency(new IIDRoomEngine(),function(param1:IRoomEngine):void
         {
            _roomEngine = param1;
         },false,[{
            "type":"RORAE_ROOM_AD_FURNI_CLICK",
            "callback":onRoomAdClick
         },{
            "type":"REE_INITIALIZED",
            "callback":onRoomAction
         },{
            "type":"REE_DISPOSED",
            "callback":onRoomAction
         }]),new ComponentDependency(new IIDHabboAdManager(),null,false,[{
            "type":"AE_ROOM_AD_SHOW",
            "callback":onRoomAdLoad
         }]),new ComponentDependency(new IIDHabboToolbar(),null,false,[{
            "type":"HTE_TOOLBAR_CLICK",
            "callback":onToolbarClick
         }])]);
      }
      
      override protected function initComponent() : void
      {
         _SafeStr_7179 = new LatencyTracker(this);
         _SafeStr_7704 = new PerformanceTracker(this);
         _SafeStr_7925 = new FramerateTracker(this);
         _SafeStr_8920 = new LagWarningLogger(this);
         _SafeStr_7836 = new ToolbarClickTracker(this);
         _messageEvents = new Vector.<IMessageEvent>(0);
         addMessageEvent(new _SafeCls_644(onAuthOK));
         addMessageEvent(new _SafeCls_674(onRoomEnter));
         addMessageEvent(new _SafeCls_292(onAchievementNotification));
         addMessageEvent(new _SafeCls_1084(onPingResponse));
         var _loc1_:IEventDispatcher = _SafeCls_54(context).events;
         _loc1_.addEventListener("HABBO_CONNECTION_EVENT_INIT",onConnectionEvent);
         _loc1_.addEventListener("HABBO_CONNECTION_EVENT_ESTABLISHED",onConnectionEvent);
         _loc1_.addEventListener("HABBO_CONNECTION_EVENT_HANDSHAKING",onConnectionEvent);
         _loc1_.addEventListener("HABBO_CONNECTION_EVENT_HANDSHAKED",onConnectionEvent);
         _loc1_.addEventListener("HABBO_CONNECTION_EVENT_HANDSHAKE_FAIL",onConnectionEvent);
         _loc1_.addEventListener("HABBO_CONNECTION_EVENT_AUTHENTICATED",onConnectionEvent);
         _loc1_.addEventListener("HHVE_START_LOAD",onHotelViewEvent);
         _loc1_.addEventListener("HHVE_ERROR",onHotelViewEvent);
         _loc1_.addEventListener("HHVE_LOADED",onHotelViewEvent);
      }
      
      private function addMessageEvent(param1:IMessageEvent) : void
      {
         _messageEvents.push(_communication.addHabboConnectionMessageEvent(param1));
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_SafeStr_2152 == this)
         {
            _SafeStr_2152 = null;
         }
         removeUpdateReceiver(this);
         if(_messageEvents != null && _communication != null)
         {
            for each(var _loc1_ in _messageEvents)
            {
               _communication.removeHabboConnectionMessageEvent(_loc1_);
            }
         }
         _SafeStr_7704 = null;
         _SafeStr_7925 = null;
         _SafeStr_7836 = null;
         if(_SafeStr_7179 != null)
         {
            _SafeStr_7179.dispose();
            _SafeStr_7179 = null;
         }
         if(_SafeStr_6951)
         {
            _SafeStr_6951.stop();
            _SafeStr_6951.removeEventListener("timer",onRoomActionTimerEvent);
            _SafeStr_6951 = null;
         }
         super.dispose();
      }
      
      private function setErrorContextFlag(param1:uint, param2:uint) : void
      {
         _SafeStr_9055[param2] = param1;
      }
      
      private function onHotelViewEvent(param1:Event) : void
      {
         switch(param1.type)
         {
            case "HHVE_START_LOAD":
               trackLoginStep("client.init.hotelview.start");
               break;
            case "HHVE_LOADED":
               trackLoginStep("client.init.hotelview.ok");
               break;
            case "HHVE_ERROR":
               trackLoginStep("client.init.hotelview.fail");
         }
      }
      
      private function onConnectionEvent(param1:Event) : void
      {
         switch(param1.type)
         {
            case "HABBO_CONNECTION_EVENT_INIT":
               trackLoginStep("client.init.socket.init");
               break;
            case "HABBO_CONNECTION_EVENT_ESTABLISHED":
               trackLoginStep("client.init.socket.ok",String(_communication.port));
               break;
            case "HABBO_CONNECTION_EVENT_HANDSHAKING":
               trackLoginStep("client.init.handshake.start");
               break;
            case "HABBO_CONNECTION_EVENT_HANDSHAKE_FAIL":
               trackLoginStep("client.init.handshake.fail");
               break;
            case "HABBO_CONNECTION_EVENT_HANDSHAKED":
               setErrorContextFlag(2,0);
               trackLoginStep("client.init.handshake.ok");
               break;
            case "HABBO_CONNECTION_EVENT_AUTHENTICATED":
               setErrorContextFlag(3,0);
               loadConversionTrackingFrame();
               trackLoginStep("client.init.auth.ok");
         }
         _SafeCls_54(context).events.removeEventListener(param1.type,onConnectionEvent);
      }
      
      private function onWindowTrackingEvent(param1:Event) : void
      {
         switch(param1.type)
         {
            case "HABBO_WINDOW_TRACKING_EVENT_SLEEP":
               setErrorContextFlag(0,3);
               break;
            case "HABBO_WINDOW_TRACKING_EVENT_RENDER":
               setErrorContextFlag(1,3);
               break;
            case "HABBO_WINDOW_TRACKING_EVENT_INPUT":
               setErrorContextFlag(2,3);
         }
      }
      
      private function onError(param1:ErrorEvent) : void
      {
         storeErrorDetails(param1);
         if(param1.critical)
         {
            _SafeStr_3637 = true;
         }
         logError(context.root.getLastErrorMessage());
      }
      
      private function storeErrorDetails(param1:ErrorEvent) : void
      {
         ErrorReportStorage.setParameter("is_fatal",param1.critical.toString());
         ErrorReportStorage.setParameter("crash_time",new Date().getTime().toString());
         var _loc4_:String = "";
         for each(var _loc2_ in _SafeStr_9055)
         {
            _loc4_ += String(_loc2_);
         }
         ErrorReportStorage.setParameter("error_ctx",_loc4_);
         if(_SafeStr_7704 != null)
         {
            ErrorReportStorage.setParameter("flash_version",_SafeStr_7704.flashVersion);
            ErrorReportStorage.setParameter("avg_update",String(_SafeStr_7704.averageUpdateInterval));
         }
         ErrorReportStorage.setParameter("error_desc",param1.message);
         ErrorReportStorage.setParameter("error_cat",String(param1.category));
         if(param1.error != null)
         {
            var _loc3_:String = Exception.getChainedStackTrace(param1.error);
         }
         _communication.setMessageQueueErrorDebugData();
         ErrorReportStorage.addDebugData("Flash memory usage","Memory usage: " + Math.round(System.totalMemory / 1048576) + " MB");
      }
      
      private function onNavigatorTrackingEvent(param1:Event) : void
      {
         switch(param1.type)
         {
            case "HABBO_NAVIGATOR_TRACKING_EVENT_CLOSED":
               setErrorContextFlag(0,4);
               break;
            case "HABBO_NAVIGATOR_TRACKING_EVENT_EVENTS":
               setErrorContextFlag(1,4);
               break;
            case "HABBO_NAVIGATOR_TRACKING_EVENT_ROOMS":
               setErrorContextFlag(2,4);
               break;
            case "HABBO_NAVIGATOR_TRACKING_EVENT_ME":
               setErrorContextFlag(3,4);
               break;
            case "HABBO_NAVIGATOR_TRACKING_EVENT_OFFICIAL":
               setErrorContextFlag(4,4);
               break;
            case "HABBO_NAVIGATOR_TRACKING_EVENT_SEARCH":
               setErrorContextFlag(5,4);
               break;
            case "HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_MY_FAVOURITES":
               legacyTrackGoogle("navigator","my_favorites");
               break;
            case "HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_MY_FRIENDS_ROOMS":
               legacyTrackGoogle("navigator","my_friends_rooms");
               break;
            case "HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_MY_HISTORY":
               legacyTrackGoogle("navigator","my_history");
               break;
            case "HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_MY_ROOMS":
               legacyTrackGoogle("navigator","my_rooms");
               break;
            case "HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_OFFICIALROOMS":
               legacyTrackGoogle("navigator","official_rooms");
               break;
            case "HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_POPULAR_ROOMS":
               legacyTrackGoogle("navigator","popular_rooms");
               break;
            case "HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_ROOMS_WHERE_MY_FRIENDS_ARE":
               legacyTrackGoogle("navigator","rooms_where_my_friends_are");
               break;
            case "HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_ROOMS_WITH_HIGHEST_SCORE":
               legacyTrackGoogle("navigator","highest_score");
               break;
            case "HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_TAG_SEARCH":
               legacyTrackGoogle("navigator","tag_search");
               break;
            case "HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_TEXT_SEARCH":
               legacyTrackGoogle("navigator","text_search");
         }
      }
      
      private function onRoomSettingsTrackingEvent(param1:Event) : void
      {
         switch(param1.type)
         {
            case "HABBO_ROOM_SETTINGS_TRACKING_EVENT_CLOSED":
               setErrorContextFlag(0,7);
               break;
            case "HABBO_ROOM_SETTINGS_TRACKING_EVENT_DEFAULT":
               setErrorContextFlag(1,7);
               break;
            case "HABBO_ROOM_SETTINGS_TRACKING_EVENT_ADVANCED":
               setErrorContextFlag(2,7);
         }
      }
      
      private function onInventoryTrackingEvent(param1:Event) : void
      {
         switch(param1.type)
         {
            case "HABBO_INVENTORY_TRACKING_EVENT_CLOSED":
               setErrorContextFlag(0,5);
               break;
            case "HABBO_INVENTORY_TRACKING_EVENT_FURNI":
               setErrorContextFlag(1,5);
               break;
            case "HABBO_INVENTORY_TRACKING_EVENT_POSTERS":
               setErrorContextFlag(2,5);
               break;
            case "HABBO_INVENTORY_TRACKING_EVENT_BADGES":
               setErrorContextFlag(3,5);
               break;
            case "HABBO_INVENTORY_TRACKING_EVENT_ACHIEVEMENTS":
               setErrorContextFlag(4,5);
               break;
            case "HABBO_INVENTORY_TRACKING_EVENT_TRADING":
               setErrorContextFlag(5,5);
         }
      }
      
      private function onAchievementNotification(param1:_SafeCls_292) : void
      {
         var _loc2_:_SafeCls_1552 = param1.getParser();
         legacyTrackGoogle("achievement","achievement",[_loc2_.data.badgeCode]);
      }
      
      private function onCatalogPageOpened(param1:CatalogPageOpenedEvent) : void
      {
         legacyTrackGoogle("catalogue","page",[param1.pageLocalization]);
      }
      
      private function onCatalogTrackingEvent(param1:Event) : void
      {
         switch(param1.type)
         {
            case "HABBO_CATALOG_TRACKING_EVENT_OPEN":
               setErrorContextFlag(1,9);
               break;
            case "HABBO_CATALOG_TRACKING_EVENT_CLOSE":
               setErrorContextFlag(0,9);
         }
      }
      
      private function onFriendlistTrackingEvent(param1:Event) : void
      {
         switch(param1.type)
         {
            case "HABBO_FRIENDLIST_TRACKING_EVENT_CLOSED":
               setErrorContextFlag(0,6);
               break;
            case "HABBO_FRIENDLIST_TRACKING_EVENT_FRIENDS":
               setErrorContextFlag(1,6);
               break;
            case "HABBO_FRIENDLIST_TRACKING_EVENT_SEARCH":
               setErrorContextFlag(2,6);
               break;
            case "HABBO_FRIENDLIST_TRACKING_EVENT_REQUEST":
               setErrorContextFlag(3,6);
               break;
            case "HABBO_FRIENDLIST_TRACKING_EVENT_MINIMZED":
               setErrorContextFlag(4,6);
         }
      }
      
      private function onHelpTrackingEvent(param1:Event) : void
      {
         switch(param1.type)
         {
            case "HABBO_HELP_TRACKING_EVENT_CLOSED":
               setErrorContextFlag(0,10);
               break;
            case "HABBO_HELP_TRACKING_EVENT_DEFAULT":
               setErrorContextFlag(1,10);
         }
      }
      
      private function onAuthOK(param1:IMessageEvent) : void
      {
         legacyTrackGoogle("authentication","authok");
      }
      
      private function onPingResponse(param1:_SafeCls_1084) : void
      {
         if(_SafeStr_7179 != null)
         {
            _SafeStr_7179.onPingResponse(param1);
         }
      }
      
      private function onRoomEnter(param1:IMessageEvent) : void
      {
         if(!_SafeStr_9515)
         {
            trackLoginStep("client.init.room.enter");
            _SafeStr_9515 = true;
         }
         var _loc2_:_SafeCls_1629 = _SafeCls_674(param1).getParser();
         ErrorReportStorage.setParameter("last_room",String(_loc2_.guestRoomId));
         ErrorReportStorage.setParameter("in_room","true");
         legacyTrackGoogle("navigator","private",[_loc2_.guestRoomId]);
      }
      
      private function onConfigurationComplete(param1:Event) : void
      {
         if(_SafeStr_7179 != null)
         {
            _SafeStr_7179.init();
         }
      }
      
      private function onRoomAdLoad(param1:AdEvent) : void
      {
         legacyTrackGoogle("room_ad","show",[getAliasFromAdTechUrl(param1.clickUrl)]);
      }
      
      private function onRoomAdClick(param1:RoomObjectRoomAdEvent) : void
      {
         legacyTrackGoogle("room_ad","click",[getAliasFromAdTechUrl(param1.clickUrl)]);
      }
      
      private function getAliasFromAdTechUrl(param1:String) : String
      {
         var _loc2_:Array = param1.match(/;alias=([^;]+)/);
         if(_loc2_ != null && _loc2_.length > 1)
         {
            return _loc2_[1];
         }
         return "unknown";
      }
      
      private function onRoomAction(param1:RoomEngineEvent) : void
      {
         if(param1.type == "REE_INITIALIZED")
         {
            if(!_SafeStr_6951)
            {
               _SafeStr_8916 = param1.roomId;
               _SafeStr_6951 = new Timer(60000,1);
               _SafeStr_6951.addEventListener("timer",onRoomActionTimerEvent);
               _SafeStr_6951.start();
            }
         }
         else if(param1.type == "REE_DISPOSED")
         {
            if(_SafeStr_6951)
            {
               _SafeStr_6951.removeEventListener("timer",onRoomActionTimerEvent);
               _SafeStr_6951.stop();
               _SafeStr_6951 = null;
               _SafeStr_8916 = -1;
            }
         }
      }
      
      private function onRoomActionTimerEvent(param1:TimerEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(!disposed && !_SafeStr_3637 && _communication != null && _SafeStr_7925)
         {
            _loc2_ = null;
            if(_roomEngine != null)
            {
               _loc3_ = _roomEngine.getRoomObjectCount(_roomEngine.activeRoomId,100);
               _loc4_ = _roomEngine.getRoomObjectCount(_roomEngine.activeRoomId,10) + _roomEngine.getRoomObjectCount(_roomEngine.activeRoomId,20);
               _loc2_ = "Avatars: " + _loc3_ + ", Objects: " + _loc4_;
            }
            trackEventLog("ClientPerformance",String(_SafeStr_7925.frameRate),"fps",_loc2_,_SafeStr_8916);
            _SafeStr_9577 = _SafeStr_9577 + 1;
         }
      }
      
      private function onToolbarClick(param1:HabboToolbarEvent) : void
      {
         if(_SafeStr_7836)
         {
            _SafeStr_7836.track(param1.iconName);
         }
      }
      
      private function onZoomToggle(param1:HabboToolbarEvent) : void
      {
         if(_SafeStr_7836)
         {
            _SafeStr_7836.track(param1.type);
         }
      }
      
      public function legacyTrackGoogle(param1:String, param2:String, param3:Array = null) : void
      {
         try
         {
            if(ExternalInterface.available)
            {
               ExternalInterface.call("FlashExternalInterface.legacyTrack",param1,param2,param3 == null ? [] : param3);
            }
            else
            {
               _SafeCls_48.log("ExternalInterface is not available, tracking is disabled");
            }
         }
         catch(e:Error)
         {
         }
      }
      
      public function trackGoogle(param1:String, param2:String, param3:int = -1) : void
      {
         _SafeCls_48.log("trackGoogle(" + param1 + ", " + param2 + ", " + param3 + ")");
         try
         {
            if(ExternalInterface.available)
            {
               ExternalInterface.call("FlashExternalInterface.track",param1,param2,param3);
            }
            else
            {
               _SafeCls_48.log("ExternalInterface is not available, tracking is disabled");
            }
         }
         catch(e:Error)
         {
         }
      }
      
      private function loadConversionTrackingFrame() : void
      {
         try
         {
            if(ExternalInterface.available)
            {
               ExternalInterface.call("FlashExternalInterface.loadConversionTrackingFrame");
            }
            else
            {
               _SafeCls_48.log("ExternalInterface is not available!");
            }
         }
         catch(e:Error)
         {
         }
      }
      
      public function trackLoginStep(param1:String, param2:String = null) : void
      {
         _SafeCls_48.log("* Track Login Step: " + param1);
         if(!getBoolean("processlog.enabled"))
         {
            return;
         }
         try
         {
            if(ExternalInterface.available)
            {
               if(param2 != null)
               {
                  ExternalInterface.call("FlashExternalInterface.logLoginStep",param1,param2);
               }
               else
               {
                  ExternalInterface.call("FlashExternalInterface.logLoginStep",param1);
               }
            }
            else
            {
               _SafeCls_48.log("ExternalInterface is not available, tracking is disabled");
            }
         }
         catch(e:Error)
         {
         }
      }
      
      public function trackEventLog(param1:String, param2:String, param3:String, param4:String = "", param5:int = 0) : void
      {
         if(_communication != null && _communication.connection != null && Boolean(_communication.connection.connected))
         {
            _communication.connection.send(new _SafeCls_1158(param1,param2,param3,param4,param5));
         }
      }
      
      public function trackEventLogOncePerSession(param1:String, param2:String, param3:String, param4:String = "", param5:int = 0) : void
      {
         var _loc7_:* = 0;
         var _loc8_:String = param1 + param2 + param3;
         var _loc6_:Boolean = false;
         _loc7_ = 0;
         while(_loc7_ < onceTrackedEvents.length)
         {
            if(onceTrackedEvents[_loc7_] == _loc8_)
            {
               _loc6_ = true;
               break;
            }
            _loc7_++;
         }
         if(!_loc6_)
         {
            trackEventLog(param1,param2,param3,param4,param5);
            onceTrackedEvents.push(_loc8_);
         }
      }
      
      public function trackTalentTrackOpen(param1:String, param2:String) : void
      {
         trackEventLog("Talent",param1,"talent.open",param2);
      }
      
      public function logError(param1:String) : void
      {
         _SafeCls_48.log("logError(" + param1 + ")");
         try
         {
            if(ExternalInterface.available)
            {
               ExternalInterface.call("FlashExternalInterface.logError",param1);
            }
            else
            {
               _SafeCls_48.log("ExternalInterface is not available, tracking is disabled");
            }
         }
         catch(e:Error)
         {
         }
      }
      
      public function chatLagDetected(param1:int) : void
      {
         _SafeStr_8920.chatLagDetected(param1);
      }
      
      public function update(param1:uint) : void
      {
         var _loc2_:int = getTimer();
         if(_currentTime > -1 && _loc2_ < _currentTime)
         {
            _SafeStr_9307 = _SafeStr_9307 + 1;
            ErrorReportStorage.addDebugData("Invalid time counter","Invalid times: " + _SafeStr_9307);
         }
         if(_currentTime > -1 && _loc2_ - _currentTime > 15000)
         {
            _SafeStr_9403 = _SafeStr_9403 + 1;
            ErrorReportStorage.addDebugData("Time leap counter","Time leaps: " + _SafeStr_9403);
         }
         _currentTime = _loc2_;
         if(_SafeStr_7704 != null)
         {
            _SafeStr_7704.update(param1,_currentTime);
         }
         if(_SafeStr_7179 != null)
         {
            _SafeStr_7179.update(param1,_currentTime);
         }
         if(_SafeStr_7925 != null)
         {
            _SafeStr_7925.trackUpdate(param1,_currentTime);
         }
         if(_SafeStr_8920 != null)
         {
            _SafeStr_8920.update(_currentTime);
         }
      }
      
      public function get communication() : _SafeCls_59
      {
         return _communication;
      }
      
      public function send(param1:IMessageComposer) : void
      {
         if(_communication != null && _communication.connection != null && Boolean(_communication.connection.connected))
         {
            _communication.connection.send(param1);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_53 = "_-pa"
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_65 = "_-g1t"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_292 = "_-81A"
 * @identifier _SafeCls_644 = "_-Wk"
 * @identifier _SafeCls_674 = "_-f1e"
 * @identifier _SafeCls_1084 = "_-y1B"
 * @identifier _SafeCls_1158 = "_-q1Q"
 * @identifier _SafeCls_1552 = "_-A1"
 * @identifier _SafeCls_1629 = "_-113"
 * @identifier _SafeCls_4304 = "_-SA"
 * @identifier _SafePkg_164 = "_-M1b"
 * @identifier _SafePkg_199 = "_-k1T"
 * @identifier _SafePkg_232 = "_-x9"
 * @identifier _SafePkg_296 = "_-x1E"
 * @identifier _SafePkg_1085 = "_-w1S"
 * @identifier _SafePkg_1398 = "_-Vr"
 * @identifier _SafePkg_1436 = "_-D2E"
 * @identifier _SafeStr_2152 = "_-uE"
 * @identifier _SafeStr_3637 = "_-T9"
 * @identifier _SafeStr_6951 = "_-Sj"
 * @identifier _SafeStr_7179 = "_-L2y"
 * @identifier _SafeStr_7704 = "_-62o"
 * @identifier _SafeStr_7836 = "_-A2t"
 * @identifier _SafeStr_7925 = "_-p"
 * @identifier _SafeStr_8916 = "_-11D"
 * @identifier _SafeStr_8920 = "_-o2"
 * @identifier _SafeStr_9055 = "_-514"
 * @identifier _SafeStr_9307 = "_-b1V"
 * @identifier _SafeStr_9403 = "_-OQ"
 * @identifier _SafeStr_9515 = "_-PL"
 * @identifier _SafeStr_9577 = "_-9v"
 */
