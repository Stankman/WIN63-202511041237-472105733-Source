package com.sulake.habbo.navigator.view
{
   import _SafePkg_205._SafeCls_2030;
   import _SafePkg_205._SafeCls_6059;
   import _SafePkg_174._SafeCls_1994;
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IScrollableListWindow;
   import com.sulake.core.window.components.ITabButtonWindow;
   import com.sulake.core.window.components.ITabContextWindow;
   import com.sulake.core.window.components._SafeCls_6057;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.navigator.HabboNewNavigator;
   import com.sulake.habbo.navigator.view.search.SearchView;
   import com.sulake.habbo.navigator.view.search.ViewMode;
   import com.sulake.habbo.navigator.view.search.results.BlockResultsView;
   import com.sulake.habbo.navigator.view.search.results.CategoryElementFactory;
   import com.sulake.habbo.navigator.view.search.results.RoomEntryElementFactory;
   import flash.geom.Rectangle;
   import flash.utils.getTimer;
   
   public class NavigatorView implements _SafeCls_75
   {
      
      private static const POPUP_HIDE_DELAY_MS:uint = 4000;
      
      private static const MAX_WINDOW_WIDTH:int = 578;
      
      private static const STARTING_TAB_POSITION:int = 115;
      
      private static const _SafeStr_10405:int = 7;
      
      private static const _SafeStr_10890:int = 7;
      
      private var _navigator:HabboNewNavigator;
      
      private var _SafeStr_9806:LiftView;
      
      private var _SafeStr_7860:QuickLinksView;
      
      private var _SafeStr_8252:SearchView;
      
      private var _SafeStr_6863:BlockResultsView;
      
      private var _SafeStr_7634:RoomEntryElementFactory;
      
      private var _SafeStr_7923:CategoryElementFactory;
      
      private var _SafeStr_7686:TopViewSelector;
      
      private var _roomInfoPopup:RoomInfoPopup;
      
      private var _SafeStr_10139:_SafeCls_6057;
      
      private var _SafeStr_10148:_SafeCls_6057;
      
      private var _SafeStr_10137:_SafeCls_6057;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_9118:Boolean;
      
      private var _SafeStr_8331:uint = getTimer();
      
      private var _SafeStr_7461:int = -1;
      
      private var _SafeStr_7531:int = -1;
      
      private var _lastWindowWidth:int = -1;
      
      private var _SafeStr_7703:int = -1;
      
      private var _lastLeftPaneHidden:Boolean = false;
      
      private var _waitingForGroupDetails:int = -1;
      
      private var _SafeStr_8497:int = 4000;
      
      private var _SafeStr_10120:Boolean = false;
      
      private var _SafeStr_8043:int;
      
      private var _SafeStr_9361:int;
      
      private var _SafeStr_7056:_SafeCls_5959;
      
      private var _leftPaneMargin:int;
      
      private var roomInfoGlobalRectangle:Rectangle = new Rectangle();
      
      public function NavigatorView(param1:HabboNewNavigator)
      {
         super();
         _navigator = param1;
      }
      
      public function set visible(param1:Boolean) : void
      {
         if(param1 && _navigator.isReady)
         {
            if(_SafeStr_7634 == null)
            {
               _SafeStr_7634 = new RoomEntryElementFactory(_navigator);
            }
            if(_SafeStr_7923 == null)
            {
               _SafeStr_7923 = new CategoryElementFactory(_navigator,_SafeStr_7634);
            }
            createSubViews();
            if(_window == null)
            {
               createMainWindow();
               _navigator.registerUpdateReceiver(this,1000);
               _SafeStr_7860.setQuickLinks(_navigator.contextContainer.savedSearches);
            }
            if(_navigator.currentResults != null)
            {
               this.onSearchResults(_navigator.currentResults);
            }
            else if(!_SafeStr_9118)
            {
               _navigator.performSearch("official_view");
            }
            _window.activate();
         }
         else if(_roomInfoPopup)
         {
            _roomInfoPopup.show(false);
         }
         if(_window)
         {
            _window.visible = param1;
         }
      }
      
      public function get visible() : Boolean
      {
         if(_window)
         {
            return _window.visible;
         }
         return false;
      }
      
      public function setInitialWindowDimensions(param1:int, param2:int, param3:int, param4:Boolean, param5:int) : void
      {
         if(_window)
         {
            setLeftPaneVisibility(!param4);
            _window.x = param1;
            _window.y = param2;
            _window.height = param3;
         }
         else
         {
            _SafeStr_7461 = param1;
            _SafeStr_7531 = param2;
            _SafeStr_7703 = param3;
            _lastLeftPaneHidden = param4;
         }
      }
      
      public function onSavedSearches(param1:Vector.<_SafeCls_2030>) : void
      {
         if(_SafeStr_7860)
         {
            _SafeStr_7860.setQuickLinks(param1);
         }
      }
      
      private function createSubViews() : void
      {
         if(_SafeStr_6863 == null)
         {
            _SafeStr_6863 = new BlockResultsView(_navigator);
            _SafeStr_6863.categoryElementFactory = _SafeStr_7923;
            _SafeStr_7923.blockResultsView = _SafeStr_6863;
         }
         if(_SafeStr_8252 == null)
         {
            _SafeStr_8252 = new SearchView(_navigator);
         }
         if(_SafeStr_7860 == null)
         {
            _SafeStr_7860 = new QuickLinksView(_navigator);
         }
         if(_SafeStr_9806 == null)
         {
         }
         if(_SafeStr_7686 == null)
         {
            _SafeStr_7686 = new TopViewSelector(_navigator);
         }
      }
      
      public function onSearchResults(param1:_SafeCls_6059, param2:String = "") : void
      {
         if(_navigator.newResultsRendered)
         {
            return;
         }
         if(!_SafeStr_7634 || !_SafeStr_6863)
         {
            return;
         }
         _SafeStr_7634.viewMode = ViewMode.getViewMode(param1.searchCodeOriginal);
         _SafeStr_6863.displayCurrentResults();
         if(_navigator.contextContainer.hasContextFor(param1.searchCodeOriginal))
         {
            var _loc3_:int = int(_navigator.contextContainer.getTopLevelSearches().indexOf(param1.searchCodeOriginal));
            _SafeStr_7686.selectTabByIndex(0);
         }
         _window.findChildByName("create_room").procedure = createRoomProcedure;
         _window.findChildByName("random_room_border").visible = false;
         _window.findChildByName("promote_room_border").visible = false;
         if(param1.searchCodeOriginal == "roomads_view" || param1.searchCodeOriginal == "myworld_view")
         {
            _window.findChildByName("promote_room_border").visible = true;
            _window.findChildByName("promote_room").procedure = promoteRoomProcedure;
         }
         else
         {
            _window.findChildByName("random_room_border").visible = true;
            _window.findChildByName("random_room").procedure = randomRoomProcedure;
         }
         _SafeStr_8252.setTextAndSearchModeFromFilter(param1.filteringData,param2);
         _navigator.newResultsRendered = true;
         isBusy = false;
         if(_roomInfoPopup)
         {
            _roomInfoPopup.show(false);
         }
      }
      
      public function currentFilterText() : String
      {
         if(_SafeStr_8252 != null)
         {
            return _SafeStr_8252.currentInput;
         }
         return null;
      }
      
      public function refreshLiftedRooms() : void
      {
         if(_SafeStr_9806)
         {
            _SafeStr_9806.refresh();
         }
      }
      
      public function showRoomInfoBubbleAt(param1:_SafeCls_1994, param2:int, param3:int, param4:Boolean = false) : void
      {
         _SafeStr_10120 = true;
         if(!_window)
         {
            return;
         }
         if(!_roomInfoPopup)
         {
            _roomInfoPopup = new RoomInfoPopup(_navigator);
         }
         if(_roomInfoPopup.visible && !param4)
         {
            _roomInfoPopup.show(false);
         }
         else
         {
            _roomInfoPopup.setData(param1);
            if(param1.habboGroupId != 0 && _navigator.getCachedGroupDetails(param1.habboGroupId) == null)
            {
               _navigator.getGuildInfo(param1.habboGroupId,false);
               _waitingForGroupDetails = param1.habboGroupId;
            }
            _roomInfoPopup.showAt(true,param2,param3);
            _navigator.trackEventLog("browse.openroominfo","Results",param1.roomName,param1.flatId);
            _SafeStr_8497 = 4000;
         }
      }
      
      public function get mainWindow() : _SafeCls_6138
      {
         return _window as _SafeCls_6138;
      }
      
      public function set isBusy(param1:Boolean) : void
      {
         if(_window)
         {
            _window.caption = param1 ? "${navigator.title.is.busy}" : "${navigator.title}";
            _window.findChildByName("search_waiting_for_results_mask").visible = param1;
         }
         _SafeStr_9118 = param1;
      }
      
      public function get isBusy() : Boolean
      {
         return _SafeStr_9118;
      }
      
      private function createMainWindow() : void
      {
         var _loc8_:_SafeCls_5986 = _SafeCls_5986(_navigator.windowManager.buildFromXML(XML(_navigator.assets.getAssetByName("navigator_frame_2_xml").content)));
         IScrollableListWindow(_loc8_.findChildByName("block_results")).autoHideScrollBar = false;
         var _loc10_:_SafeCls_5986 = _SafeCls_5986(_loc8_.findChildByName("navigator_entry_row_container"));
         _SafeStr_7634.rowEntryTemplate = _SafeCls_5986(_loc10_.clone());
         _loc10_.destroy();
         var _loc4_:IItemListWindow = IItemListWindow(_loc8_.findChildByName("navigator_entry_tile_container").clone());
         var _loc5_:_SafeCls_5986 = _SafeCls_5986(_loc4_.getListItemByName("navigator_entry_tile").clone());
         _SafeStr_7634.tileEntryTemplate = _loc5_;
         _loc4_.destroyListItems();
         _SafeStr_7634.tileContainerTemplate = _loc4_;
         IItemListWindow(_loc8_.findChildByName("category_content")).destroyListItems();
         var _loc9_:_SafeCls_5986 = _SafeCls_5986(_loc8_.findChildByName("category_container"));
         _SafeStr_7923.categoryTemplate = _SafeCls_5986(_loc9_.clone());
         IItemListWindow(_loc8_.findChildByName("block_results")).removeListItemAt(0);
         _loc9_.destroy();
         var _loc1_:_SafeCls_5986 = _SafeCls_5986(_loc8_.findChildByName("category_container_collapsed"));
         _SafeStr_7923.collapsedCategoryTemplate = _SafeCls_5986(_loc1_.clone());
         IItemListWindow(_loc8_.findChildByName("block_results")).removeListItemAt(0);
         _loc1_.destroy();
         var _loc6_:_SafeCls_5986 = _SafeCls_5986(_loc8_.findChildByName("no_results_container"));
         _SafeStr_7923.noResultsTemplate = _SafeCls_5986(_loc6_.clone());
         IItemListWindow(_loc8_.findChildByName("block_results")).removeListItemAt(0);
         _loc6_.destroy();
         _SafeStr_6863.itemList = IItemListWindow(_loc8_.findChildByName("block_results"));
         _SafeStr_8252.container = _SafeCls_5986(_loc8_.findChildByName("search_tools"));
         var _loc3_:IRegionWindow = IRegionWindow(_loc8_.findChildByName("quick_link"));
         _loc3_.findChildByName("quick_link_text").caption = "";
         _SafeStr_7860.template = IRegionWindow(_loc3_.clone());
         _SafeStr_7860.itemList = IItemListWindow(_loc8_.findChildByName("quicklinks_list"));
         IItemListWindow(_loc8_.findChildByName("quicklinks_list")).removeListItems();
         _loc3_.destroy();
         var _loc2_:ITabContextWindow = ITabContextWindow(_loc8_.findChildByName("top_view_select_tab_context"));
         var _loc7_:ITabButtonWindow = ITabButtonWindow(_loc2_.getTabItemAt(0).clone());
         _SafeStr_7686.template = _loc7_;
         _SafeStr_7686.tabContext = _loc2_;
         _loc2_.removeTabItem(_loc7_);
         _SafeStr_7686.refresh();
         _SafeStr_10139 = _SafeCls_6057(_loc8_.findChildByName("create_room_border").clone());
         IItemListWindow(_loc8_.findChildByName("left_pane")).removeListItem(_loc8_.findChildByName("create_room_border"));
         _SafeStr_10148 = _SafeCls_6057(_loc8_.findChildByName("promote_room_border").clone());
         IItemListWindow(_loc8_.findChildByName("left_pane")).removeListItem(_loc8_.findChildByName("promote_room_border"));
         _SafeStr_10137 = _SafeCls_6057(_loc8_.findChildByName("random_room_border").clone());
         IItemListWindow(_loc8_.findChildByName("left_pane")).removeListItem(_loc8_.findChildByName("random_room_border"));
         _leftPaneMargin = _loc8_.findChildByName("left_pane").x;
         _loc8_.findChildByName("refreshButton").procedure = refreshSearchResults;
         _loc8_.findChildByName("header_button_close").procedure = headerProcedure;
         _SafeStr_8043 = 7;
         _loc8_.findChildByName("temp_back").procedure = leftPaneShowHideProcedure;
         _SafeStr_7056 = _loc8_.findChildByName("right_pane");
         _SafeStr_9361 = _SafeStr_7056.x;
         _window = _loc8_;
         setLeftPaneVisibility(false);
         if(_SafeStr_7461 == -1 && _SafeStr_7531 == -1)
         {
            _SafeStr_7461 = _window.x;
            _SafeStr_7531 = _window.y;
            _lastWindowWidth = _window.width;
            _SafeStr_7703 = _window.height;
         }
         else
         {
            if(_lastLeftPaneHidden)
            {
               setLeftPaneVisibility(true);
            }
            _window.x = _SafeStr_7461;
            _window.y = _SafeStr_7531;
            _window.height = _SafeStr_7703;
         }
         _SafeStr_8331 = getTimer();
      }
      
      private function refreshSearchResults(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK" && param2.name == "refreshButton")
         {
            _navigator.performLastSearch();
         }
      }
      
      private function headerProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            if(param2.name == "header_button_close")
            {
               visible = false;
            }
         }
      }
      
      private function createRoomProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _navigator.createRoom();
            if(_roomInfoPopup)
            {
               _roomInfoPopup.show(false);
            }
         }
      }
      
      private function promoteRoomProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _navigator.context.createLinkEvent("catalog/open/room_ad");
            if(_roomInfoPopup)
            {
               _roomInfoPopup.show(false);
            }
         }
      }
      
      private function randomRoomProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _navigator.context.createLinkEvent("navigator/goto/random_friending_room");
            if(_roomInfoPopup)
            {
               _roomInfoPopup.show(false);
            }
            visible = false;
         }
      }
      
      private function leftPaneShowHideProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc3_:_SafeCls_5959 = null;
         if(param1.type == "WME_CLICK")
         {
            _loc3_ = _window.findChildByName("left_pane");
            setLeftPaneVisibility(!_loc3_.visible);
            if(_roomInfoPopup)
            {
               _roomInfoPopup.show(false);
            }
         }
      }
      
      public function setLeftPaneVisibility(param1:Boolean) : void
      {
         var _loc3_:int = 0;
         var _loc2_:_SafeCls_5959 = _window.findChildByName("left_pane");
         var _loc5_:int = _SafeStr_9361 - _leftPaneMargin + 7;
         _SafeStr_7056.setParamFlag(0,true);
         _SafeStr_7056.setParamFlag(128,false);
         if(!param1)
         {
            _loc2_.visible = false;
            _SafeStr_7056.x = _SafeStr_8043;
            _window.limits.minWidth = _window.width - _loc5_ + _SafeStr_8043;
            _window.limits.maxWidth = _window.width - _loc5_ + _SafeStr_8043;
            _window.width = _window.width - _loc5_ + _SafeStr_8043;
         }
         else
         {
            _loc2_.visible = true;
            _SafeStr_7056.x = _SafeStr_9361;
            _loc3_ = _window.width + _loc5_ - _SafeStr_8043;
            _window.limits.minWidth = _loc3_ > 578 ? 578 : _loc3_;
            _window.limits.maxWidth = _loc3_ > 578 ? 578 : _loc3_;
            _window.width = _loc3_ > 578 ? 578 : _loc3_;
         }
         _SafeStr_7056.setParamFlag(0,false);
         _SafeStr_7056.setParamFlag(128,true);
         _window.findChildByName("left_hide_container").visible = param1;
         _window.findChildByName("left_show_container").visible = !param1;
         var _loc4_:int = int(param1 ? 115 : 115 - _loc5_ / 2);
         _window.findChildByName("top_view_select_tab_context").x = _loc4_;
      }
      
      private function keepWindowInsideScreenRegion() : void
      {
         _window.x = Math.max(0,_window.x);
         _window.y = Math.max(0,_window.y);
         if(_window.desktop)
         {
            _window.x = Math.min(_window.desktop.width - _window.width,_window.x);
            _window.y = Math.min(_window.desktop.height - _window.height,_window.y);
         }
      }
      
      private function sendWindowPreferences() : void
      {
         _SafeStr_7461 = _window.x;
         _SafeStr_7531 = _window.y;
         _lastWindowWidth = _window.width;
         _SafeStr_7703 = _window.height;
         _lastLeftPaneHidden = _window.findChildByName("left_pane").visible;
         _SafeStr_8331 = getTimer();
         _navigator.sendWindowPreferences(_SafeStr_7461,_SafeStr_7531,_lastWindowWidth,_SafeStr_7703,_lastLeftPaneHidden,0);
         _navigator.trackEventLog("windowsettings","Interface",_window.width + " x " + _window.height);
      }
      
      private function get windowPreferencesChanged() : Boolean
      {
         if(_lastLeftPaneHidden != _window.findChildByName("left_pane").visible)
         {
            return true;
         }
         if(_SafeStr_7461 != _window.x)
         {
            return true;
         }
         if(_SafeStr_7531 != _window.y)
         {
            return true;
         }
         if(_SafeStr_7703 != _window.height)
         {
            return true;
         }
         return false;
      }
      
      public function update(param1:uint) : void
      {
         var _loc2_:uint = uint(getTimer());
         if(windowPreferencesChanged && _loc2_ - _SafeStr_8331 > 5000)
         {
            sendWindowPreferences();
         }
         keepWindowInsideScreenRegion();
         _SafeStr_8497 -= param1;
         if(isRoomInfoBubbleVisible && _SafeStr_8497 < 0)
         {
            _roomInfoPopup.getGlobalRectangle(roomInfoGlobalRectangle);
            if(!roomInfoGlobalRectangle.contains(_window.desktop.mouseX,_window.desktop.mouseY))
            {
               _roomInfoPopup.show(false);
            }
         }
      }
      
      public function dispose() : void
      {
         _navigator.removeUpdateReceiver(this);
      }
      
      public function get disposed() : Boolean
      {
         return false;
      }
      
      public function onGroupDetailsArrived(param1:int) : void
      {
         if(_waitingForGroupDetails == param1)
         {
            _waitingForGroupDetails = -1;
         }
      }
      
      public function get isRoomInfoBubbleVisible() : Boolean
      {
         if(_roomInfoPopup)
         {
            return _roomInfoPopup.visible;
         }
         return false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_1994 = "_-I17"
 * @identifier _SafeCls_2030 = "_-02L"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6057 = "_-P1v"
 * @identifier _SafeCls_6059 = "_-V1x"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafePkg_174 = "_-y1E"
 * @identifier _SafePkg_205 = "_-Rx"
 * @identifier _SafeStr_6863 = "_-Y0"
 * @identifier _SafeStr_7056 = "_-tA"
 * @identifier _SafeStr_7461 = "_-51E"
 * @identifier _SafeStr_7531 = "_-5o"
 * @identifier _SafeStr_7634 = "_-Ex"
 * @identifier _SafeStr_7686 = "_-C1R"
 * @identifier _SafeStr_7703 = "_-w1D"
 * @identifier _SafeStr_7860 = "_-aX"
 * @identifier _SafeStr_7923 = "_-k1"
 * @identifier _SafeStr_8043 = "_-P1S"
 * @identifier _SafeStr_8252 = "_-xu"
 * @identifier _SafeStr_8331 = "_-Bk"
 * @identifier _SafeStr_8497 = "_-lR"
 * @identifier _SafeStr_9118 = "_-Ys"
 * @identifier _SafeStr_9361 = "_-qS"
 * @identifier _SafeStr_9806 = "_-VL"
 * @identifier _SafeStr_10120 = "_-b11"
 * @identifier _SafeStr_10137 = "_-01a"
 * @identifier _SafeStr_10139 = "_-JF"
 * @identifier _SafeStr_10148 = "_-f1R"
 * @identifier _SafeStr_10405 = "_-i1Q"
 * @identifier _SafeStr_10890 = "_-w1c"
 */
