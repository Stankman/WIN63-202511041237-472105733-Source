package com.sulake.habbo.navigator.transitional
{
   import _SafePkg_174._SafeCls_1994;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime.IID;
   import com.sulake.core.runtime.IUnknown;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.help.IHabboHelp;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.navigator.GuestRoomDoorbell;
   import com.sulake.habbo.navigator.GuestRoomPasswordInput;
   import com.sulake.habbo.navigator.HabboNavigator;
   import com.sulake.habbo.navigator.HabboNewNavigator;
   import com.sulake.habbo.navigator._SafeCls_4297;
   import com.sulake.habbo.navigator.domain.NavigatorData;
   import com.sulake.habbo.navigator.domain.Tabs;
   import com.sulake.habbo.navigator.inroom.RoomEventInfoCtrl;
   import com.sulake.habbo.navigator.inroom.RoomEventViewCtrl;
   import com.sulake.habbo.navigator.inroom.RoomInfoViewCtrl;
   import com.sulake.habbo.navigator.mainview.ITransitionalMainViewCtrl;
   import com.sulake.habbo.navigator.mainview.OfficialRoomEntryManager;
   import com.sulake.habbo.navigator.roomsettings.EnforceCategoryCtrl;
   import com.sulake.habbo.navigator.roomsettings.RoomCreateViewCtrl;
   import com.sulake.habbo.navigator.roomsettings.RoomFilterCtrl;
   import com.sulake.habbo.navigator.roomsettings.RoomSettingsCtrl;
   import com.sulake.habbo.session.IRoomSessionManager;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.toolbar.IHabboToolbar;
   import com.sulake.habbo.tracking._SafeCls_4304;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.display.BitmapData;
   import flash.events.IEventDispatcher;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   
   public class LegacyNavigator implements _SafeCls_4297
   {
      
      private var _newNavigator:HabboNewNavigator;
      
      private var _SafeStr_6572:HabboNavigator;
      
      private var _SafeStr_10079:FakeMainViewCtrl;
      
      private var _SafeStr_8340:RoomSettingsCtrl;
      
      private var _SafeStr_7149:RoomInfoViewCtrl;
      
      private var _SafeStr_7420:RoomCreateViewCtrl;
      
      private var _passwordInput:GuestRoomPasswordInput;
      
      private var _SafeStr_7010:GuestRoomDoorbell;
      
      private var _officialRoomEntryManager:OfficialRoomEntryManager;
      
      private var _SafeStr_8172:RoomEventViewCtrl;
      
      private var _SafeStr_9141:RoomEventInfoCtrl;
      
      private var _SafeStr_8150:RoomFilterCtrl;
      
      private var _SafeStr_8830:EnforceCategoryCtrl;
      
      public function LegacyNavigator(param1:HabboNewNavigator, param2:HabboNavigator)
      {
         super();
         _newNavigator = param1;
         _SafeStr_6572 = param2;
         _SafeStr_10079 = new FakeMainViewCtrl(_newNavigator,_SafeStr_6572);
         _SafeStr_8340 = new RoomSettingsCtrl(this);
         _SafeStr_7149 = new RoomInfoViewCtrl(this);
         _SafeStr_7420 = new RoomCreateViewCtrl(this);
         _passwordInput = new GuestRoomPasswordInput(this);
         _SafeStr_7010 = new GuestRoomDoorbell(this);
         _officialRoomEntryManager = new OfficialRoomEntryManager(this);
         _SafeStr_8172 = new RoomEventViewCtrl(this);
         _SafeStr_9141 = new RoomEventInfoCtrl(this);
         _SafeStr_8150 = new RoomFilterCtrl(this);
         _SafeStr_8830 = new EnforceCategoryCtrl(this);
      }
      
      public function set oldNavigator(param1:HabboNavigator) : void
      {
         _SafeStr_6572 = param1;
      }
      
      public function get assets() : _SafeCls_55
      {
         return _SafeStr_6572.assets;
      }
      
      public function get windowManager() : _SafeCls_4295
      {
         return _newNavigator.windowManager;
      }
      
      public function get data() : NavigatorData
      {
         return _SafeStr_6572.data;
      }
      
      public function get mainViewCtrl() : ITransitionalMainViewCtrl
      {
         return _SafeStr_10079;
      }
      
      public function get tabs() : Tabs
      {
         return _SafeStr_6572.tabs;
      }
      
      public function get roomInfoViewCtrl() : RoomInfoViewCtrl
      {
         return _SafeStr_7149;
      }
      
      public function get roomCreateViewCtrl() : RoomCreateViewCtrl
      {
         return _SafeStr_7420;
      }
      
      public function get communication() : _SafeCls_59
      {
         return _SafeStr_6572.communication;
      }
      
      public function get roomSettingsCtrl() : RoomSettingsCtrl
      {
         return _SafeStr_8340;
      }
      
      public function get sessionData() : ISessionDataManager
      {
         return _SafeStr_6572.sessionData;
      }
      
      public function get passwordInput() : GuestRoomPasswordInput
      {
         return _SafeStr_6572.passwordInput;
      }
      
      public function get doorbell() : GuestRoomDoorbell
      {
         return _SafeStr_7010;
      }
      
      public function get roomEventViewCtrl() : RoomEventViewCtrl
      {
         return _SafeStr_8172;
      }
      
      public function get localization() : _SafeCls_52
      {
         return _SafeStr_6572.localization;
      }
      
      public function get officialRoomEntryManager() : OfficialRoomEntryManager
      {
         return _SafeStr_6572.officialRoomEntryManager;
      }
      
      public function get toolbar() : IHabboToolbar
      {
         return _SafeStr_6572.toolbar;
      }
      
      public function get habboHelp() : IHabboHelp
      {
         return _SafeStr_6572.habboHelp;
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
         return _SafeStr_6572.roomSessionManager;
      }
      
      public function get enforceCategoryCtrl() : EnforceCategoryCtrl
      {
         return _SafeStr_8830;
      }
      
      public function send(param1:IMessageComposer, param2:Boolean = false) : void
      {
         return _SafeStr_6572.send(param1,param2);
      }
      
      public function getXmlWindow(param1:String, param2:uint = 1) : _SafeCls_5959
      {
         return _SafeStr_6572.getXmlWindow(param1,param2);
      }
      
      public function getText(param1:String) : String
      {
         return _SafeStr_6572.getText(param1);
      }
      
      public function registerParameter(param1:String, param2:String, param3:String) : String
      {
         return _SafeStr_6572.registerParameter(param1,param2,param3);
      }
      
      public function getButton(param1:String, param2:String, param3:Function, param4:int = 0, param5:int = 0, param6:int = 0) : _SafeCls_6139
      {
         return _SafeStr_6572.getButton(param1,param2,param3,param4,param5,param6);
      }
      
      public function refreshButton(param1:_SafeCls_5986, param2:String, param3:Boolean, param4:Function, param5:int, param6:String = null) : void
      {
         return _SafeStr_6572.refreshButton(param1,param2,param3,param4,param5,param6);
      }
      
      public function getButtonImage(param1:String, param2:String = "_png") : BitmapData
      {
         return _SafeStr_6572.getButtonImage(param1,param2);
      }
      
      public function openCatalogClubPage(param1:String) : void
      {
         return _SafeStr_6572.openCatalogClubPage(param1);
      }
      
      public function openCatalogRoomAdsPage() : void
      {
         return _SafeStr_6572.openCatalogRoomAdsPage();
      }
      
      public function showFavouriteRooms() : void
      {
         return _newNavigator.performSearch("favorites");
      }
      
      public function showHistoryRooms() : void
      {
         return _newNavigator.performSearch("history");
      }
      
      public function showFrequentRooms() : void
      {
         return _newNavigator.performSearch("history_freq");
      }
      
      public function get tracking() : _SafeCls_4304
      {
         return _SafeStr_6572.tracking;
      }
      
      public function goToMainView() : void
      {
         _SafeStr_7420.hide();
      }
      
      public function reportRoomFromWeb(param1:String, param2:String = null) : void
      {
         _SafeStr_6572.enterRoomWebRequest(param1,true,param2);
      }
      
      public function goToRoom(param1:int, param2:Boolean, param3:String = "", param4:int = -1, param5:Boolean = false) : void
      {
         _SafeStr_6572.goToRoom(param1,false,param3,param4,param5);
      }
      
      public function isPerkAllowed(param1:String) : Boolean
      {
         return _SafeStr_6572.isPerkAllowed(param1);
      }
      
      public function trackGoogle(param1:String, param2:String, param3:int = -1) : void
      {
         return _SafeStr_6572.trackGoogle(param1,param2,param3);
      }
      
      public function getBoolean(param1:String) : Boolean
      {
         return _SafeStr_6572.getBoolean(param1);
      }
      
      public function getInteger(param1:String, param2:int) : int
      {
         return _SafeStr_6572.getInteger(param1,param2);
      }
      
      public function get events() : IEventDispatcher
      {
         return _newNavigator.events;
      }
      
      public function goToHomeRoom() : Boolean
      {
         _newNavigator.goToHomeRoom();
         return true;
      }
      
      public function performTagSearch(param1:String) : void
      {
         return _newNavigator.performTagSearch(param1);
      }
      
      public function performTextSearch(param1:String) : void
      {
         return _newNavigator.performTextSearch(param1);
      }
      
      public function performGuildBaseSearch() : void
      {
         return _newNavigator.performSearch("groups");
      }
      
      public function performCompetitionRoomsSearch(param1:int, param2:int) : void
      {
         return _newNavigator.performSearch("competition");
      }
      
      public function showOwnRooms() : void
      {
         return _newNavigator.performSearch("myworld_view");
      }
      
      public function goToPrivateRoom(param1:int) : void
      {
         _newNavigator.goToRoom(param1);
      }
      
      public function hasRoomRightsButIsNotOwner(param1:int) : Boolean
      {
         return _SafeStr_6572.hasRoomRightsButIsNotOwner(param1);
      }
      
      public function removeRoomRights(param1:int) : void
      {
         return _SafeStr_6572.removeRoomRights(param1);
      }
      
      public function goToRoomNetwork(param1:int, param2:Boolean) : void
      {
         return goToRoomNetwork(param1,param2);
      }
      
      public function startRoomCreation() : void
      {
         return _newNavigator.createRoom();
      }
      
      public function openNavigator(param1:Point = null) : void
      {
         return _newNavigator.open();
      }
      
      public function closeNavigator() : void
      {
         return _newNavigator.close();
      }
      
      public function get homeRoomId() : int
      {
         return _SafeStr_6572.homeRoomId;
      }
      
      public function get enteredGuestRoomData() : _SafeCls_1994
      {
         return _SafeStr_6572.enteredGuestRoomData;
      }
      
      public function showToolbarHover(param1:Point) : void
      {
      }
      
      public function hideToolbarHover(param1:Boolean) : void
      {
      }
      
      public function toggleRoomInfoVisibility() : void
      {
         if(_SafeStr_7149)
         {
            _SafeStr_7149.toggle();
         }
      }
      
      public function canRateRoom() : Boolean
      {
         return _SafeStr_6572.canRateRoom();
      }
      
      public function queueInterface(param1:IID, param2:Function = null) : IUnknown
      {
         return _newNavigator.queueInterface(param1,param2);
      }
      
      public function release(param1:IID) : uint
      {
         return _newNavigator.release(param1);
      }
      
      public function dispose() : void
      {
         _SafeStr_8340.dispose();
         _SafeStr_7149.dispose();
         _SafeStr_7420.dispose();
         _passwordInput.dispose();
         _SafeStr_7010.dispose();
         _officialRoomEntryManager.dispose();
         _SafeStr_8172.dispose();
         _SafeStr_9141.dispose();
         _SafeStr_8150.dispose();
         _SafeStr_8830 = null;
         _SafeStr_6572 = null;
         _newNavigator = null;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_6572 == null;
      }
      
      public function openCatalogRoomAdsExtendPage(param1:String, param2:String, param3:Date, param4:int) : void
      {
         return _SafeStr_6572.openCatalogRoomAdsExtendPage(param1,param2,param3,param4);
      }
      
      public function getProperty(param1:String, param2:Dictionary = null) : String
      {
         return _SafeStr_6572.getProperty(param1,param2);
      }
      
      public function trackNavigationDataPoint(param1:String, param2:String, param3:String = "", param4:int = 0) : void
      {
         return _SafeStr_6572.trackNavigationDataPoint(param1,param2,param3,param4);
      }
      
      public function isRoomFavorite(param1:int) : Boolean
      {
         return _SafeStr_6572.isRoomFavorite(param1);
      }
      
      public function isRoomHome(param1:int) : Boolean
      {
         return _SafeStr_6572.isRoomHome(param1);
      }
      
      public function get visibleEventCategories() : Array
      {
         return _SafeStr_6572.data.visibleEventCategories;
      }
      
      public function get roomSettingsControl() : RoomSettingsCtrl
      {
         return _SafeStr_6572.roomSettingsCtrl;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_1994 = "_-I17"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4297 = "_-AX"
 * @identifier _SafeCls_4304 = "_-SA"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafePkg_174 = "_-y1E"
 * @identifier _SafeStr_6572 = "_-Mj"
 * @identifier _SafeStr_7010 = "_-Oh"
 * @identifier _SafeStr_7149 = "_-CU"
 * @identifier _SafeStr_7420 = "_-hM"
 * @identifier _SafeStr_8150 = "_-Y1U"
 * @identifier _SafeStr_8172 = "_-J20"
 * @identifier _SafeStr_8340 = "_-b1P"
 * @identifier _SafeStr_8830 = "_-51D"
 * @identifier _SafeStr_9141 = "_-GN"
 * @identifier _SafeStr_10079 = "_-ki"
 */
