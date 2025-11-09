package com.sulake.habbo.ui
{
   import _SafePkg_259._SafeCls_258;
   import _SafePkg_259._SafeCls_784;
   import _SafePkg_1689._SafeCls_1803;
   import _SafePkg_1689._SafeCls_1746;
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_53;
   import com.sulake.core.runtime.events.EventDispatcherWrapper;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IToolTipWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_6051;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.advertisement._SafeCls_4305;
   import com.sulake.habbo.avatar._SafeCls_4301;
   import com.sulake.habbo.avatar._SafeCls_4384;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.freeflowchat._SafeCls_4303;
   import com.sulake.habbo.friendlist._SafeCls_4501;
   import com.sulake.habbo.game._SafeCls_4299;
   import com.sulake.habbo.groups._SafeCls_4383;
   import com.sulake.habbo.help.IHabboHelp;
   import com.sulake.habbo.inventory._SafeCls_4308;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.messenger._SafeCls_4300;
   import com.sulake.habbo.moderation.IHabboModeration;
   import com.sulake.habbo.navigator._SafeCls_4296;
   import com.sulake.habbo.quest._SafeCls_4726;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.events.RoomEngineEvent;
   import com.sulake.habbo.room.events.RoomEngineObjectEvent;
   import com.sulake.habbo.room.events.RoomEngineObjectPlacedEvent;
   import com.sulake.habbo.room.events.RoomEngineToWidgetEvent;
   import com.sulake.habbo.roomevents.IHabboUserDefinedRoomEvents;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.session.IRoomSessionManager;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.session._SafeCls_6113;
   import com.sulake.habbo.sound._SafeCls_4770;
   import com.sulake.habbo.toolbar.IHabboToolbar;
   import com.sulake.habbo.toolbar.events.HabboToolbarEvent;
   import com.sulake.habbo.tracking._SafeCls_4304;
   import com.sulake.habbo.ui.handler.*;
   import com.sulake.habbo.ui.widget.IRoomWidget;
   import com.sulake.habbo.ui.widget.IRoomWidgetMessageListener;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.ui.widget.avatarinfo.AvatarInfoWidget;
   import com.sulake.habbo.ui.widget.events.RoomWidgetLoadingBarUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetRentableBotForceOpenContextMenuEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetRentableBotSkillListUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetRoomEngineUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetRoomObjectPlaceEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetRoomObjectUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetRoomViewUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUpdateEvent;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetFurniToWidgetMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMessage;
   import com.sulake.habbo.utils.HabboWebTools;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.room.events.RoomContentLoadedEvent;
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.object.IRoomObjectModel;
   import com.sulake.room.utils.ColorConverter;
   import com.sulake.room.utils.ColorTransitioner;
   import com.sulake.room.utils.IRoomGeometry;
   import com.sulake.room.utils.RoomGeometry;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.IEventDispatcher;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.filters.BitmapFilter;
   import flash.filters.BlurFilter;
   import flash.filters.DisplacementMapFilter;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   public class RoomDesktop implements IRoomDesktop, IRoomWidgetMessageListener, IRoomWidgetHandlerContainer
   {
      
      public static const STATE_UNDEFINED:int = -1;
      
      private static const RESIZE_UPDATE_TIMEOUT_MS:int = 1000;
      
      private static const SCALE_UPDATE_TIMEOUT_MS:int = 1000;
      
      private var _SafeStr_2128:EventDispatcherWrapper;
      
      private var _windowManager:_SafeCls_4295 = null;
      
      private var _roomEngine:IRoomEngine = null;
      
      private var _SafeStr_8058:IRoomWidgetFactory = null;
      
      private var _sessionDataManager:ISessionDataManager = null;
      
      private var _roomSessionManager:IRoomSessionManager = null;
      
      private var _communicationManager:_SafeCls_59 = null;
      
      private var _avatarRenderManager:_SafeCls_4301 = null;
      
      private var _friendList:_SafeCls_4501 = null;
      
      private var _inventory:_SafeCls_4308 = null;
      
      private var _toolbar:IHabboToolbar = null;
      
      private var _navigator:_SafeCls_4296 = null;
      
      private var _messenger:_SafeCls_4300 = null;
      
      private var _habboGroupsManager:_SafeCls_4383 = null;
      
      private var _avatarEditor:_SafeCls_4384 = null;
      
      private var _catalog:IHabboCatalog = null;
      
      private var _adManager:_SafeCls_4305 = null;
      
      private var _localization:_SafeCls_52 = null;
      
      private var _habboHelp:IHabboHelp = null;
      
      private var _SafeStr_2139:IConnection = null;
      
      private var _moderation:IHabboModeration;
      
      private var _config:_SafeCls_53;
      
      private var _soundManager:_SafeCls_4770;
      
      private var _habboTracking:_SafeCls_4304;
      
      private var _userDefinedRoomEvents:IHabboUserDefinedRoomEvents;
      
      private var _gameManager:_SafeCls_4299;
      
      private var _questEngine:_SafeCls_4726;
      
      private var _freeFlowChat:_SafeCls_4303;
      
      private var _assets:_SafeCls_55 = null;
      
      private var _SafeStr_2166:IRoomSession = null;
      
      private var _SafeStr_6940:Array = [];
      
      private var _SafeStr_6557:_SafeCls_58;
      
      private var _SafeStr_7589:_SafeCls_58;
      
      private var _SafeStr_7404:_SafeCls_58;
      
      private var _updateListeners:Array;
      
      private var _SafeStr_6741:_SafeCls_6235;
      
      private var _SafeStr_6668:_SafeCls_6051;
      
      private var _SafeStr_8765:Boolean = true;
      
      private var _SafeStr_7814:Array;
      
      private var _SafeStr_6832:IToolTipWindow;
      
      private var _SafeStr_7692:ColorTransitioner = null;
      
      private var _roomColor:uint = 16777215;
      
      private var _SafeStr_10235:Boolean = false;
      
      private var _zoomChangedMillis:int = 0;
      
      private var _SafeStr_7691:ColorTransitioner = null;
      
      private var _roomBackgroundColor:uint = 0;
      
      private var _SafeStr_7255:Timer;
      
      private var _SafeStr_8834:Rectangle;
      
      private var _SafeStr_8001:IMessageEvent;
      
      private var _SafeStr_8010:IMessageEvent;
      
      private var _SafeStr_7929:Point;
      
      private var _SafeStr_8119:Number = 0;
      
      private var _SafeStr_7989:Number = 0;
      
      private var _SafeStr_8792:Boolean;
      
      public function RoomDesktop(param1:IRoomSession, param2:_SafeCls_55, param3:IConnection)
      {
         super();
         _SafeStr_2128 = new EventDispatcherWrapper();
         _SafeStr_2166 = param1;
         _assets = param2;
         _SafeStr_2139 = param3;
         _SafeStr_8001 = new _SafeCls_784(onBotSkillListUpdateEvent);
         _SafeStr_2139.addMessageEvent(_SafeStr_8001);
         _SafeStr_8010 = new _SafeCls_258(onBotForceOpenContextMenuEvent);
         _SafeStr_2139.addMessageEvent(_SafeStr_8010);
         _SafeStr_6557 = new _SafeCls_58();
         _SafeStr_7589 = new _SafeCls_58();
         _SafeStr_7404 = new _SafeCls_58();
         _SafeStr_6741 = new _SafeCls_6235();
         checkInterrupts();
         _SafeStr_7692 = new ColorTransitioner();
         _SafeStr_7691 = new ColorTransitioner(0,0);
      }
      
      public function set visible(param1:Boolean) : void
      {
         if(_SafeStr_6668)
         {
            _SafeStr_6668.visible = param1;
         }
      }
      
      public function get roomSession() : IRoomSession
      {
         return _SafeStr_2166;
      }
      
      public function get sessionDataManager() : ISessionDataManager
      {
         return _sessionDataManager;
      }
      
      public function get events() : IEventDispatcher
      {
         return _SafeStr_2128;
      }
      
      public function get roomEngine() : IRoomEngine
      {
         return _roomEngine;
      }
      
      public function get roomSessionManager() : IRoomSessionManager
      {
         return _roomSessionManager;
      }
      
      public function get friendList() : _SafeCls_4501
      {
         return _friendList;
      }
      
      public function get avatarRenderManager() : _SafeCls_4301
      {
         return _avatarRenderManager;
      }
      
      public function get inventory() : _SafeCls_4308
      {
         return _inventory && !_inventory.disposed ? _inventory : null;
      }
      
      public function get toolbar() : IHabboToolbar
      {
         return _toolbar;
      }
      
      public function get roomWidgetFactory() : IRoomWidgetFactory
      {
         return _SafeStr_8058;
      }
      
      public function get navigator() : _SafeCls_4296
      {
         return _navigator;
      }
      
      public function get habboGroupsManager() : _SafeCls_4383
      {
         return _habboGroupsManager;
      }
      
      public function get communicationManager() : _SafeCls_59
      {
         return _communicationManager;
      }
      
      public function get avatarEditor() : _SafeCls_4384
      {
         return _avatarEditor;
      }
      
      public function get catalog() : IHabboCatalog
      {
         return _catalog;
      }
      
      public function get localization() : _SafeCls_52
      {
         return _localization;
      }
      
      public function get habboHelp() : IHabboHelp
      {
         return _habboHelp;
      }
      
      public function get config() : _SafeCls_53
      {
         return _config;
      }
      
      public function get soundManager() : _SafeCls_4770
      {
         return _soundManager;
      }
      
      public function get messenger() : _SafeCls_4300
      {
         return _messenger;
      }
      
      public function get moderation() : IHabboModeration
      {
         return _moderation;
      }
      
      public function get windowManager() : _SafeCls_4295
      {
         return _windowManager;
      }
      
      public function get habboTracking() : _SafeCls_4304
      {
         return _habboTracking;
      }
      
      public function get session() : IRoomSession
      {
         return _SafeStr_2166;
      }
      
      public function get gameManager() : _SafeCls_4299
      {
         return _gameManager;
      }
      
      public function get questEngine() : _SafeCls_4726
      {
         return _questEngine;
      }
      
      public function get freeFlowChat() : _SafeCls_4303
      {
         return _freeFlowChat;
      }
      
      public function get roomBackgroundColor() : uint
      {
         return _roomBackgroundColor;
      }
      
      public function set catalog(param1:IHabboCatalog) : void
      {
         _catalog = param1;
      }
      
      public function set avatarEditor(param1:_SafeCls_4384) : void
      {
         _avatarEditor = param1;
      }
      
      public function set roomWidgetFactory(param1:IRoomWidgetFactory) : void
      {
         _SafeStr_8058 = param1;
      }
      
      public function set sessionDataManager(param1:ISessionDataManager) : void
      {
         _sessionDataManager = param1;
      }
      
      public function set roomSessionManager(param1:IRoomSessionManager) : void
      {
         _roomSessionManager = param1;
         checkInterrupts();
      }
      
      public function set communicationManager(param1:_SafeCls_59) : void
      {
         _communicationManager = param1;
      }
      
      public function get userDefinedRoomEvents() : IHabboUserDefinedRoomEvents
      {
         return _userDefinedRoomEvents;
      }
      
      public function get connection() : IConnection
      {
         return _SafeStr_2139;
      }
      
      public function set friendList(param1:_SafeCls_4501) : void
      {
         _friendList = param1;
         if(_friendList)
         {
            _friendList.events.addEventListener("FRE_ACCEPTED",processEvent);
            _friendList.events.addEventListener("FRE_DECLINED",processEvent);
         }
      }
      
      public function set avatarRenderManager(param1:_SafeCls_4301) : void
      {
         _avatarRenderManager = param1;
      }
      
      public function set windowManager(param1:_SafeCls_4295) : void
      {
         _windowManager = param1;
      }
      
      public function set inventory(param1:_SafeCls_4308) : void
      {
         _inventory = param1;
      }
      
      public function set navigator(param1:_SafeCls_4296) : void
      {
         _navigator = param1;
      }
      
      public function set adManager(param1:_SafeCls_4305) : void
      {
         _adManager = param1;
      }
      
      public function set localization(param1:_SafeCls_52) : void
      {
         _localization = param1;
      }
      
      public function set habboHelp(param1:IHabboHelp) : void
      {
         _habboHelp = param1;
      }
      
      public function set moderation(param1:IHabboModeration) : void
      {
         _moderation = param1;
      }
      
      public function set config(param1:_SafeCls_53) : void
      {
         _config = param1;
      }
      
      public function set soundManager(param1:_SafeCls_4770) : void
      {
         _soundManager = param1;
      }
      
      public function set habboTracking(param1:_SafeCls_4304) : void
      {
         _habboTracking = param1;
      }
      
      public function set userDefinedRoomEvents(param1:IHabboUserDefinedRoomEvents) : void
      {
         _userDefinedRoomEvents = param1;
      }
      
      public function set gameManager(param1:_SafeCls_4299) : void
      {
         _gameManager = param1;
      }
      
      public function set questEngine(param1:_SafeCls_4726) : void
      {
         _questEngine = param1;
      }
      
      public function set freeFlowChat(param1:_SafeCls_4303) : void
      {
         _freeFlowChat = param1;
      }
      
      public function set habboGroupsManager(param1:_SafeCls_4383) : void
      {
         _habboGroupsManager = param1;
      }
      
      public function set roomEngine(param1:IRoomEngine) : void
      {
         _roomEngine = param1;
         if(_roomEngine != null && _roomEngine.events != null)
         {
            _roomEngine.events.addEventListener("RCLE_SUCCESS",onRoomContentLoaded);
            _roomEngine.events.addEventListener("RCLE_FAILURE",onRoomContentLoaded);
            _roomEngine.events.addEventListener("RCLE_CANCEL",onRoomContentLoaded);
         }
      }
      
      public function set messenger(param1:_SafeCls_4300) : void
      {
         _messenger = param1;
      }
      
      public function set toolbar(param1:IHabboToolbar) : void
      {
         _toolbar = param1;
         _toolbar.events.addEventListener("HTIE_ICON_ZOOM",onToolbarEvent);
      }
      
      public function set layout(param1:XML) : void
      {
         _SafeStr_6741.setLayout(param1,_windowManager,_config);
      }
      
      public function dispose() : void
      {
         var _loc5_:IRoomGeometry = null;
         var _loc4_:int = 0;
         var _loc3_:String = null;
         if(_roomEngine != null && _SafeStr_2166 != null)
         {
            _loc5_ = _roomEngine.getRoomCanvasGeometry(_SafeStr_2166.roomId,getFirstCanvasId());
            if(_loc5_ != null)
            {
               trackZooming(_loc5_.isZoomedIn(),false);
            }
         }
         var _loc2_:int = 0;
         if(_SafeStr_6940 != null)
         {
            _loc2_ = 0;
            while(_loc2_ < _SafeStr_6940.length)
            {
               _loc4_ = int(_SafeStr_6940[_loc2_]);
               _loc3_ = getWindowName(_loc4_);
               if(_windowManager)
               {
                  _windowManager.removeWindow(_loc3_);
               }
               _loc2_++;
            }
         }
         _updateListeners = null;
         if(_SafeStr_6557 != null)
         {
            _loc2_ = 0;
            while(_loc2_ < _SafeStr_6557.length)
            {
               var _loc1_:IRoomWidget = _SafeStr_6557.getWithIndex(_loc2_) as IRoomWidget;
               _loc2_++;
            }
            _SafeStr_6557.dispose();
            _SafeStr_6557 = null;
         }
         if(_SafeStr_7589 != null)
         {
            _SafeStr_7589.dispose();
            _SafeStr_7589 = null;
         }
         if(_SafeStr_7404 != null)
         {
            _SafeStr_7404.dispose();
            _SafeStr_7404 = null;
         }
         if(_SafeStr_2139)
         {
            if(_SafeStr_8001 != null)
            {
               _SafeStr_2139.removeMessageEvent(_SafeStr_8001);
               _SafeStr_8001.dispose();
               _SafeStr_8001 = null;
            }
            if(_SafeStr_8010 != null)
            {
               _SafeStr_2139.removeMessageEvent(_SafeStr_8010);
               _SafeStr_8010.dispose();
               _SafeStr_8010 = null;
            }
            _SafeStr_2139 = null;
         }
         _assets = null;
         _avatarRenderManager = null;
         _SafeStr_6940 = null;
         _SafeStr_2128 = null;
         if(_friendList && _friendList.events)
         {
            _friendList.events.removeEventListener("FRE_ACCEPTED",processEvent);
            _friendList.events.removeEventListener("FRE_DECLINED",processEvent);
         }
         _friendList = null;
         _SafeStr_6741.dispose();
         _SafeStr_6741 = null;
         if(_roomEngine != null && _roomEngine.events != null)
         {
            _roomEngine.events.removeEventListener("RCLE_SUCCESS",onRoomContentLoaded);
            _roomEngine.events.removeEventListener("RCLE_FAILURE",onRoomContentLoaded);
            _roomEngine.events.removeEventListener("RCLE_CANCEL",onRoomContentLoaded);
         }
         _roomEngine = null;
         _roomSessionManager = null;
         _SafeStr_8058 = null;
         _SafeStr_2166 = null;
         _sessionDataManager = null;
         _windowManager = null;
         _inventory = null;
         _localization = null;
         _config = null;
         _soundManager = null;
         _habboGroupsManager = null;
         if(_toolbar && toolbar.events)
         {
            _toolbar.events.removeEventListener("HTIE_ICON_ZOOM",onToolbarEvent);
            _toolbar = null;
         }
         _navigator = null;
         if(_SafeStr_6832 != null)
         {
            _SafeStr_6832.dispose();
            _SafeStr_6832 = null;
         }
         if(_SafeStr_7255 != null)
         {
            _SafeStr_7255.reset();
            _SafeStr_7255.removeEventListener("timer",onResizeTimerEvent);
            _SafeStr_7255 = null;
         }
         _SafeStr_8834 = null;
         _SafeStr_7692 = null;
         _SafeStr_7691 = null;
      }
      
      private function onBotSkillListUpdateEvent(param1:_SafeCls_784) : void
      {
         var _loc3_:_SafeCls_1746 = param1.getParser();
         if(_SafeStr_2166 != null)
         {
            var _loc2_:_SafeCls_6113 = _SafeStr_2166.userDataManager.getRentableBotUserData(_loc3_.botId);
            null.botSkillData = param1.getParser().skillList.concat();
         }
         events.dispatchEvent(new RoomWidgetRentableBotSkillListUpdateEvent(_loc3_.botId,_loc3_.skillList));
      }
      
      private function onBotForceOpenContextMenuEvent(param1:_SafeCls_258) : void
      {
         var _loc2_:_SafeCls_1803 = param1.getParser();
         events.dispatchEvent(new RoomWidgetRentableBotForceOpenContextMenuEvent(_loc2_.botId));
      }
      
      public function init() : void
      {
         if(_roomEngine != null && _SafeStr_2166 != null)
         {
            _SafeStr_7814 = [];
            if(_SafeStr_7814.length > 0)
            {
               _SafeStr_8765 = false;
               processEvent(new RoomWidgetLoadingBarUpdateEvent("RWLBUE_SHOW_LOADING_BAR"));
            }
         }
      }
      
      public function requestInterstitial() : void
      {
         if(_adManager != null)
         {
            _adManager.showInterstitial();
         }
      }
      
      private function onRoomContentLoaded(param1:RoomContentLoadedEvent) : void
      {
         if(_SafeStr_7814 == null || _SafeStr_7814.length == 0)
         {
            return;
         }
         var _loc2_:int = int(_SafeStr_7814.indexOf(param1.contentType));
         if(_loc2_ != -1)
         {
            _SafeStr_7814.splice(_loc2_,1);
         }
         if(_SafeStr_7814.length == 0)
         {
            _SafeStr_8765 = true;
            checkInterrupts();
         }
      }
      
      public function createWidget(param1:String, param2:Boolean = false, param3:IRoomWidget = null) : IRoomWidget
      {
         var _loc4_:IRoomWidgetHandler = null;
         var _loc9_:ChatWidgetHandler = null;
         var _loc21_:PlayListEditorWidgetHandler = null;
         var _loc5_:SpamWallPostItWidgetHandler = null;
         var _loc8_:FurnitureContextMenuWidgetHandler = null;
         var _loc16_:FurnitureRoomLinkHandler = null;
         var _loc10_:RoomToolsWidgetHandler = null;
         var _loc22_:RoomWidgetBase = null;
         var _loc6_:FurnitureRoomLinkHandler = null;
         var _loc15_:ChatWidgetHandler = null;
         var _loc14_:FurnitureContextMenuWidgetHandler = null;
         var _loc12_:RoomToolsWidgetHandler = null;
         var _loc18_:Array = null;
         var _loc19_:Array = null;
         var _loc23_:Array = null;
         var _loc17_:RoomWidgetRoomViewUpdateEvent = null;
         if(_SafeStr_8058 == null)
         {
            return null;
         }
         var _loc7_:IRoomWidget = _SafeStr_6557.getValue(param1) as IRoomWidget;
         if(_loc7_ != null)
         {
            return null;
         }
         if(_SafeStr_2166.isGameSession && !isGameWidget(param1))
         {
            return null;
         }
         var _loc11_:Boolean = param1 == "RWE_CHAT_INPUT_WIDGET" || param1 == "RWE_CHAT_WIDGET";
         if(param3 == null)
         {
            switch(param1)
            {
               case "RWE_CHAT_WIDGET":
                  _loc9_ = new ChatWidgetHandler();
                  _loc9_.connection = _SafeStr_2139;
                  _loc4_ = _loc9_;
                  break;
               case "RWE_INFOSTAND":
                  _loc4_ = new InfoStandWidgetHandler(_soundManager.musicController);
                  break;
               case "RWE_CHAT_INPUT_WIDGET":
                  _loc4_ = new ChatInputWidgetHandler();
                  break;
               case "RWE_ME_MENU":
                  _loc4_ = new MeMenuWidgetHandler();
                  break;
               case "RWE_FURNI_PLACEHOLDER":
                  _loc4_ = new PlaceholderWidgetHandler();
                  break;
               case "RWE_FURNI_CREDIT_WIDGET":
                  _loc4_ = new FurnitureCreditWidgetHandler();
                  break;
               case "RWE_FURNI_STICKIE_WIDGET":
                  _loc4_ = new FurnitureStickieWidgetHandler();
                  break;
               case "RWE_FURNI_PRESENT_WIDGET":
                  _loc4_ = new FurniturePresentWidgetHandler();
                  break;
               case "RWE_FURNI_TROPHY_WIDGET":
                  _loc4_ = new FurnitureTrophyWidgetHandler();
                  break;
               case "RWE_FURNI_ECOTRONBOX_WIDGET":
                  _loc4_ = new FurnitureEcotronBoxWidgetHandler();
                  break;
               case "RWE_FURNI_PET_PACKAGE_WIDGET":
                  _loc4_ = new PetPackageFurniWidgetHandler();
                  break;
               case "RWE_DOORBELL":
                  _loc4_ = new DoorbellWidgetHandler();
                  break;
               case "RWE_ROOM_QUEUE":
                  _loc4_ = new RoomQueueWidgetHandler();
                  break;
               case "RWE_LOADINGBAR":
                  _loc4_ = new LoadingBarWidgetHandler();
                  break;
               case "RWE_ROOM_POLL":
                  _loc4_ = new PollWidgetHandler();
                  break;
               case "RWE_WORD_QUIZZ":
                  _loc4_ = new WordQuizWidgetHandler();
                  break;
               case "RWE_FURNI_CHOOSER":
                  _loc4_ = new FurniChooserWidgetHandler();
                  break;
               case "RWE_USER_CHOOSER":
                  _loc4_ = new UserChooserWidgetHandler();
                  break;
               case "RWE_ROOM_DIMMER":
                  _loc4_ = new FurnitureDimmerWidgetHandler();
                  break;
               case "RWE_FRIEND_REQUEST":
                  _loc4_ = new FriendRequestWidgetHandler();
                  break;
               case "RWE_CLOTHING_CHANGE":
                  _loc4_ = new FurnitureClothingChangeWidgetHandler();
                  break;
               case "RWE_CONVERSION_TRACKING":
                  _loc4_ = new ConversionPointWidgetHandler();
                  break;
               case "RWE_AVATAR_INFO":
                  _loc4_ = new AvatarInfoWidgetHandler();
                  break;
               case "RWE_PLAYLIST_EDITOR_WIDGET":
                  _loc21_ = new PlayListEditorWidgetHandler();
                  _loc21_.connection = _SafeStr_2139;
                  _loc4_ = _loc21_ as IRoomWidgetHandler;
                  break;
               case "RWE_SPAMWALL_POSTIT_WIDGET":
                  _loc5_ = new SpamWallPostItWidgetHandler();
                  _loc5_.connection = _SafeStr_2139;
                  _loc4_ = _loc5_ as IRoomWidgetHandler;
                  break;
               case "RWE_EFFECTS":
                  _loc4_ = new _SafeCls_6276();
                  break;
               case "RWE_MANNEQUIN":
                  _loc4_ = new MannequinWidgetHandler();
                  break;
               case "RWE_FURNITURE_CONTEXT_MENU":
                  _loc8_ = new FurnitureContextMenuWidgetHandler();
                  _loc8_.connection = _SafeStr_2139;
                  _loc4_ = _loc8_ as IRoomWidgetHandler;
                  break;
               case "RWE_LOCATION_WIDGET":
                  _loc4_ = new ObjectLocationRequestHandler();
                  break;
               case "RWE_CAMERA":
                  _loc4_ = new CameraWidgetHandler(this);
                  break;
               case "RWE_ROOM_BACKGROUND_COLOR":
                  _loc4_ = new FurnitureBackgroundColorWidgetHandler();
                  break;
               case "RWE_AREA_HIDE":
                  _loc4_ = new FurnitureAreaHideWidgetHandler();
                  break;
               case "RWE_CUSTOM_USER_NOTIFICATION":
                  _loc4_ = new CustomUserNotificationWidgetHandler();
                  break;
               case "RWE_FURNI_ACHIEVEMENT_RESOLUTION_ENGRAVING":
                  _loc4_ = new _SafeCls_6203();
                  break;
               case "RWE_FRIEND_FURNI_CONFIRM":
                  _loc4_ = new _SafeCls_6271();
                  _SafeCls_6271(_loc4_).connection = connection;
                  break;
               case "RWE_FRIEND_FURNI_ENGRAVING":
                  _loc4_ = new _SafeCls_6188();
                  break;
               case "RWE_HIGH_SCORE_DISPLAY":
                  _loc4_ = new _SafeCls_6199();
                  break;
               case "RWE_INTERNAL_LINK":
                  _loc4_ = new _SafeCls_6206();
                  break;
               case "RWE_ROOM_LINK":
                  _loc16_ = new FurnitureRoomLinkHandler();
                  _loc16_.communicationManager = _communicationManager;
                  _loc4_ = _loc16_;
                  break;
               case "RWE_CUSTOM_STACK_HEIGHT":
                  _loc4_ = new _SafeCls_6219();
                  break;
               case "RWE_YOUTUBE":
                  _loc4_ = new _SafeCls_6189();
                  break;
               case "RWE_RENTABLESPACE":
                  _loc4_ = new _SafeCls_6187();
                  break;
               case "RWE_VIMEO":
                  _loc4_ = new _SafeCls_6269();
                  break;
               case "RWE_ROOM_TOOLS":
                  _loc10_ = new RoomToolsWidgetHandler();
                  _loc10_.communicationManager = _communicationManager;
                  _loc10_.navigator = _navigator;
                  _loc4_ = _loc10_;
                  break;
               case "RWE_EXTERNAL_IMAGE":
                  _loc4_ = new ExternalImageWidgetHandler();
                  break;
               case "RWE_UI_HELP_BUBBLE":
                  _loc4_ = new UiHelpBubbleWidgetHandler();
                  break;
               case "RWE_ROOM_THUMBNAIL_CAMERA":
                  _loc4_ = new RoomThumbnailCameraWidgetHandler(this);
                  break;
               case "RWE_CRAFTING":
                  _loc4_ = new CraftingWidgetHandler(this);
            }
         }
         else
         {
            _loc22_ = param3 as RoomWidgetBase;
            if(_loc22_ != null)
            {
               _loc4_ = _loc22_.widgetHandler;
               _loc6_ = _loc4_ as FurnitureRoomLinkHandler;
               if(_loc6_ != null)
               {
                  _loc14_.connection = _SafeStr_2139;
               }
               _loc15_ = _loc4_ as ChatWidgetHandler;
               if(_loc15_ != null)
               {
                  _loc15_.connection = _SafeStr_2139;
               }
               _loc14_ = _loc4_ as FurnitureContextMenuWidgetHandler;
               if(_loc14_ != null)
               {
                  _loc14_.connection = _SafeStr_2139;
               }
               _loc12_ = _loc4_ as RoomToolsWidgetHandler;
               if(_loc12_ != null)
               {
                  _loc12_.communicationManager = _communicationManager;
                  _loc12_.navigator = _navigator;
               }
            }
         }
         if(_loc4_ != null)
         {
            _loc4_.container = this;
            _loc18_ = null;
            _loc19_ = _loc4_.getWidgetMessages();
            if(_loc19_ != null)
            {
               for each(var _loc13_ in _loc19_)
               {
                  _loc18_ = _SafeStr_7589.getValue(_loc13_);
                  if(_loc18_ == null)
                  {
                     _loc18_ = [];
                     _SafeStr_7589.add(_loc13_,_loc18_);
                  }
                  _loc18_.push(_loc4_);
               }
            }
            _loc23_ = _loc4_.getProcessedEvents();
            if(_loc23_ != null)
            {
               _loc23_.push("RETWE_OPEN_WIDGET");
               _loc23_.push("RETWE_CLOSE_WIDGET");
               for each(var _loc20_ in _loc23_)
               {
                  _loc18_ = _SafeStr_7404.getValue(_loc20_);
                  if(_loc18_ == null)
                  {
                     _loc18_ = [];
                     _SafeStr_7404.add(_loc20_,_loc18_);
                  }
                  _loc18_.push(_loc4_);
               }
            }
         }
         _loc7_ = param3 == null ? _SafeStr_8058.createWidget(param1,_loc4_) : param3;
         if(_loc7_ == null)
         {
            return null;
         }
         _loc7_.messageListener = this;
         _loc7_.registerUpdateEvents(_SafeStr_2128);
         _loc7_.reusable = param2;
         _loc7_.widgetType = param1;
         if(!_SafeStr_6557.add(param1,_loc7_))
         {
            if(param3 == null)
            {
               _loc7_.dispose();
            }
            else
            {
               param3.release();
            }
         }
         else
         {
            if(param3 != null)
            {
               param3.reuse(this);
            }
            _SafeStr_6741.addWidgetWindow(param1,_loc7_.mainWindow);
         }
         if(_loc11_)
         {
            param1 = "RWRVUE_ROOM_VIEW_SIZE_CHANGED";
            _loc17_ = new RoomWidgetRoomViewUpdateEvent(param1,_SafeStr_6741.roomViewRect);
            this.events.dispatchEvent(_loc17_);
         }
         return _loc7_;
      }
      
      private function isGameWidget(param1:String) : Boolean
      {
         switch(param1)
         {
            case "RWE_CHAT_INPUT_WIDGET":
            case "RWE_CHAT_WIDGET":
            case "RWE_AVATAR_INFO":
            case "RWE_LOCATION_WIDGET":
               return true;
            default:
               return false;
         }
      }
      
      public function disposeWidget(param1:String) : void
      {
         if(_SafeStr_6557 != null)
         {
            var _loc2_:IRoomWidget = _SafeStr_6557.remove(param1);
         }
      }
      
      public function getWidget(param1:String) : IRoomWidget
      {
         if(_SafeStr_6557 != null)
         {
            var _loc2_:IRoomWidget = _SafeStr_6557[param1];
         }
         return null;
      }
      
      public function processWidgetMessage(param1:RoomWidgetMessage) : RoomWidgetUpdateEvent
      {
         var _loc4_:RoomWidgetUpdateEvent = null;
         if(param1 == null)
         {
            return null;
         }
         if(param1.type == "RWZTM_ZOOM_TOGGLE")
         {
            toggleZoom();
         }
         var _loc3_:Array = _SafeStr_7589.getValue(param1.type);
         if(_loc3_ != null)
         {
            for each(var _loc2_ in _loc3_)
            {
               _loc4_ = _loc2_.processWidgetMessage(param1);
               if(_loc4_ != null)
               {
                  return _loc4_;
               }
            }
         }
         return null;
      }
      
      public function processEvent(param1:Event) : void
      {
         var _loc3_:Boolean = false;
         var _loc5_:RoomEngineToWidgetEvent = null;
         if(!param1 || !_SafeStr_7404)
         {
            return;
         }
         if(_SafeStr_6668 && param1.type == "RDMZEE_ENABLED")
         {
            checkAndEnableMouseZoomEvent(_SafeStr_6668.getDisplayObject());
         }
         var _loc4_:Array = _SafeStr_7404.getValue(param1.type);
         if(_loc4_ != null)
         {
            for each(var _loc2_ in _loc4_)
            {
               _loc3_ = true;
               if(param1.type == "RETWE_OPEN_WIDGET" || param1.type == "RETWE_CLOSE_WIDGET")
               {
                  _loc5_ = param1 as RoomEngineToWidgetEvent;
                  _loc3_ = _loc5_ != null && _loc2_.type == _loc5_.widget;
               }
               if(param1.type == "RWZTM_ZOOM_TOGGLE")
               {
                  toggleZoom();
               }
               if(_loc3_)
               {
                  _loc2_.processEvent(param1);
               }
            }
         }
      }
      
      private function isFurnitureSelectionDisabled(param1:RoomEngineObjectEvent) : Boolean
      {
         var _loc4_:IRoomObjectModel = null;
         var _loc3_:Boolean = false;
         var _loc2_:IRoomObject = roomEngine.getRoomObject(param1.roomId,param1.objectId,param1.category);
         if(_loc2_ != null)
         {
            _loc4_ = _loc2_.getModel();
            if(_loc4_ != null)
            {
               if(_loc4_.getNumber("furniture_selection_disable") == 1)
               {
                  _loc3_ = true;
                  if(_sessionDataManager.isAnyRoomController)
                  {
                     _loc3_ = false;
                  }
               }
            }
         }
         return _loc3_;
      }
      
      public function roomObjectEventHandler(param1:RoomEngineObjectEvent) : void
      {
         var _loc12_:_SafeCls_6113 = null;
         if(param1 == null)
         {
            return;
         }
         var _loc10_:int = param1.objectId;
         var _loc11_:int = param1.category;
         switch(param1.type)
         {
            case "REOE_SELECTED":
               if(!isFurnitureSelectionDisabled(param1))
               {
                  var _loc8_:RoomWidgetRoomObjectUpdateEvent = new RoomWidgetRoomObjectUpdateEvent("RWROUE_OBJECT_SELECTED",_loc10_,_loc11_,param1.roomId);
               }
               if(_moderation != null && _loc11_ == 100)
               {
                  _loc12_ = _SafeStr_2166.userDataManager.getUserDataByIndex(_loc10_);
                  if(_loc12_ != null && _loc12_.type == 1)
                  {
                     _moderation.userSelected(_loc12_.webID,_loc12_.name);
                  }
               }
               break;
            case "REOE_PLACED":
               var _loc3_:RoomEngineObjectPlacedEvent = param1 as RoomEngineObjectPlacedEvent;
               _loc8_ = new RoomWidgetRoomObjectPlaceEvent("RWROUE_OBJECT_PLACED",_loc10_,_loc11_,param1.roomId,null.wallLocation,null.x,null.y,null.z,null.direction,null.placedInRoom,null.placedOnFloor,null.placedOnWall,null.instanceData,null.placementSource);
               break;
            case "REOE_ADDED":
               switch(_loc11_)
               {
                  case 10:
                  case 20:
                     var _loc4_:String = "RWROUE_FURNI_ADDED";
                     break;
                  case 100:
                     _loc4_ = "RWROUE_USER_ADDED";
               }
               break;
            case "REOE_REMOVED":
               switch(_loc11_)
               {
                  case 10:
                  case 20:
                     _loc4_ = "RWROUE_FURNI_REMOVED";
                     break;
                  case 100:
                     _loc4_ = "RWROUE_USER_REMOVED";
               }
               break;
            case "REOE_DESELECTED":
               _loc8_ = new RoomWidgetRoomObjectUpdateEvent("RWROUE_OBJECT_DESELECTED",_loc10_,_loc11_,param1.roomId);
               break;
            case "REOE_MOUSE_ENTER":
               _loc8_ = new RoomWidgetRoomObjectUpdateEvent("RWROUE_OBJECT_ROLL_OVER",_loc10_,_loc11_,param1.roomId);
               break;
            case "REOE_MOUSE_LEAVE":
               _loc8_ = new RoomWidgetRoomObjectUpdateEvent("RWROUE_OBJECT_ROLL_OUT",_loc10_,_loc11_,param1.roomId);
               break;
            case "REOE_REQUEST_MOVE":
               if(checkFurniManipulationRights(param1.roomId,param1.objectId,param1.category))
               {
                  _roomEngine.modifyRoomObject(param1.objectId,param1.category,"OBJECT_MOVE");
               }
               break;
            case "REOE_REQUEST_ROTATE":
               if(checkFurniManipulationRights(param1.roomId,param1.objectId,param1.category))
               {
                  _roomEngine.modifyRoomObject(param1.objectId,param1.category,"OBJECT_ROTATE_POSITIVE");
               }
               break;
            case "REOE_REQUEST_PICKUP":
               _roomEngine.modifyRoomObject(param1.objectId,param1.category,"OBJECT_PICKUP");
               break;
            case "RETWE_REQUEST_CREDITFURNI":
               var _loc6_:RoomWidgetFurniToWidgetMessage = new RoomWidgetFurniToWidgetMessage("RWFWM_MESSAGE_REQUEST_CREDITFURNI",_loc10_,_loc11_,param1.roomId);
               processWidgetMessage(null);
               break;
            case "RETWE_REQUEST_STICKIE":
               _loc6_ = new RoomWidgetFurniToWidgetMessage("RWFWM_MESSAGE_REQUEST_STICKIE",_loc10_,_loc11_,param1.roomId);
               processWidgetMessage(null);
               break;
            case "RETWE_REQUEST_PRESENT":
               _loc6_ = new RoomWidgetFurniToWidgetMessage("RWFWM_MESSAGE_REQUEST_PRESENT",_loc10_,_loc11_,param1.roomId);
               processWidgetMessage(null);
               break;
            case "RETWE_REQUEST_TROPHY":
               _loc6_ = new RoomWidgetFurniToWidgetMessage("RWFWM_MESSAGE_REQUEST_TROPHY",_loc10_,_loc11_,param1.roomId);
               processWidgetMessage(null);
               break;
            case "RETWE_REQUEST_TEASER":
               _loc6_ = new RoomWidgetFurniToWidgetMessage("RWFWM_MESSAGE_REQUEST_TEASER",_loc10_,_loc11_,param1.roomId);
               processWidgetMessage(null);
               break;
            case "RETWE_REQUEST_ECOTRONBOX":
               _loc6_ = new RoomWidgetFurniToWidgetMessage("RWFWM_MESSAGE_REQUEST_ECOTRONBOX",_loc10_,_loc11_,param1.roomId);
               processWidgetMessage(null);
               break;
            case "RETWE_REQUEST_DIMMER":
               _loc6_ = new RoomWidgetFurniToWidgetMessage("RWFWM_MESSAGE_REQUEST_DIMMER",_loc10_,_loc11_,param1.roomId);
               processWidgetMessage(null);
               break;
            case "RETWE_REQUEST_PLACEHOLDER":
               _loc6_ = new RoomWidgetFurniToWidgetMessage("RWFWM_MESSAGE_REQUEST_PLACEHOLDER",_loc10_,_loc11_,param1.roomId);
               processWidgetMessage(null);
               break;
            case "RERAE_FURNI_CLICK":
            case "RERAE_FURNI_DOUBLE_CLICK":
               handleRoomAdClick(param1);
               break;
            case "RERAE_TOOLTIP_SHOW":
            case "RERAE_TOOLTIP_HIDE":
               handleRoomAdTooltip(param1);
               break;
            case "RETWE_REQUEST_CLOTHING_CHANGE":
               _loc6_ = new RoomWidgetFurniToWidgetMessage("RWFWM_MESSAGE_REQUEST_CLOTHING_CHANGE",_loc10_,_loc11_,param1.roomId);
               processWidgetMessage(null);
               break;
            case "RETWE_REQUEST_PLAYLIST_EDITOR":
               _loc6_ = new RoomWidgetFurniToWidgetMessage("RWFWM_MESSAGE_REQUEST_PLAYLIST_EDITOR",_loc10_,_loc11_,param1.roomId);
               processWidgetMessage(null);
               break;
            case "RETWE_REQUEST_ACHIEVEMENT_RESOLUTION_ENGRAVING":
               _loc6_ = new RoomWidgetFurniToWidgetMessage("RWFWM_WIDGET_MESSAGE_REQUEST_ACHIEVEMENT_RESOLUTION_ENGRAVING",_loc10_,_loc11_,param1.roomId);
               processWidgetMessage(null);
               break;
            case "RETWE_REQUEST_BADGE_DISPLAY_ENGRAVING":
               _loc6_ = new RoomWidgetFurniToWidgetMessage("RWFWM_WIDGET_MESSAGE_REQUEST_BADGE_DISPLAY_ENGRAVING",_loc10_,_loc11_,param1.roomId);
               processWidgetMessage(null);
               break;
            case "RETWE_REQUEST_ACHIEVEMENT_RESOLUTION_FAILED":
               var _loc13_:IRoomObject = _roomEngine.getRoomObject(param1.roomId,param1.objectId,param1.category);
               if(_loc13_ != null)
               {
                  var _loc5_:int = int(null.getModel().getNumber("furniture_owner_id"));
                  var _loc9_:int = _sessionDataManager.userId;
                  _loc6_ = new RoomWidgetFurniToWidgetMessage("RWFWM_WIDGET_MESSAGE_REQUEST_ACHIEVEMENT_RESOLUTION_FAILED",_loc10_,_loc11_,param1.roomId);
                  processWidgetMessage(null);
               }
               break;
            case "RETWE_OPEN_WIDGET":
            case "RETWE_CLOSE_WIDGET":
            case "RETWE_OPEN_FURNI_CONTEXT_MENU":
            case "RETWE_CLOSE_FURNI_CONTEXT_MENU":
            case "RETWE_REMOVE_DIMMER":
            case "ROSM_JUKEBOX_DISPOSE":
            case "RETWE_REQUEST_MANNEQUIN":
            case "ROSM_USE_PRODUCT_FROM_INVENTORY":
            case "ROSM_USE_PRODUCT_FROM_ROOM":
            case "RETWE_REQUEST_BACKGROUND_COLOR":
            case "RETWE_REQUEST_AREA_HIDE":
            case "RETWE_UPDATE_STATE_AREA_HIDE":
            case "RETWE_REQUEST_FRIEND_FURNITURE_ENGRAVING":
            case "RETWE_REQUEST_HIGH_SCORE_DISPLAY":
            case "RETWE_REQUEST_HIDE_HIGH_SCORE_DISPLAY":
            case "RETWE_REQUEST_INTERNAL_LINK":
            case "RETWE_REQUEST_ROOM_LINK":
               processEvent(param1);
         }
      }
      
      private function checkFurniManipulationRights(param1:int, param2:int, param3:int) : Boolean
      {
         return _SafeStr_2166.roomControllerLevel >= 1 || _sessionDataManager.isAnyRoomController || isOwnerOfFurniture(_roomEngine.getRoomObject(param1,param2,param3));
      }
      
      public function roomEngineEventHandler(param1:RoomEngineEvent) : void
      {
         var _loc2_:RoomWidgetUpdateEvent = null;
         switch(param1.type)
         {
            case "REE_NORMAL_MODE":
               _loc2_ = new RoomWidgetRoomEngineUpdateEvent("RWREUE_NORMAL_MODE",param1.roomId);
               break;
            case "REE_GAME_MODE":
               _loc2_ = new RoomWidgetRoomEngineUpdateEvent("RWREUE_GAME_MODE",param1.roomId);
         }
         if(_loc2_ != null)
         {
            events.dispatchEvent(_loc2_);
         }
      }
      
      public function createRoomView(param1:int) : void
      {
         var _loc15_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc3_:Rectangle = _SafeStr_6741.roomViewRect;
         var _loc16_:int = _loc3_.width;
         var _loc22_:int = _loc3_.height;
         var _loc7_:int = _SafeStr_2166.isGameSession ? 32 : 64;
         if(_SafeStr_6940.indexOf(param1) >= 0)
         {
            return;
         }
         if(_SafeStr_2166 == null || _windowManager == null || _roomEngine == null)
         {
            return;
         }
         var _loc17_:DisplayObject = _roomEngine.createRoomCanvas(_SafeStr_2166.roomId,param1,_loc16_,_loc22_,_loc7_);
         if(_loc17_ == null)
         {
            return;
         }
         var _loc18_:RoomGeometry = _roomEngine.getRoomCanvasGeometry(_SafeStr_2166.roomId,param1) as RoomGeometry;
         if(_loc18_ != null)
         {
            _loc15_ = _roomEngine.getRoomNumberValue(_SafeStr_2166.roomId,"room_min_x");
            _loc5_ = _roomEngine.getRoomNumberValue(_SafeStr_2166.roomId,"room_max_x");
            _loc14_ = _roomEngine.getRoomNumberValue(_SafeStr_2166.roomId,"room_min_y");
            _loc4_ = _roomEngine.getRoomNumberValue(_SafeStr_2166.roomId,"room_max_y");
            _loc13_ = (_loc15_ + _loc5_) / 2;
            _loc10_ = (_loc14_ + _loc4_) / 2;
            _loc8_ = 20;
            _loc13_ += _loc8_ - 1;
            _loc10_ += _loc8_ - 1;
            _loc11_ = Math.sqrt(_loc8_ * _loc8_ + _loc8_ * _loc8_) * Math.tan(0.16666666666666666 * 3.141592653589793);
            _loc18_.location = new Vector3d(_loc13_,_loc10_,_loc11_);
         }
         var _loc20_:XmlAsset = _assets.getAssetByName("room_view_container_xml") as XmlAsset;
         if(_loc20_ == null)
         {
            return;
         }
         var _loc9_:_SafeCls_5986 = _windowManager.buildFromXML(_loc20_.content as XML) as _SafeCls_5986;
         if(_loc9_ == null)
         {
            return;
         }
         _loc9_.width = _loc16_;
         _loc9_.height = _loc22_;
         _SafeStr_6668 = _loc9_.findChildByName("room_canvas_wrapper") as _SafeCls_6051;
         if(_SafeStr_6668 == null)
         {
            return;
         }
         _SafeStr_6668.setDisplayObject(_loc17_);
         if(_SafeStr_2166.isGameSession)
         {
            _loc17_.addEventListener("click",mouseEventHandler);
         }
         checkAndEnableMouseZoomEvent(_loc17_);
         _SafeStr_6668.addEventListener("WME_CLICK",canvasMouseHandler);
         _SafeStr_6668.addEventListener("WME_DOUBLE_CLICK",canvasMouseHandler);
         _SafeStr_6668.addEventListener("WME_MOVE",canvasMouseHandler);
         _SafeStr_6668.addEventListener("WME_DOWN",canvasMouseHandler);
         _SafeStr_6668.addEventListener("WME_UP",canvasMouseHandler);
         _SafeStr_6668.addEventListener("WME_UP_OUTSIDE",canvasMouseHandler);
         _SafeStr_6668.addEventListener("WE_RESIZED",onRoomViewResized);
         var _loc19_:Sprite = new Sprite();
         _loc19_.mouseEnabled = false;
         _loc19_.blendMode = "multiply";
         var _loc21_:_SafeCls_6051 = _loc9_.findChildByName("colorizer_wrapper") as _SafeCls_6051;
         if(_loc21_ == null)
         {
            return;
         }
         _loc21_.setDisplayObject(_loc19_);
         _loc21_.addEventListener("WE_RESIZED",resizeColorizer);
         var _loc2_:Sprite = new Sprite();
         _loc2_.mouseEnabled = false;
         var _loc12_:_SafeCls_6051 = _loc9_.findChildByName("background_wrapper") as _SafeCls_6051;
         if(_loc12_ == null)
         {
            return;
         }
         _loc12_.setDisplayObject(_loc2_);
         _loc12_.addEventListener("WE_RESIZED",resizeBackgroundColorizer);
         if(_SafeStr_2166.isSpectatorMode)
         {
            var _loc6_:_SafeCls_5959 = getSpectatorModeVisualization();
            if(_loc6_ != null)
            {
               null.width = _loc9_.width;
               null.height = _loc9_.height;
               _loc9_.addChild(null);
            }
         }
         _SafeStr_6741.addRoomView(_loc9_);
         _SafeStr_6940.push(param1);
      }
      
      public function initCameraLocation(param1:int) : void
      {
         var _loc5_:Vector3d = null;
         var _loc2_:Number = _roomEngine.getRoomNumberValue(_SafeStr_2166.roomId,"camera_init_x");
         var _loc4_:Number = _roomEngine.getRoomNumberValue(_SafeStr_2166.roomId,"camera_init_y");
         var _loc3_:Number = _roomEngine.getRoomNumberValue(_SafeStr_2166.roomId,"camera_init_z");
         if(!isNaN(_loc2_) && !isNaN(_loc4_) && !isNaN(_loc3_))
         {
            _loc5_ = new Vector3d(_loc2_,_loc4_,_loc3_);
            _roomEngine.runUpdate();
            _roomEngine.updateRoomCamera(_SafeStr_2166.roomId,param1,_loc5_,1);
         }
      }
      
      public function enterAfterSpectate() : void
      {
         var _loc2_:_SafeCls_5986 = _SafeStr_6741.getRoomView() as _SafeCls_5986;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc1_:_SafeCls_5959 = _loc2_.findChildByName("spectator_mode_container");
         if(_loc1_ == null)
         {
            return;
         }
         _loc2_.removeChild(_loc1_);
         _loc1_.dispose();
      }
      
      private function checkAndEnableMouseZoomEvent(param1:DisplayObject) : void
      {
         param1.removeEventListener("mouseWheel",mouseWheelHandler);
         if(_sessionDataManager.isPerkAllowed("MOUSE_ZOOM"))
         {
            param1.addEventListener("mouseWheel",mouseWheelHandler);
         }
      }
      
      private function mouseWheelHandler(param1:MouseEvent) : void
      {
         var _loc3_:Point = null;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         if(param1.ctrlKey && !param1.altKey && !param1.shiftKey)
         {
            var _temp_3:* = §§findproperty(_SafeStr_7989);
            _SafeStr_7989 += param1.delta == 0 ? 0 : (param1.delta < 0 ? -20 : 20);
            _loc3_ = new Point();
            _SafeStr_6668.getGlobalPosition(_loc3_);
            _loc2_ = param1.stageX - _loc3_.x;
            _loc4_ = param1.stageY - _loc3_.y;
            _SafeStr_7929 = new Point(_loc2_,_loc4_);
         }
      }
      
      private function resizeColorizer(param1:_SafeCls_5966) : void
      {
         var _loc2_:_SafeCls_6051 = param1.target as _SafeCls_6051;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:Sprite = _loc2_.getDisplayObject() as Sprite;
         if(_loc3_ == null)
         {
            return;
         }
         _loc3_.graphics.clear();
         _loc3_.graphics.beginFill(_roomColor);
         _loc3_.graphics.drawRect(0,0,_loc2_.width,_loc2_.height);
         _loc3_.graphics.endFill();
      }
      
      private function resizeBackgroundColorizer(param1:_SafeCls_5966) : void
      {
         var _loc2_:_SafeCls_6051 = param1.target as _SafeCls_6051;
         if(_loc2_ == null)
         {
            return;
         }
         fillBackgroundColorizer(_loc2_);
      }
      
      private function fillBackgroundColorizer(param1:_SafeCls_6051) : void
      {
         var _loc2_:Sprite = param1.getDisplayObject() as Sprite;
         if(_loc2_ == null)
         {
            return;
         }
         _loc2_.graphics.clear();
         _loc2_.graphics.beginFill(_roomBackgroundColor);
         _loc2_.graphics.drawRect(0,0,param1.width,param1.height);
         _loc2_.graphics.endFill();
      }
      
      public function setRoomViewColor(param1:uint, param2:int) : void
      {
         if(_SafeStr_7692)
         {
            _SafeStr_7692.startTransition(param1,param2,getTimer());
         }
      }
      
      private function updateColor() : void
      {
         if(_SafeStr_7692 && _SafeStr_7692.updateColor(getTimer()))
         {
            _roomColor = _SafeStr_7692.color;
            drawRoomColor();
         }
         if(_SafeStr_7691 && _SafeStr_7691.updateColor(getTimer()))
         {
            _roomBackgroundColor = _SafeStr_7691.color;
            drawRoomBackgroundColor();
         }
      }
      
      private function drawRoomColor() : void
      {
         var _loc2_:_SafeCls_5986 = _SafeStr_6741.getRoomView() as _SafeCls_5986;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:_SafeCls_6051 = _loc2_.getChildByName("colorizer_wrapper") as _SafeCls_6051;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc1_:Sprite = _loc3_.getDisplayObject() as Sprite;
         if(_loc1_ == null)
         {
            return;
         }
         _loc1_.graphics.clear();
         _loc1_.graphics.beginFill(_roomColor);
         _loc1_.graphics.drawRect(0,0,_loc3_.width,_loc3_.height);
         _loc1_.graphics.endFill();
      }
      
      public function setRoomBackgroundColor(param1:int, param2:int, param3:int) : void
      {
         if(_SafeStr_7691)
         {
            _SafeStr_7691.startTransition(ColorConverter.hslToRGB(((param1 & 0xFF) << 16) + ((param2 & 0xFF) << 8) + (param3 & 0xFF)),param3,getTimer());
         }
      }
      
      private function drawRoomBackgroundColor() : void
      {
         var _loc1_:_SafeCls_5986 = _SafeStr_6741.getRoomView() as _SafeCls_5986;
         if(_loc1_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_6051 = _loc1_.getChildByName("background_wrapper") as _SafeCls_6051;
         if(_loc2_ == null)
         {
            return;
         }
         if(roomBackgroundColor == 0)
         {
            _loc2_.visible = false;
         }
         else
         {
            _loc2_.visible = true;
            fillBackgroundColorizer(_loc2_);
         }
      }
      
      public function getFirstCanvasId() : int
      {
         if(_SafeStr_6940 != null)
         {
            if(_SafeStr_6940.length > 0)
            {
               return _SafeStr_6940[0];
            }
         }
         return 0;
      }
      
      public function getRoomViewRect() : Rectangle
      {
         if(!_SafeStr_6741)
         {
            return null;
         }
         return _SafeStr_6741.roomViewRect;
      }
      
      public function addListenerToStage(param1:String, param2:Function) : void
      {
         if(!_SafeStr_6668 || !_SafeStr_6668.getDisplayObject() || !_SafeStr_6668.getDisplayObject().stage)
         {
            return;
         }
         _SafeStr_6668.getDisplayObject().stage.addEventListener(param1,param2,false,0,true);
      }
      
      public function removeListenerFromStage(param1:String, param2:Function) : void
      {
         if(!_SafeStr_6668 || !_SafeStr_6668.getDisplayObject() || !_SafeStr_6668.getDisplayObject().stage)
         {
            return;
         }
         _SafeStr_6668.getDisplayObject().stage.removeEventListener(param1,param2);
      }
      
      public function canvasMouseHandler(param1:_SafeCls_5966) : void
      {
         var _loc5_:Point = null;
         var _loc3_:int = 0;
         var _loc7_:int = 0;
         var _loc6_:Point = null;
         if(_roomEngine == null || _SafeStr_2166 == null)
         {
            return;
         }
         var _loc4_:WindowMouseEvent = param1 as WindowMouseEvent;
         if(_loc4_ == null)
         {
            return;
         }
         var _loc8_:String = "";
         switch(_loc4_.type)
         {
            case "WME_CLICK":
               _loc8_ = "click";
               break;
            case "WME_DOUBLE_CLICK":
               _loc8_ = "doubleClick";
               break;
            case "WME_DOWN":
               _loc8_ = "mouseDown";
               break;
            case "WME_UP":
            case "WME_UP_OUTSIDE":
               _loc8_ = "mouseUp";
               break;
            case "WME_MOVE":
               _loc8_ = "mouseMove";
               break;
            default:
               return;
         }
         var _loc2_:_SafeCls_6051 = _loc4_.target as _SafeCls_6051;
         if(_loc2_ == _loc4_.target)
         {
            _loc5_ = new Point();
            _loc2_.getGlobalPosition(_loc5_);
            _loc3_ = _loc4_.stageX - _loc5_.x;
            _loc7_ = _loc4_.stageY - _loc5_.y;
            _roomEngine.setActiveRoom(_SafeStr_2166.roomId);
            _roomEngine.handleRoomCanvasMouseEvent(_SafeStr_6940[0],_loc3_,_loc7_,_loc8_,_loc4_.altKey,_loc4_.ctrlKey,_loc4_.shiftKey,_loc4_.buttonDown);
         }
         if(_loc8_ == "mouseMove" && _SafeStr_6832 != null)
         {
            _loc6_ = new Point(_loc4_.stageX,_loc4_.stageY);
            _loc6_.offset(-_SafeStr_6832.width / 2,15);
            _SafeStr_6832.setGlobalPosition(_loc6_);
         }
      }
      
      private function mouseEventHandler(param1:MouseEvent) : void
      {
         var _loc3_:Point = new Point();
         _SafeStr_6668.getGlobalPosition(_loc3_);
         var _loc2_:int = param1.stageX - _loc3_.x;
         var _loc4_:int = param1.stageY - _loc3_.y;
         _roomEngine.setActiveRoom(_SafeStr_2166.roomId);
         param1.stopImmediatePropagation();
         _roomEngine.handleRoomCanvasMouseEvent(_SafeStr_6940[0],_loc2_,_loc4_,param1.type,param1.altKey,param1.ctrlKey,param1.shiftKey,param1.buttonDown);
      }
      
      private function onRoomViewResized(param1:_SafeCls_5966) : void
      {
         var _loc2_:_SafeCls_5959 = param1.window;
         _SafeStr_8834 = _loc2_.rectangle;
         _roomEngine.modifyRoomCanvas(_SafeStr_2166.roomId,_SafeStr_6940[0],_loc2_.width,_loc2_.height);
         if(_SafeStr_7255 == null)
         {
            _SafeStr_7255 = new Timer(1000,1);
            _SafeStr_7255.addEventListener("timer",onResizeTimerEvent);
         }
         else
         {
            _SafeStr_7255.reset();
         }
         _SafeStr_7255.start();
      }
      
      private function onResizeTimerEvent(param1:TimerEvent) : void
      {
         events.dispatchEvent(new RoomWidgetRoomViewUpdateEvent("RWRVUE_ROOM_VIEW_SIZE_CHANGED",_SafeStr_8834));
      }
      
      private function trackZooming(param1:Boolean, param2:Boolean) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(_SafeStr_10235)
         {
            _loc3_ = getTimer();
            _loc4_ = Math.round((_loc3_ - _zoomChangedMillis) / 1000);
            if(_habboTracking != null)
            {
               if(param1)
               {
                  if(param2)
                  {
                     _habboTracking.trackGoogle("zoomEvent","out");
                  }
                  _habboTracking.trackGoogle("zoomEnded","in",_loc4_);
               }
               else
               {
                  if(param2)
                  {
                     _habboTracking.trackGoogle("zoomEvent","in");
                  }
                  _habboTracking.trackGoogle("zoomEnded","out",_loc4_);
               }
            }
            _zoomChangedMillis = _loc3_;
         }
      }
      
      private function onToolbarEvent(param1:HabboToolbarEvent) : void
      {
         if(param1.type == "HTIE_ICON_ZOOM")
         {
            toggleZoom();
         }
      }
      
      private function toggleZoom() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:IRoomGeometry = null;
         if(_SafeStr_2166 != null)
         {
            if((_roomEngine as _SafeCls_54).getBoolean("zoom.enabled"))
            {
               _loc1_ = _roomEngine.getRoomCanvasScale(_roomEngine.activeRoomId);
               _loc2_ = _loc1_ == 1 ? 0.5 : 1;
               _roomEngine.setRoomCanvasScale(_roomEngine.activeRoomId,getFirstCanvasId(),_loc2_);
            }
            else
            {
               _loc3_ = _roomEngine.getRoomCanvasGeometry(_SafeStr_2166.roomId,getFirstCanvasId());
               if(_loc3_ != null)
               {
                  trackZooming(_loc3_.isZoomedIn(),true);
                  _loc3_.performZoom();
               }
            }
         }
      }
      
      public function update() : void
      {
         var _loc6_:Number = NaN;
         var _loc4_:int = 0;
         var _loc2_:IRoomWidgetHandler = null;
         var _loc1_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc5_:Number = NaN;
         if(_updateListeners == null)
         {
            return;
         }
         var _loc3_:int = int(_updateListeners.length);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = _updateListeners[_loc4_] as IRoomWidgetHandler;
            if(_loc2_ != null)
            {
               _loc2_.update();
            }
            _loc4_++;
         }
         if(Math.abs(_SafeStr_7989) > 0.01)
         {
            _loc6_ = _roomEngine.getRoomCanvasScale(_roomEngine.activeRoomId);
            _loc1_ = hibit(_loc6_);
            _loc7_ = (_loc1_ > 1 ? _loc1_ << 1 : 1) / 10;
            _loc5_ = _SafeStr_7989 > 0 ? _loc6_ - _loc7_ : _loc6_ + _loc7_;
            _loc5_ = Math.max(0.5,_loc5_);
            _SafeStr_8792 = true;
            _SafeStr_7989 *= 0.05;
            _roomEngine.setRoomCanvasScale(_SafeStr_2166.roomId,getFirstCanvasId(),_loc5_,_SafeStr_7929,null,false,true);
         }
         else if(_SafeStr_8792)
         {
            _SafeStr_8792 = false;
            _loc6_ = _roomEngine.getRoomCanvasScale(_roomEngine.activeRoomId);
            if(_loc6_ < 0.75)
            {
               _roomEngine.setRoomCanvasScale(_SafeStr_2166.roomId,getFirstCanvasId(),0.5,_SafeStr_7929,null,false,true);
            }
            else
            {
               _roomEngine.setRoomCanvasScale(_SafeStr_2166.roomId,getFirstCanvasId(),Math.round(_loc6_),_SafeStr_7929,null,false,true);
            }
         }
         updateColor();
      }
      
      private function hibit(param1:int) : int
      {
         param1 |= param1 >> 1;
         param1 |= param1 >> 2;
         param1 |= param1 >> 4;
         param1 |= param1 >> 8;
         param1 |= param1 >> 16;
         return param1 - (param1 >> 1);
      }
      
      private function getWindowName(param1:int) : String
      {
         return "Room_Engine_Window_" + param1;
      }
      
      private function createFilter(param1:int, param2:int) : Array
      {
         var _loc3_:BlurFilter = new BlurFilter(2,2);
         return [];
      }
      
      private function getBitmapFilter(param1:int, param2:int) : BitmapFilter
      {
         var _loc9_:BitmapData = new BitmapData(param1,param2);
         _loc9_.perlinNoise(param1,param2,5,Math.random() * 2000000000,true,false);
         var _loc6_:Point = new Point(0,0);
         var _loc3_:Number = param1 / 20;
         var _loc5_:Number = -param1 / 25;
         return new DisplacementMapFilter(_loc9_,_loc6_,1,1,_loc3_,_loc5_,"color",0,0);
      }
      
      private function checkInterrupts() : Boolean
      {
         if(_roomSessionManager != null && _SafeStr_2166 != null && _SafeStr_8765)
         {
            _roomSessionManager.startSession(_SafeStr_2166);
            processEvent(new RoomWidgetLoadingBarUpdateEvent("RWLBUW_HIDE_LOADING_BAR"));
            return true;
         }
         return false;
      }
      
      private function handleRoomAdClick(param1:RoomEngineObjectEvent) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc4_:IRoomObject = _roomEngine.getRoomObject(param1.roomId,param1.objectId,param1.category);
         if(_loc4_ == null)
         {
            return;
         }
         var _loc3_:IRoomObjectModel = _loc4_.getModel() as IRoomObjectModel;
         var _loc2_:String = _loc3_.getString("furniture_ad_url");
         if(_loc2_ == null || _loc2_.indexOf("http") != 0)
         {
            return;
         }
         switch(param1.type)
         {
            case "RERAE_FURNI_CLICK":
               if(_SafeStr_2166.roomControllerLevel >= 1 || _sessionDataManager.isAnyRoomController)
               {
                  return;
               }
               HabboWebTools.openWebPage(_loc2_);
               break;
            case "RERAE_FURNI_DOUBLE_CLICK":
               if(!_SafeStr_2166.roomControllerLevel >= 1 && !_sessionDataManager.isAnyRoomController)
               {
                  return;
               }
               HabboWebTools.openWebPage(_loc2_);
         }
      }
      
      private function handleRoomAdTooltip(param1:RoomEngineObjectEvent) : void
      {
         var _loc3_:IRoomObject = null;
         var _loc4_:* = null;
         var _loc5_:IRoomObjectModel = null;
         var _loc2_:String = null;
         if(param1 == null)
         {
            return;
         }
         switch(param1.type)
         {
            case "RERAE_TOOLTIP_SHOW":
               if(_SafeStr_6832 != null)
               {
                  return;
               }
               _loc3_ = _roomEngine.getRoomObject(param1.roomId,param1.objectId,param1.category);
               if(_loc3_ == null)
               {
                  return;
               }
               _loc4_ = _localization.getLocalization(_loc3_.getType() + ".tooltip","${ads.roomad.tooltip}");
               if(_loc4_ == null)
               {
                  _loc5_ = _loc3_.getModel() as IRoomObjectModel;
                  _loc2_ = _loc5_.getString("furniture_ad_url");
                  if(_loc2_ != null && _loc2_.indexOf("http") == 0)
                  {
                     _loc4_ = _loc2_;
                  }
               }
               if(_loc4_ == null)
               {
                  return;
               }
               _SafeStr_6832 = _windowManager.createWindow("room_ad_tooltip",_loc4_,8,0,32) as IToolTipWindow;
               _SafeStr_6832.setParamFlag(1,false);
               _SafeStr_6832.visible = true;
               _SafeStr_6832.center();
               break;
            case "RERAE_TOOLTIP_HIDE":
               if(_SafeStr_6832 == null)
               {
                  return;
               }
               _SafeStr_6832.dispose();
               _SafeStr_6832 = null;
         }
      }
      
      private function getSpectatorModeVisualization() : _SafeCls_5959
      {
         var _loc2_:XmlAsset = _assets.getAssetByName("spectator_mode_xml") as XmlAsset;
         if(_loc2_ == null)
         {
            return null;
         }
         var _loc1_:_SafeCls_5986 = _windowManager.buildFromXML(_loc2_.content as XML) as _SafeCls_5986;
         if(_loc1_ == null)
         {
            return null;
         }
         setBitmap(_loc1_.findChildByName("top_left"),"spec_top_left_png");
         setBitmap(_loc1_.findChildByName("top_middle"),"spec_top_middle_png");
         setBitmap(_loc1_.findChildByName("top_right"),"spec_top_right_png");
         setBitmap(_loc1_.findChildByName("middle_left"),"spec_middle_left_png");
         setBitmap(_loc1_.findChildByName("middle_right"),"spec_middle_right_png");
         setBitmap(_loc1_.findChildByName("bottom_left"),"spec_bottom_left_png");
         setBitmap(_loc1_.findChildByName("bottom_middle"),"spec_bottom_middle_png");
         setBitmap(_loc1_.findChildByName("bottom_right"),"spec_bottom_right_png");
         return _loc1_;
      }
      
      private function setBitmap(param1:_SafeCls_5959, param2:String) : void
      {
         var _loc4_:_SafeCls_6139 = param1 as _SafeCls_6139;
         if(_loc4_ == null || _assets == null)
         {
            return;
         }
         var _loc5_:BitmapDataAsset = _assets.getAssetByName(param2) as BitmapDataAsset;
         if(_loc5_ == null)
         {
            return;
         }
         var _loc3_:BitmapData = _loc5_.content as BitmapData;
         if(_loc3_ == null)
         {
            return;
         }
         _loc4_.bitmap = _loc3_.clone();
      }
      
      public function initializeWidget(param1:String, param2:int = 0) : void
      {
         var _loc3_:IRoomWidget = _SafeStr_6557[param1];
         if(_loc3_ == null)
         {
            _SafeCls_48.log("Tried to initialize an unknown widget " + param1);
            return;
         }
         _loc3_.initialize(param2);
      }
      
      public function getWidgetState(param1:String) : int
      {
         var _loc2_:IRoomWidget = _SafeStr_6557[param1];
         if(_loc2_ == null)
         {
            _SafeCls_48.log("Requested the state of an unknown widget " + param1);
            return -1;
         }
         return _loc2_.state;
      }
      
      public function addUpdateListener(param1:IRoomWidgetHandler) : void
      {
         if(_updateListeners == null)
         {
            _updateListeners = [];
         }
         if(_updateListeners.indexOf(param1) == -1)
         {
            _updateListeners.push(param1);
         }
      }
      
      public function removeUpdateListener(param1:IRoomWidgetHandler) : void
      {
         if(_updateListeners == null)
         {
            return;
         }
         var _loc2_:int = int(_updateListeners.indexOf(param1));
         if(_loc2_ != -1)
         {
            _updateListeners.splice(_loc2_,1);
         }
      }
      
      public function isOwnerOfFurniture(param1:IRoomObject) : Boolean
      {
         var _loc4_:int = sessionDataManager.userId;
         var _loc3_:IRoomObjectModel = param1.getModel();
         if(_loc3_ == null)
         {
            return false;
         }
         var _loc2_:Number = Number(_loc3_.getNumber("furniture_owner_id"));
         return _loc2_ == _loc4_;
      }
      
      public function getFurnitureOwnerId(param1:IRoomObject) : int
      {
         var _loc2_:Number = NaN;
         var _loc3_:IRoomObjectModel = param1.getModel();
         if(_loc3_ != null)
         {
            _loc2_ = Number(_loc3_.getNumber("furniture_owner_id"));
            if(!isNaN(_loc2_))
            {
               return _loc2_;
            }
         }
         return -1;
      }
      
      public function isOwnerOfPet(param1:_SafeCls_6113) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         var _loc2_:int = sessionDataManager.userId;
         return _loc2_ == param1.ownerId;
      }
      
      public function showGamePlayerName(param1:int, param2:String, param3:uint, param4:int) : void
      {
         var _loc5_:AvatarInfoWidget = _SafeStr_6557["RWE_AVATAR_INFO"] as AvatarInfoWidget;
         if(!_loc5_)
         {
            return;
         }
         _loc5_.showGamePlayerName(param1,param2,param3,param4);
      }
      
      public function get layoutManager() : _SafeCls_6235
      {
         return _SafeStr_6741;
      }
      
      public function mouseEventPositionHasInputEventWindow(param1:MouseEvent, param2:int) : Boolean
      {
         var _loc3_:Array = new Array(0);
         var _loc4_:Point = new Point(param1.stageX,param1.stageY);
         _windowManager.getDesktop(param2).groupParameterFilteredChildrenUnderPoint(_loc4_,_loc3_,1);
         return _loc3_.length > 1;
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
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_258 = "_-Tp"
 * @identifier _SafeCls_784 = "_-y4"
 * @identifier _SafeCls_1746 = "_-XI"
 * @identifier _SafeCls_1803 = "_-5"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4296 = "_-I2g"
 * @identifier _SafeCls_4299 = "_-k1A"
 * @identifier _SafeCls_4300 = "_-d1Z"
 * @identifier _SafeCls_4301 = "_-82z"
 * @identifier _SafeCls_4303 = "_-K2G"
 * @identifier _SafeCls_4304 = "_-SA"
 * @identifier _SafeCls_4305 = "_-X1i"
 * @identifier _SafeCls_4308 = "_-l1r"
 * @identifier _SafeCls_4383 = "_-929"
 * @identifier _SafeCls_4384 = "_-z1L"
 * @identifier _SafeCls_4501 = "_-b1J"
 * @identifier _SafeCls_4726 = "_-sv"
 * @identifier _SafeCls_4770 = "_-51W"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6051 = "_-dD"
 * @identifier _SafeCls_6113 = "_-62m"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6187 = "_-3t"
 * @identifier _SafeCls_6188 = "_-RW"
 * @identifier _SafeCls_6189 = "_-v1r"
 * @identifier _SafeCls_6199 = "_-p1u"
 * @identifier _SafeCls_6203 = "_-C2G"
 * @identifier _SafeCls_6206 = "_-Zh"
 * @identifier _SafeCls_6219 = "_-q"
 * @identifier _SafeCls_6235 = "_-u1P"
 * @identifier _SafeCls_6269 = "_-V1Z"
 * @identifier _SafeCls_6271 = "_-91c"
 * @identifier _SafeCls_6276 = "_-22q"
 * @identifier _SafePkg_259 = "_-Yt"
 * @identifier _SafePkg_1689 = "_-ge"
 * @identifier _SafeStr_2128 = "_-125"
 * @identifier _SafeStr_2139 = "_-2R"
 * @identifier _SafeStr_2166 = "_-Sd"
 * @identifier _SafeStr_6557 = "_-hV"
 * @identifier _SafeStr_6668 = "_-91r"
 * @identifier _SafeStr_6741 = "_-o1W"
 * @identifier _SafeStr_6832 = "_-D1p"
 * @identifier _SafeStr_6940 = "_-D1F"
 * @identifier _SafeStr_7255 = "_-M"
 * @identifier _SafeStr_7404 = "_-U1n"
 * @identifier _SafeStr_7589 = "_-LZ"
 * @identifier _SafeStr_7691 = "_-eR"
 * @identifier _SafeStr_7692 = "_-e15"
 * @identifier _SafeStr_7814 = "_-L2"
 * @identifier _SafeStr_7929 = "_-pp"
 * @identifier _SafeStr_7989 = "_-91d"
 * @identifier _SafeStr_8001 = "_-oZ"
 * @identifier _SafeStr_8010 = "_-q1g"
 * @identifier _SafeStr_8058 = "_-wq"
 * @identifier _SafeStr_8119 = "_-7H"
 * @identifier _SafeStr_8765 = "_-M2r"
 * @identifier _SafeStr_8792 = "_-O2C"
 * @identifier _SafeStr_8834 = "_-Rq"
 * @identifier _SafeStr_10235 = "_-t14"
 */
