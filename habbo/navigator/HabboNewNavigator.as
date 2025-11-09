package com.sulake.habbo.navigator
{
   import _SafePkg_162._SafeCls_1466;
   import _SafePkg_256._SafeCls_255;
   import _SafePkg_256._SafeCls_864;
   import _SafePkg_256._SafeCls_1239;
   import _SafePkg_256._SafeCls_1099;
   import _SafePkg_256._SafeCls_323;
   import _SafePkg_256._SafeCls_1194;
   import _SafePkg_256._SafeCls_1240;
   import _SafePkg_166._SafeCls_286;
   import _SafePkg_166._SafeCls_450;
   import _SafePkg_207._SafeCls_589;
   import _SafePkg_205._SafeCls_2030;
   import _SafePkg_205._SafeCls_2101;
   import _SafePkg_205._SafeCls_6059;
   import _SafePkg_205._SafeCls_1971;
   import _SafePkg_1386._SafeCls_1545;
   import _SafePkg_1386._SafeCls_1842;
   import _SafePkg_1386._SafeCls_1611;
   import _SafePkg_1386._SafeCls_1385;
   import _SafePkg_174._SafeCls_1994;
   import _SafePkg_156._SafeCls_530;
   import _SafePkg_156._SafeCls_720;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.habbo.avatar._SafeCls_4301;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.help.IHabboHelp;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.navigator.cache.NavigatorCache;
   import com.sulake.habbo.navigator.context.ContextContainer;
   import com.sulake.habbo.navigator.context.SearchContext;
   import com.sulake.habbo.navigator.context.SearchContextHistoryManager;
   import com.sulake.habbo.navigator.domain.NavigatorData;
   import com.sulake.habbo.navigator.lift.LiftDataContainer;
   import com.sulake.habbo.navigator.transitional.LegacyNavigator;
   import com.sulake.habbo.navigator.view.NavigatorView;
   import com.sulake.habbo.session.IRoomSessionManager;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.session.events.PerksUpdatedEvent;
   import com.sulake.habbo.toolbar.IHabboToolbar;
   import com.sulake.habbo.toolbar.events.HabboToolbarEvent;
   import com.sulake.habbo.tracking._SafeCls_4304;
   import com.sulake.habbo.utils.Base64;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.iid.IIDAvatarRenderManager;
   import com.sulake.iid.IIDHabboCatalog;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboHelp;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboNavigator;
   import com.sulake.iid.IIDHabboRoomSessionManager;
   import com.sulake.iid.IIDHabboToolbar;
   import com.sulake.iid.IIDHabboTracking;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDSessionDataManager;
   import flash.geom.Point;
   
   public class HabboNewNavigator extends _SafeCls_54 implements IHabboNewNavigator, ILinkEventTracker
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
      
      private var _SafeStr_7793:_SafeCls_6068;
      
      private var _toolbar:IHabboToolbar;
      
      private var _SafeStr_6572:HabboNavigator;
      
      private var _SafeStr_7295:LegacyNavigator;
      
      private var _SafeStr_2186:Boolean = false;
      
      private var _SafeStr_6690:NavigatorView;
      
      private var _SafeStr_7844:ContextContainer;
      
      private var _SafeStr_9277:LiftDataContainer;
      
      private var _SafeStr_8379:SearchContextHistoryManager;
      
      private var _currentResults:_SafeCls_6059;
      
      private var _groupDetails:_SafeCls_58 = new _SafeCls_58();
      
      private var _SafeStr_8369:_SafeCls_58 = new _SafeCls_58();
      
      private var _SafeStr_2828:Vector.<String> = new Vector.<String>(0);
      
      private var _navigatorCache:NavigatorCache;
      
      private var _SafeStr_9045:String = "official_view";
      
      private var _SafeStr_8969:String = "";
      
      private var _SafeStr_9881:String = "";
      
      private var _SafeStr_8983:Boolean = false;
      
      private var _noPushToHistoryDueToNavigation:Boolean = false;
      
      public function HabboNewNavigator(param1:_SafeCls_65, param2:uint = 0, param3:_SafeCls_55 = null)
      {
         super(param1,param2,param3);
         _SafeStr_7295 = new LegacyNavigator(this,_SafeStr_6572);
      }
      
      public static function getEventLogExtraStringFromSearch(param1:String, param2:String) : String
      {
         return param1 + (param2 == "" ? "" : ":" + param2);
      }
      
      public function get windowManager() : _SafeCls_4295
      {
         return _windowManager;
      }
      
      public function get communication() : _SafeCls_59
      {
         return _communication;
      }
      
      public function get sessionData() : ISessionDataManager
      {
         return _sessionData;
      }
      
      public function get roomSessionManager() : IRoomSessionManager
      {
         return _roomSessionManager;
      }
      
      public function get localization() : _SafeCls_52
      {
         return _localization;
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
         }),new ComponentDependency(new IIDHabboNavigator(),function(param1:_SafeCls_4296):void
         {
            _SafeStr_6572 = HabboNavigator(param1);
            if(_SafeStr_7295)
            {
               _SafeStr_7295.oldNavigator = _SafeStr_6572;
            }
         },true)]);
      }
      
      override protected function initComponent() : void
      {
         _SafeStr_7793 = new _SafeCls_6068(this);
         context.addLinkEventTracker(this);
         _SafeStr_6690 = new NavigatorView(this);
         _SafeStr_7844 = new ContextContainer(this);
         _SafeStr_8379 = new SearchContextHistoryManager(this);
         _SafeStr_9277 = new LiftDataContainer(this);
         _navigatorCache = new NavigatorCache();
         _communication.connection.send(new _SafeCls_1194());
         _SafeStr_2186 = true;
      }
      
      private function onHabboToolbarEvent(param1:HabboToolbarEvent) : void
      {
         if(param1.type == "HTE_TOOLBAR_CLICK")
         {
            var _loc2_:* = param1.iconId;
            if("HTIE_ICON_NAVIGATOR" === _loc2_)
            {
               toggle();
            }
         }
      }
      
      public function initialize(param1:_SafeCls_1385) : void
      {
         _SafeStr_7844.initialize(param1);
      }
      
      public function onSearchResult(param1:_SafeCls_6059) : void
      {
         _SafeStr_8983 = false;
         _currentResults = param1;
         extractRoomNamesFromResults(param1.resultSet);
         if(!_noPushToHistoryDueToNavigation)
         {
            _SafeStr_8379.addSearchContextAtCurrentOffset(new SearchContext(param1.searchCodeOriginal,param1.filteringData));
         }
         _navigatorCache.put(param1.searchCodeOriginal + "/" + param1.filteringData,param1);
         _noPushToHistoryDueToNavigation = false;
         if(_SafeStr_6690.visible)
         {
            _SafeStr_6690.onSearchResults(param1,_SafeStr_9881);
         }
      }
      
      private function extractRoomNamesFromResults(param1:_SafeCls_1971) : void
      {
         _SafeStr_8369 = new _SafeCls_58();
         for each(var _loc2_ in param1.blocks)
         {
            for each(var _loc3_ in _loc2_.guestRooms)
            {
               _SafeStr_8369.add(_loc3_.flatId,_loc3_.roomName);
            }
         }
      }
      
      public function get newResultsRendered() : Boolean
      {
         return _SafeStr_8983;
      }
      
      public function set newResultsRendered(param1:Boolean) : void
      {
         _SafeStr_8983 = param1;
      }
      
      public function onLiftedRooms(param1:_SafeCls_1842) : void
      {
         _SafeStr_9277.setLiftedRooms(param1.liftedRooms);
         _SafeStr_6690.refreshLiftedRooms();
      }
      
      public function onPreferences(param1:_SafeCls_1611) : void
      {
         _SafeStr_6690.setInitialWindowDimensions(param1.windowX,param1.windowY,param1.windowHeight,param1.leftPaneHidden,param1.resultsMode);
      }
      
      public function onSavedSearches(param1:_SafeCls_1545) : void
      {
         _SafeStr_7844.savedSearches = param1.savedSearches.concat(new Vector.<_SafeCls_2030>(0));
         _SafeStr_6690.onSavedSearches(_SafeStr_7844.savedSearches);
      }
      
      public function onGroupDetails(param1:_SafeCls_1466) : void
      {
         if(_groupDetails.hasKey(param1.groupId))
         {
            _groupDetails.remove(param1.groupId);
         }
         _groupDetails.add(param1.groupId,param1);
         _SafeStr_6690.onGroupDetailsArrived(param1.groupId);
      }
      
      public function onCollapsedCategories(param1:Vector.<String>) : void
      {
         _SafeStr_2828 = param1.concat();
      }
      
      public function get collapsedCategories() : Vector.<String>
      {
         return _SafeStr_2828;
      }
      
      public function getCachedGroupDetails(param1:int) : _SafeCls_1466
      {
         return _groupDetails.getValue(param1);
      }
      
      public function goBack() : void
      {
         if(_SafeStr_8379.hasPrevious)
         {
            _noPushToHistoryDueToNavigation = true;
            performSearchByContext(_SafeStr_8379.getPreviousSearchContextAndGoBack());
         }
         trackEventLog("browse.back","Results");
      }
      
      public function performLastSearch() : void
      {
         if(_SafeStr_9045 != null && _SafeStr_8969 != null)
         {
            _navigatorCache.removeEntry(_SafeStr_9045 + "/" + _SafeStr_8969);
            performSearch(_SafeStr_9045,_SafeStr_8969);
         }
      }
      
      public function performSearch(param1:String, param2:String = "", param3:String = "") : void
      {
         _SafeStr_6690.isBusy = true;
         _SafeStr_9881 = param3;
         var _loc4_:_SafeCls_6059 = _navigatorCache.getEntry(param1 + "/" + param2);
         if(_loc4_ != null)
         {
            onSearchResult(_loc4_);
         }
         else
         {
            _SafeStr_9045 = param1;
            _SafeStr_8969 = param2;
            _communication.connection.send(new _SafeCls_1099(param1,param2));
            trackEventLog("search","Search",getEventLogExtraStringFromSearch(param1,param2));
         }
         open();
      }
      
      public function performSearchByContext(param1:SearchContext) : void
      {
         performSearch(param1.searchCode,param1.filtering);
      }
      
      public function addSavedSearch(param1:String, param2:String) : void
      {
         if(_currentResults != null)
         {
            _communication.connection.send(new _SafeCls_255(param1,param2));
         }
         trackEventLog("savedsearch.add","SavedSearch",getEventLogExtraStringFromSearch(param1,param2));
         _SafeStr_6690.setLeftPaneVisibility(true);
      }
      
      public function deleteSavedSearch(param1:int) : void
      {
         _communication.connection.send(new _SafeCls_323(param1));
         trackEventLog("savedsearch.delete","SavedSearch");
      }
      
      private function onPerksUpdated(param1:PerksUpdatedEvent) : void
      {
         if(!_sessionData.isPerkAllowed("NAVIGATOR_PHASE_TWO_2014"))
         {
            context.removeLinkEventTracker(this);
            if(_SafeStr_2186)
            {
               _SafeStr_7793.removeLegacyMessageListeners();
               close();
            }
            return;
         }
         if(!_SafeStr_2186)
         {
            initComponent();
         }
         else if(_sessionData.isPerkAllowed("NAVIGATOR_PHASE_TWO_2014"))
         {
            _SafeStr_7793.addMessageListeners();
         }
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
                        _SafeStr_7295.goToPrivateRoom(_loc3_);
                        break;
                     }
                     communication.connection.send(new _SafeCls_530(_loc2_[2]));
                     break;
                  }
                  _SafeStr_7295.goToHomeRoom();
               }
               break;
            case "search":
               if(_loc2_.length > 2)
               {
                  performSearch("hotel_view",_loc2_[2]);
               }
               break;
            case "tag":
               if(_loc2_.length > 2)
               {
                  performSearch("hotel_view",_loc2_[2]);
               }
               break;
            case "tab":
               if(_loc2_.length > 2)
               {
                  performSearch(_loc2_[2]);
               }
               break;
            case "report":
               if(_loc2_.length > 3)
               {
                  _SafeStr_7295.reportRoomFromWeb(_loc2_[2],Base64.decode(_loc2_[3]));
               }
               break;
            default:
               _SafeCls_48.log("Navigator unknown link-type received: " + _loc2_[1]);
         }
      }
      
      public function showOwnRooms() : void
      {
      }
      
      public function showToolbarHover(param1:Point) : void
      {
      }
      
      public function hideToolbarHover(param1:Boolean) : void
      {
      }
      
      public function get isReady() : Boolean
      {
         return _SafeStr_7844 != null && _SafeStr_7844.isReady();
      }
      
      public function get contextContainer() : ContextContainer
      {
         return _SafeStr_7844;
      }
      
      public function get searchContextHistoryManager() : SearchContextHistoryManager
      {
         return _SafeStr_8379;
      }
      
      public function get liftDataContainer() : LiftDataContainer
      {
         return _SafeStr_9277;
      }
      
      public function get currentResults() : _SafeCls_6059
      {
         return _currentResults;
      }
      
      public function goToRoom(param1:int, param2:String = "mainview") : void
      {
         communication.connection.send(new _SafeCls_720(param1,false,true));
         _SafeStr_6690.visible = false;
         var _loc3_:String = _SafeStr_8369.getValue(param1);
         trackEventLog("go",param2,!_loc3_ ? "" : _loc3_,param1);
      }
      
      public function getExtendedProfile(param1:int) : void
      {
         communication.connection.send(new _SafeCls_450(param1));
      }
      
      public function get imageLibraryBaseUrl() : String
      {
         return context.configuration.getProperty("image.library.url");
      }
      
      public function performTagSearch(param1:String) : void
      {
         performSearch("hotel_view","tag:" + param1);
      }
      
      public function createRoom() : void
      {
         _SafeStr_7295.roomCreateViewCtrl.show();
      }
      
      public function open() : void
      {
         if(_SafeStr_6690 == null)
         {
            return;
         }
         if(!_SafeStr_6690.visible)
         {
            _SafeStr_6690.visible = true;
         }
      }
      
      public function close() : void
      {
         if(_SafeStr_6690.visible)
         {
            _SafeStr_6690.visible = false;
         }
      }
      
      public function toggle() : void
      {
         if(_SafeStr_6690 == null)
         {
            return;
         }
         _SafeStr_6690.visible = !_SafeStr_6690.visible;
         if(_SafeStr_6690.visible)
         {
            performLastSearch();
         }
      }
      
      public function get mainWindow() : _SafeCls_6138
      {
         return _SafeStr_6690.mainWindow;
      }
      
      public function refresh() : void
      {
         if(_currentResults)
         {
            _SafeStr_6690.onSearchResults(_currentResults);
         }
      }
      
      public function get legacyNavigator() : _SafeCls_4296
      {
         return _SafeStr_7295;
      }
      
      public function get data() : NavigatorData
      {
         return _SafeStr_7295.data;
      }
      
      public function sendWindowPreferences(param1:int, param2:int, param3:int, param4:int, param5:Boolean, param6:int) : void
      {
         _communication.connection.send(new _SafeCls_589(param1,param2,param3,param4,param5,param6));
      }
      
      public function getGuildInfo(param1:int, param2:Boolean = true) : void
      {
         _communication.connection.send(new _SafeCls_286(param1,param2));
      }
      
      public function sendAddCollapsedCategory(param1:String) : void
      {
         _communication.connection.send(new _SafeCls_864(param1));
      }
      
      public function sendRemoveCollapsedCategory(param1:String) : void
      {
         _communication.connection.send(new _SafeCls_1239(param1));
      }
      
      public function goToHomeRoom() : void
      {
         goToRoom(_SafeStr_7295.data.homeRoomId,"external");
      }
      
      public function trackEventLog(param1:String, param2:String, param3:String = "", param4:int = 0) : void
      {
         if(_tracking)
         {
            _tracking.trackEventLog("NewNavigator",param2,param1,param3,param4);
         }
      }
      
      public function get view() : NavigatorView
      {
         return _SafeStr_6690;
      }
      
      public function toggleSearchCodeViewMode(param1:String, param2:int) : void
      {
         _communication.connection.send(new _SafeCls_1240(param1,param2));
         trackEventLog("browse.toggleviewmode","ViewMode","",param2);
      }
      
      public function get habboHelp() : IHabboHelp
      {
         return _habboHelp;
      }
      
      public function performTextSearch(param1:String) : void
      {
      }
      
      public function performGuildBaseSearch() : void
      {
      }
      
      public function performCompetitionRoomsSearch(param1:int, param2:int) : void
      {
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
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_65 = "_-g1t"
 * @identifier _SafeCls_255 = "_-40"
 * @identifier _SafeCls_286 = "_-62b"
 * @identifier _SafeCls_323 = "_-a16"
 * @identifier _SafeCls_450 = "_-PF"
 * @identifier _SafeCls_530 = "_-61d"
 * @identifier _SafeCls_589 = "_-S1r"
 * @identifier _SafeCls_720 = "_-cX"
 * @identifier _SafeCls_864 = "_-A2R"
 * @identifier _SafeCls_1099 = "_-E23"
 * @identifier _SafeCls_1194 = "_-d1w"
 * @identifier _SafeCls_1239 = "_-C2N"
 * @identifier _SafeCls_1240 = "_-uJ"
 * @identifier _SafeCls_1385 = "_-sT"
 * @identifier _SafeCls_1466 = "_-z1X"
 * @identifier _SafeCls_1545 = "_-41x"
 * @identifier _SafeCls_1611 = "_-J2L"
 * @identifier _SafeCls_1842 = "_-Hu"
 * @identifier _SafeCls_1971 = "_-aF"
 * @identifier _SafeCls_1994 = "_-I17"
 * @identifier _SafeCls_2030 = "_-02L"
 * @identifier _SafeCls_2101 = "_-H1"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4296 = "_-I2g"
 * @identifier _SafeCls_4301 = "_-82z"
 * @identifier _SafeCls_4304 = "_-SA"
 * @identifier _SafeCls_6059 = "_-V1x"
 * @identifier _SafeCls_6068 = "_-1Q"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafePkg_156 = "_-y1G"
 * @identifier _SafePkg_162 = "_-529"
 * @identifier _SafePkg_166 = "_-71J"
 * @identifier _SafePkg_174 = "_-y1E"
 * @identifier _SafePkg_205 = "_-Rx"
 * @identifier _SafePkg_207 = "_-Gy"
 * @identifier _SafePkg_256 = "_-71F"
 * @identifier _SafePkg_1386 = "_-cu"
 * @identifier _SafeStr_2186 = "_-to"
 * @identifier _SafeStr_2828 = "_-M2n"
 * @identifier _SafeStr_6572 = "_-Mj"
 * @identifier _SafeStr_6690 = "_-aw"
 * @identifier _SafeStr_7295 = "_-AN"
 * @identifier _SafeStr_7793 = "_-N2Q"
 * @identifier _SafeStr_7844 = "_-Rw"
 * @identifier _SafeStr_8369 = "_-yX"
 * @identifier _SafeStr_8379 = "_-F2n"
 * @identifier _SafeStr_8969 = "_-91Q"
 * @identifier _SafeStr_8983 = "_-01K"
 * @identifier _SafeStr_9045 = "_-Zw"
 * @identifier _SafeStr_9277 = "_-U1S"
 * @identifier _SafeStr_9881 = "_-A1p"
 */
