package com.sulake.habbo.navigator
{
   import _SafePkg_174._SafeCls_1994;
   import _SafePkg_174._SafeCls_1984;
   import _SafePkg_156._SafeCls_530;
   import _SafePkg_156._SafeCls_720;
   import _SafePkg_156._SafeCls_694;
   import _SafePkg_156._SafeCls_155;
   import com.sulake.core.assets.AssetLibraryCollection;
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.core.utils.ErrorReportStorage;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.habbo.avatar._SafeCls_4301;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.help.IHabboHelp;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.navigator.domain.NavigatorData;
   import com.sulake.habbo.navigator.domain.Tabs;
   import com.sulake.habbo.navigator.inroom.*;
   import com.sulake.habbo.navigator.mainview.ITransitionalMainViewCtrl;
   import com.sulake.habbo.navigator.mainview.MainViewCtrl;
   import com.sulake.habbo.navigator.mainview.OfficialRoomEntryManager;
   import com.sulake.habbo.navigator.roomsettings.EnforceCategoryCtrl;
   import com.sulake.habbo.navigator.roomsettings.RoomCreateViewCtrl;
   import com.sulake.habbo.navigator.roomsettings.RoomFilterCtrl;
   import com.sulake.habbo.navigator.roomsettings.RoomSettingsCtrl;
   import com.sulake.habbo.navigator.toolbar.ToolbarHoverCtrl;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.session.IRoomSessionManager;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.session.events.PerksUpdatedEvent;
   import com.sulake.habbo.session.events.RoomSessionEvent;
   import com.sulake.habbo.toolbar.IHabboToolbar;
   import com.sulake.habbo.toolbar.events.HabboToolbarEvent;
   import com.sulake.habbo.tracking._SafeCls_4304;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.iid.IIDAvatarRenderManager;
   import com.sulake.iid.IIDHabboCatalog;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboHelp;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboRoomSessionManager;
   import com.sulake.iid.IIDHabboToolbar;
   import com.sulake.iid.IIDHabboTracking;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDSessionDataManager;
   import flash.display.BitmapData;
   import flash.external.ExternalInterface;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class HabboNavigator extends _SafeCls_54 implements _SafeCls_4296, _SafeCls_4297, ILinkEventTracker
   {
      
      private var _communication:_SafeCls_59;
      
      private var _roomSessionManager:IRoomSessionManager;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _localization:_SafeCls_52;
      
      private var _sessionData:ISessionDataManager;
      
      private var _tracking:_SafeCls_4304;
      
      private var _catalog:IHabboCatalog;
      
      private var _habboHelp:IHabboHelp;
      
      private var _avatarManager:_SafeCls_4301;
      
      private var _SafeStr_6625:MainViewCtrl;
      
      private var _SafeStr_7149:RoomInfoViewCtrl;
      
      private var _SafeStr_7420:RoomCreateViewCtrl;
      
      private var _SafeStr_2158:NavigatorData;
      
      private var _SafeStr_7189:Tabs;
      
      private var _SafeStr_7240:_SafeCls_55;
      
      private var _SafeStr_7793:_SafeCls_5969;
      
      private var _toolbar:IHabboToolbar;
      
      private var _SafeStr_8340:RoomSettingsCtrl;
      
      private var _passwordInput:GuestRoomPasswordInput;
      
      private var _SafeStr_7010:GuestRoomDoorbell;
      
      private var _officialRoomEntryManager:OfficialRoomEntryManager;
      
      private var _SafeStr_8172:RoomEventViewCtrl;
      
      private var _SafeStr_9141:RoomEventInfoCtrl;
      
      private var _SafeStr_8150:RoomFilterCtrl;
      
      private var _SafeStr_7348:ToolbarHoverCtrl;
      
      private var _SafeStr_8830:EnforceCategoryCtrl;
      
      private var _SafeStr_9968:Boolean = true;
      
      private var _webRoomReportedName:String = null;
      
      public function HabboNavigator(param1:_SafeCls_65, param2:uint = 0, param3:_SafeCls_55 = null)
      {
         super(param1,param2,param3);
         _SafeStr_7240 = new AssetLibraryCollection("NavigatorComponent");
         _SafeStr_2158 = new NavigatorData(this);
         _SafeStr_6625 = new MainViewCtrl(this);
         _SafeStr_7149 = new RoomInfoViewCtrl(this);
         _SafeStr_7420 = new RoomCreateViewCtrl(this);
         _passwordInput = new GuestRoomPasswordInput(this);
         _SafeStr_7010 = new GuestRoomDoorbell(this);
         _SafeStr_7189 = new Tabs(this);
         _officialRoomEntryManager = new OfficialRoomEntryManager(this);
         _SafeStr_8172 = new RoomEventViewCtrl(this);
         _SafeStr_9141 = new RoomEventInfoCtrl(this);
         _SafeStr_8150 = new RoomFilterCtrl(this);
         _SafeStr_8830 = new EnforceCategoryCtrl(this);
      }
      
      public function get windowManager() : _SafeCls_4295
      {
         return _windowManager;
      }
      
      public function get data() : NavigatorData
      {
         return _SafeStr_2158;
      }
      
      public function get mainViewCtrl() : ITransitionalMainViewCtrl
      {
         return _SafeStr_6625;
      }
      
      public function get tabs() : Tabs
      {
         return _SafeStr_7189;
      }
      
      public function get roomInfoViewCtrl() : RoomInfoViewCtrl
      {
         return _SafeStr_7149;
      }
      
      public function get roomCreateViewCtrl() : RoomCreateViewCtrl
      {
         return _SafeStr_7420;
      }
      
      public function get assetLibrary() : _SafeCls_55
      {
         return _SafeStr_7240;
      }
      
      public function get communication() : _SafeCls_59
      {
         return _communication;
      }
      
      public function get roomSettingsCtrl() : RoomSettingsCtrl
      {
         return _SafeStr_8340;
      }
      
      public function get sessionData() : ISessionDataManager
      {
         return _sessionData;
      }
      
      public function get passwordInput() : GuestRoomPasswordInput
      {
         return _passwordInput;
      }
      
      public function get doorbell() : GuestRoomDoorbell
      {
         return _SafeStr_7010;
      }
      
      public function get roomEventViewCtrl() : RoomEventViewCtrl
      {
         return _SafeStr_8172;
      }
      
      public function get officialRoomEntryManager() : OfficialRoomEntryManager
      {
         return _officialRoomEntryManager;
      }
      
      public function get toolbar() : IHabboToolbar
      {
         return _toolbar;
      }
      
      public function get habboHelp() : IHabboHelp
      {
         return _habboHelp;
      }
      
      public function get roomEventInfoCtrl() : RoomEventInfoCtrl
      {
         return _SafeStr_9141;
      }
      
      public function get roomFilterCtrl() : RoomFilterCtrl
      {
         return _SafeStr_8150;
      }
      
      public function get roomSessionManager() : IRoomSessionManager
      {
         return _roomSessionManager;
      }
      
      public function get enforceCategoryCtrl() : EnforceCategoryCtrl
      {
         return _SafeStr_8830;
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_59):void
         {
            _communication = param1;
         }),new ComponentDependency(new IIDHabboRoomSessionManager(),function(param1:IRoomSessionManager):void
         {
            _roomSessionManager = param1;
         }),new ComponentDependency(new IIDHabboToolbar(),function(param1:IHabboToolbar):void
         {
            _toolbar = param1;
         },false,[{
            "type":"HTE_TOOLBAR_CLICK",
            "callback":onHabboToolbarEvent
         }]),new ComponentDependency(new IIDHabboCatalog(),function(param1:IHabboCatalog):void
         {
            _catalog = param1;
         },false),new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionData = param1;
         },true,[{
            "type":"PUE_perks_updated",
            "callback":onPerksUpdated
         }]),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_52):void
         {
            _localization = param1;
         }),new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_4295):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDHabboTracking(),function(param1:_SafeCls_4304):void
         {
            _tracking = param1;
         }),new ComponentDependency(new IIDAvatarRenderManager(),function(param1:_SafeCls_4301):void
         {
            _avatarManager = param1;
         }),new ComponentDependency(new IIDHabboHelp(),function(param1:IHabboHelp):void
         {
            _habboHelp = param1;
         },false),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_52):void
         {
            _localization = param1;
         }),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_52):void
         {
            _localization = param1;
         })]);
      }
      
      override protected function initComponent() : void
      {
         _SafeStr_7793 = new _SafeCls_5969(this);
         _roomSessionManager.events.addEventListener("RSE_CREATED",onRoomSessionCreatedEvent);
         if(!_sessionData.isPerkAllowed("NAVIGATOR_PHASE_TWO_2014"))
         {
            context.addLinkEventTracker(this);
         }
         var _loc1_:String = getProperty("navigator.default_tab");
         if(getInteger("new.identity",0) > 0)
         {
            _loc1_ = getProperty("new.identity.navigator.default_tab");
         }
         tabs.setSelectedTab(Tabs.tabIdFromName(_loc1_,2));
         _SafeStr_8340 = new RoomSettingsCtrl(this);
         if(ExternalInterface.available)
         {
            ExternalInterface.addCallback("openroom",enterRoomWebRequest);
         }
      }
      
      public function enterRoomWebRequest(param1:String, param2:Boolean = false, param3:String = null) : void
      {
         _SafeStr_9968 = param2;
         _webRoomReportedName = param3;
         send(new _SafeCls_155(param1));
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_SafeStr_6625)
         {
            _SafeStr_6625.dispose();
            _SafeStr_6625 = null;
         }
         if(_roomSessionManager != null)
         {
            _roomSessionManager.events.removeEventListener("RSE_CREATED",onRoomSessionCreatedEvent);
         }
         context.removeLinkEventTracker(this);
         if(_toolbar != null && _toolbar.events != null)
         {
            _toolbar.events.removeEventListener("HTE_TOOLBAR_CLICK",onHabboToolbarEvent);
         }
         if(_SafeStr_7149)
         {
            _SafeStr_7149.dispose();
            _SafeStr_7149 = null;
         }
         if(_SafeStr_8150)
         {
            _SafeStr_8150.dispose();
            _SafeStr_8150 = null;
         }
         if(_SafeStr_7420)
         {
            _SafeStr_7420.dispose();
            _SafeStr_7420 = null;
         }
         if(_officialRoomEntryManager)
         {
            _officialRoomEntryManager.dispose();
            _officialRoomEntryManager = null;
         }
         if(_SafeStr_8172)
         {
            _SafeStr_8172.dispose();
            _SafeStr_8172 = null;
         }
         if(_SafeStr_8340)
         {
            _SafeStr_8340.dispose();
            _SafeStr_8340 = null;
         }
         if(_SafeStr_7348)
         {
            _SafeStr_7348.dispose();
            _SafeStr_7348 = null;
         }
         super.dispose();
      }
      
      public function startRoomCreation() : void
      {
         _SafeStr_7420.show();
      }
      
      public function goToPrivateRoom(param1:int) : void
      {
         send(new _SafeCls_720(param1,false,true));
      }
      
      public function removeRoomRights(param1:int) : void
      {
         send(new _SafeCls_694(param1));
      }
      
      public function hasRoomRightsButIsNotOwner(param1:int) : Boolean
      {
         if(_roomSessionManager)
         {
            var _loc2_:IRoomSession = _roomSessionManager.getSession(param1);
            return null.roomControllerLevel == 1 && !null.isRoomOwner;
         }
         return false;
      }
      
      public function goToRoomNetwork(param1:int, param2:Boolean) : void
      {
         var _loc3_:int = 0;
         if(_roomSessionManager)
         {
            _SafeStr_7149.close();
            _loc3_ = 0;
            if(param2 && _SafeStr_2158.homeRoomId > 0)
            {
               _loc3_ = _SafeStr_2158.homeRoomId;
            }
            _roomSessionManager.gotoRoomNetwork(param1,_loc3_);
         }
      }
      
      public function goToRoom(param1:int, param2:Boolean, param3:String = "", param4:int = -1, param5:Boolean = false) : void
      {
         if(_roomSessionManager)
         {
            _SafeCls_48.log("[HabboNavigator] Go to room: " + param1);
            if(param2)
            {
               _SafeStr_6625.close();
            }
            _roomSessionManager.gotoRoom(param1,param3,"",param5);
            if(tabs.getSelected())
            {
               var _loc6_:int = param4 > -1 ? param4 + 1 : 0;
               switch(tabs.getSelected().id - 1)
               {
                  case 0:
                     trackNavigationDataPoint("Events","go.events",String(param1),0);
                     break;
                  case 1:
                     trackNavigationDataPoint(tabs.getSelected().tabPageDecorator.filterCategory,"go.rooms",String(param1),0);
                     break;
                  case 2:
                     trackNavigationDataPoint(tabs.getSelected().tabPageDecorator.filterCategory,"go.me",String(param1),0);
                     break;
                  case 3:
                     trackNavigationDataPoint(tabs.getSelected().tabPageDecorator.filterCategory,"go.official",String(param1),0);
                     break;
                  case 4:
                     trackNavigationDataPoint("Search","go.search",String(param1),0);
               }
            }
         }
         else
         {
            _SafeCls_48.log("[HabboNavigator] Room Session Manager is not initialized. Can not enter: " + param1);
         }
      }
      
      public function goToHomeRoom() : Boolean
      {
         if(this._SafeStr_2158.homeRoomId < 1)
         {
            _SafeCls_48.log("No home room set while attempting to go to home room");
            return false;
         }
         this.goToRoom(this._SafeStr_2158.homeRoomId,true);
         return true;
      }
      
      public function send(param1:IMessageComposer, param2:Boolean = false) : void
      {
         _communication.connection.send(param1);
      }
      
      public function getXmlWindow(param1:String, param2:uint = 1) : _SafeCls_5959
      {
         var _loc5_:IAsset = null;
         var _loc3_:XmlAsset = null;
         var _loc4_:_SafeCls_5959 = null;
         try
         {
            _loc5_ = assets.getAssetByName(param1 + "_xml");
            _loc3_ = XmlAsset(_loc5_);
            _loc4_ = _windowManager.buildFromXML(XML(_loc3_.content),param2);
         }
         catch(e:Error)
         {
            ErrorReportStorage.addDebugData("HabboNavigator","Failed to build window " + param1 + "_xml, " + _loc5_ + ", " + _windowManager + "!");
            throw e;
         }
         return _loc4_;
      }
      
      public function getText(param1:String) : String
      {
         var _loc2_:* = _localization.getLocalization(param1);
         if(_loc2_ == null || _loc2_ == "")
         {
            _loc2_ = param1;
         }
         return _loc2_;
      }
      
      public function registerParameter(param1:String, param2:String, param3:String) : String
      {
         return _localization.registerParameter(param1,param2,param3);
      }
      
      public function getButton(param1:String, param2:String, param3:Function, param4:int = 0, param5:int = 0, param6:int = 0) : _SafeCls_6139
      {
         var _loc8_:BitmapData = getButtonImage(param2);
         var _loc7_:_SafeCls_6139 = _SafeCls_6139(_windowManager.createWindow(param1,"",21,0,1 | 0x10,new Rectangle(param4,param5,_loc8_.width,_loc8_.height),param3,param6));
         _loc7_.bitmap = _loc8_;
         _loc7_.disposesBitmap = false;
         return _loc7_;
      }
      
      public function refreshButton(param1:_SafeCls_5986, param2:String, param3:Boolean, param4:Function, param5:int, param6:String = null) : void
      {
         if(!param6)
         {
            param6 = param2;
         }
         var _loc7_:_SafeCls_6139 = param1.findChildByName(param2) as _SafeCls_6139;
         if(!_loc7_)
         {
            _SafeCls_48.log("Could not locate button in navigator: " + param2);
         }
         if(!param3)
         {
            _loc7_.visible = false;
         }
         else
         {
            prepareButton(_loc7_,param6,param4,param5);
            _loc7_.visible = true;
         }
      }
      
      private function prepareButton(param1:_SafeCls_6139, param2:String, param3:Function, param4:int) : void
      {
         param1.id = param4;
         param1.procedure = param3;
         if(param1.bitmap != null)
         {
            return;
         }
         param1.bitmap = getButtonImage(param2);
         param1.disposesBitmap = false;
         param1.width = param1.bitmap.width;
         param1.height = param1.bitmap.height;
      }
      
      public function getButtonImage(param1:String, param2:String = "_png") : BitmapData
      {
         var _loc4_:String = param1 + param2;
         var _loc7_:IAsset = assets.getAssetByName(_loc4_);
         var _loc5_:BitmapDataAsset = BitmapDataAsset(_loc7_);
         return BitmapData(_loc5_.content);
      }
      
      private function onRoomSessionCreatedEvent(param1:RoomSessionEvent) : void
      {
         if(_roomSessionManager && _SafeStr_7149)
         {
            _SafeStr_7149.close();
         }
      }
      
      public function openCatalogClubPage(param1:String) : void
      {
         if(_catalog == null)
         {
            return;
         }
         _catalog.openClubCenter();
      }
      
      public function openCatalogRoomAdsPage() : void
      {
         if(_catalog == null)
         {
            return;
         }
         _catalog.openCatalogPage("room_ad");
      }
      
      public function openCatalogRoomAdsExtendPage(param1:String, param2:String, param3:Date, param4:int) : void
      {
         if(_catalog == null)
         {
            return;
         }
         var _loc5_:String = _SafeStr_2158.enteredGuestRoom.roomName;
         _catalog.openRoomAdCatalogPageInExtendedMode("room_ad",param1,param2,_loc5_,param3,param4);
      }
      
      private function onHabboToolbarEvent(param1:HabboToolbarEvent) : void
      {
         if(param1.type == "HTE_TOOLBAR_CLICK")
         {
            switch(param1.iconId)
            {
               case "HTIE_ICON_ROOMINFO":
                  toggleRoomInfoVisibility();
                  break;
               case "HTIE_ICON_NAVIGATOR_ME_TAB":
                  showOwnRooms();
                  break;
               case "HTIE_ICON_GAMES":
                  if(getBoolean("game.center.enabled"))
                  {
                     closeNavigator();
                  }
                  break;
               case "HTIE_ICON_HOME":
                  goToHomeRoom();
            }
         }
      }
      
      public function toggleRoomInfoVisibility() : void
      {
         if(_SafeStr_7420)
         {
            _SafeStr_7149.toggle();
         }
      }
      
      public function performTagSearch(param1:String) : void
      {
         if(_SafeStr_6625 == null)
         {
            return;
         }
         if(param1.indexOf(" ") != -1)
         {
            param1 = "\"" + param1 + "\"";
         }
         _SafeStr_6625.startSearch(5,9,param1);
         trackNavigationDataPoint("Search","search.tag",param1);
         _SafeStr_6625.mainWindow.activate();
      }
      
      public function performTextSearch(param1:String) : void
      {
         if(_SafeStr_6625 == null)
         {
            return;
         }
         _SafeStr_6625.startSearch(5,8,param1);
         trackNavigationDataPoint("Search","search",param1);
         _SafeStr_6625.mainWindow.activate();
         _SafeStr_6625.searchInput.searchStr.setText(param1);
      }
      
      public function performCompetitionRoomsSearch(param1:int, param2:int) : void
      {
         if(_SafeStr_6625 == null || _SafeStr_2158 != null && _SafeStr_2158.isLoading())
         {
            return;
         }
         _SafeStr_2158.competitionRoomsData = new _SafeCls_1984(null,param1,param2);
         _SafeStr_6625.startSearch(5,15,"");
         _SafeStr_6625.mainWindow.activate();
         _SafeStr_6625.searchInput.searchStr.setText("");
      }
      
      public function performGuildBaseSearch() : void
      {
         if(_SafeStr_6625 == null)
         {
            return;
         }
         _SafeStr_6625.startSearch(5,14,"");
         _SafeStr_6625.mainWindow.activate();
         _SafeStr_6625.searchInput.searchStr.setText("");
      }
      
      public function showOwnRooms() : void
      {
         if(_SafeStr_6625 == null)
         {
            return;
         }
         _SafeStr_6625.startSearch(3,5);
         _SafeStr_7189.getTab(3).tabPageDecorator.tabSelected();
      }
      
      public function showFavouriteRooms() : void
      {
         showMeTab(6);
      }
      
      public function showHistoryRooms() : void
      {
         showMeTab(7);
      }
      
      public function showFrequentRooms() : void
      {
         showMeTab(23);
      }
      
      private function showMeTab(param1:int) : void
      {
         if(_SafeStr_6625 == null)
         {
            return;
         }
         _SafeStr_6625.startSearch(3,param1);
         _SafeStr_7189.getTab(3).tabPageDecorator.setSubSelection(param1);
      }
      
      public function trackNavigationDataPoint(param1:String, param2:String, param3:String = "", param4:int = 0) : void
      {
         if(_tracking)
         {
            _tracking.trackEventLog("Navigation",param1,param2,param3,param4);
         }
      }
      
      public function trackGoogle(param1:String, param2:String, param3:int = -1) : void
      {
         if(_tracking)
         {
            _tracking.trackGoogle(param1,param2,param3);
         }
      }
      
      public function get tracking() : _SafeCls_4304
      {
         return _tracking;
      }
      
      public function openNavigator(param1:Point = null) : void
      {
      }
      
      public function closeNavigator() : void
      {
         _SafeStr_6625.close();
      }
      
      public function goToMainView() : void
      {
         _SafeStr_7420.hide();
         _SafeStr_7149.close();
      }
      
      public function get homeRoomId() : int
      {
         return _SafeStr_2158 ? _SafeStr_2158.homeRoomId : -1;
      }
      
      public function get webRoomReport() : Boolean
      {
         return _SafeStr_9968;
      }
      
      public function get webRoomReportedName() : String
      {
         return _webRoomReportedName;
      }
      
      public function get enteredGuestRoomData() : _SafeCls_1994
      {
         if(_SafeStr_2158)
         {
            return _SafeStr_2158.enteredGuestRoom;
         }
         return null;
      }
      
      public function get localization() : _SafeCls_52
      {
         return _localization;
      }
      
      public function get linkPattern() : String
      {
         return "navigator/";
      }
      
      public function linkReceived(param1:String) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Array = param1.split("/");
         if(_loc2_.length < 2)
         {
            return;
         }
         switch(_loc2_[1])
         {
            case "goto":
               if(_loc2_.length > 2)
               {
                  var _loc4_:* = _loc2_[2];
                  if("home" !== _loc4_)
                  {
                     _loc3_ = int(_loc2_[2]);
                     if(_loc3_ > 0)
                     {
                        goToPrivateRoom(_loc3_);
                        break;
                     }
                     send(new _SafeCls_530(_loc2_[2]));
                     break;
                  }
                  goToHomeRoom();
               }
               break;
            case "search":
               if(_loc2_.length > 2)
               {
                  performTextSearch(_loc2_[2]);
               }
               break;
            case "tag":
               if(_loc2_.length > 2)
               {
                  performTagSearch(_loc2_[2]);
               }
               break;
            case "tab":
               if(_loc2_.length > 2)
               {
                  tabs.setSelectedTab(Tabs.tabIdFromName(_loc2_[2],2));
                  openNavigator(null);
               }
               break;
            case "report":
               if(_loc2_.length > 3)
               {
                  enterRoomWebRequest(_loc2_[2],true,_loc2_[3]);
               }
               break;
            default:
               _SafeCls_48.log("Navigator unknown link-type received: " + _loc2_[1]);
         }
      }
      
      private function onPerksUpdated(param1:PerksUpdatedEvent) : void
      {
         if(!_sessionData.isPerkAllowed("NAVIGATOR_PHASE_TWO_2014"))
         {
            if(_SafeStr_6625 && _SafeStr_6625.isPhaseOneNavigator != isPerkAllowed("NAVIGATOR_PHASE_ONE_2014"))
            {
               _SafeStr_6625.close();
            }
            context.addLinkEventTracker(this);
         }
         else
         {
            context.removeLinkEventTracker(this);
         }
      }
      
      public function showToolbarHover(param1:Point) : void
      {
         if(!_SafeStr_7348)
         {
            _SafeStr_7348 = new ToolbarHoverCtrl(this);
         }
         _SafeStr_7348.show(param1);
      }
      
      public function hideToolbarHover(param1:Boolean) : void
      {
         if(!_SafeStr_7348)
         {
            return;
         }
         if(param1)
         {
            _SafeStr_7348.hideDelayed();
         }
         else
         {
            _SafeStr_7348.hide();
         }
      }
      
      public function isPerkAllowed(param1:String) : Boolean
      {
         if(_sessionData)
         {
            return _sessionData.isPerkAllowed(param1);
         }
         return false;
      }
      
      public function canRateRoom() : Boolean
      {
         if(!data)
         {
            return false;
         }
         return data.canRate;
      }
      
      public function isRoomFavorite(param1:int) : Boolean
      {
         if(!data)
         {
            return false;
         }
         return data.isRoomFavourite(param1);
      }
      
      public function isRoomHome(param1:int) : Boolean
      {
         if(!data)
         {
            return false;
         }
         return data.isRoomHome(param1);
      }
      
      public function get visibleEventCategories() : Array
      {
         if(!data)
         {
            return [];
         }
         return data.visibleEventCategories;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_65 = "_-g1t"
 * @identifier _SafeCls_155 = "_-o1b"
 * @identifier _SafeCls_530 = "_-61d"
 * @identifier _SafeCls_694 = "_-nz"
 * @identifier _SafeCls_720 = "_-cX"
 * @identifier _SafeCls_1984 = "_-ZO"
 * @identifier _SafeCls_1994 = "_-I17"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4296 = "_-I2g"
 * @identifier _SafeCls_4297 = "_-AX"
 * @identifier _SafeCls_4301 = "_-82z"
 * @identifier _SafeCls_4304 = "_-SA"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5969 = "_-J1P"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafePkg_156 = "_-y1G"
 * @identifier _SafePkg_174 = "_-y1E"
 * @identifier _SafeStr_2158 = "_-G1A"
 * @identifier _SafeStr_6625 = "_-n1w"
 * @identifier _SafeStr_7010 = "_-Oh"
 * @identifier _SafeStr_7149 = "_-CU"
 * @identifier _SafeStr_7189 = "_-Yz"
 * @identifier _SafeStr_7240 = "_-825"
 * @identifier _SafeStr_7348 = "_-He"
 * @identifier _SafeStr_7420 = "_-hM"
 * @identifier _SafeStr_7793 = "_-N2Q"
 * @identifier _SafeStr_8150 = "_-Y1U"
 * @identifier _SafeStr_8172 = "_-J20"
 * @identifier _SafeStr_8340 = "_-b1P"
 * @identifier _SafeStr_8830 = "_-51D"
 * @identifier _SafeStr_9141 = "_-GN"
 * @identifier _SafeStr_9968 = "_-t1J"
 */
