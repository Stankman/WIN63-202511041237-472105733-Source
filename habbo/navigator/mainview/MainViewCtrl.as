package com.sulake.habbo.navigator.mainview
{
   import _SafePkg_174._SafeCls_1984;
   import _SafePkg_156._SafeCls_372;
   import _SafePkg_156._SafeCls_428;
   import _SafePkg_156._SafeCls_822;
   import _SafePkg_156._SafeCls_350;
   import _SafePkg_156._SafeCls_998;
   import _SafePkg_156._SafeCls_562;
   import _SafePkg_156._SafeCls_713;
   import _SafePkg_156._SafeCls_956;
   import _SafePkg_156._SafeCls_1060;
   import _SafePkg_156._SafeCls_824;
   import _SafePkg_156._SafeCls_1066;
   import _SafePkg_156._SafeCls_277;
   import _SafePkg_156._SafeCls_496;
   import _SafePkg_156._SafeCls_727;
   import _SafePkg_156._SafeCls_287;
   import _SafePkg_156._SafeCls_182;
   import _SafePkg_156._SafeCls_1303;
   import _SafePkg_156._SafeCls_614;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils.ErrorReportStorage;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ISelectableWindow;
   import com.sulake.core.window.components.ITabButtonWindow;
   import com.sulake.core.window.components.ITabContextWindow;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.navigator.HabboNavigator;
   import com.sulake.habbo.navigator.IViewCtrl;
   import com.sulake.habbo.navigator.TextSearchInputs;
   import com.sulake.habbo.navigator.Util;
   import com.sulake.habbo.navigator.domain.Tab;
   import com.sulake.habbo.utils.WindowToggle;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   
   public class MainViewCtrl implements ITransitionalMainViewCtrl, _SafeCls_75, _SafeCls_47
   {
      
      public static const SEARCHMSG_SEARCH:int = 1;
      
      public static const _SafeStr_10598:int = 2;
      
      public static const SEARCHMSG_OFFICIALROOMS:int = 4;
      
      public static const _SafeStr_10300:int = 5;
      
      private static const BLEND_STAGE_BLENDING_OUT:int = 1;
      
      private static const BLEND_STAGE_LOADING:int = 2;
      
      private static const BLEND_STAGE_REFRESHING:int = 3;
      
      private static const BLEND_STAGE_BLENDING_IN:int = 4;
      
      private static const SCROLLBAR_WIDTH:int = 22;
      
      private static const PANIC_BUTTON_HEIGHT:int = 60;
      
      private var _navigator:HabboNavigator;
      
      private var _SafeStr_6552:_SafeCls_6138;
      
      private var _content:_SafeCls_5986;
      
      private var _SafeStr_6844:_SafeCls_5986;
      
      private var _footer:_SafeCls_5986;
      
      private var _SafeStr_6803:_SafeCls_5986;
      
      private var _SafeStr_7624:PopularTagsListCtrl;
      
      private var _guestRooms:GuestRoomListCtrl;
      
      private var _officialRooms:OfficialRoomListCtrl;
      
      private var _SafeStr_7572:RoomAdListCtrl;
      
      private var _SafeStr_9343:CategoryListCtrl;
      
      private var _tabContext:ITabContextWindow;
      
      private var _SafeStr_8952:Boolean;
      
      private var _SafeStr_7335:int;
      
      private var _SafeStr_8991:Boolean = true;
      
      private var _SafeStr_8829:int = 0;
      
      private var _loadingText:_SafeCls_5959;
      
      private var _SafeStr_8820:int = 0;
      
      private var _SafeStr_7228:TextSearchInputs;
      
      private var _SafeStr_7255:Timer;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_7040:WindowToggle;
      
      private var _SafeStr_9205:Boolean = false;
      
      private const DEFAULT_VIEW_LOCATION:Point = new Point(100,10);
      
      public function MainViewCtrl(param1:HabboNavigator)
      {
         super();
         _navigator = param1;
         _SafeStr_7624 = new PopularTagsListCtrl(_navigator);
         _guestRooms = new GuestRoomListCtrl(_navigator,0,false);
         _officialRooms = new OfficialRoomListCtrl(_navigator);
         _SafeStr_7572 = new RoomAdListCtrl(_navigator,0,false);
         _SafeStr_9343 = new CategoryListCtrl(_navigator);
         _SafeStr_7255 = new Timer(300,1);
         _SafeStr_7255.addEventListener("timer",onResizeTimer);
      }
      
      private static function refreshScrollbar(param1:IViewCtrl, param2:Boolean) : void
      {
         var _loc4_:IItemListWindow = null;
         var _loc5_:_SafeCls_5959 = null;
         if(param1.content == null || !param1.content.visible)
         {
            return;
         }
         _loc4_ = IItemListWindow(param1.content.findChildByName("item_list"));
         _loc5_ = param1.content.findChildByName("scroller");
         var _loc3_:* = _loc4_.scrollableRegion.height > _loc4_.height;
         if(_loc5_.visible)
         {
            if(!_loc3_)
            {
               _loc5_.visible = false;
               _loc4_.width += 22;
            }
         }
         else if(_loc3_)
         {
            _loc5_.visible = true;
            _loc4_.width -= 22;
         }
      }
      
      public static function stretchNewEntryIfNeeded(param1:IViewCtrl, param2:_SafeCls_5986) : void
      {
         var _loc3_:_SafeCls_5959 = param1.content.findChildByName("scroller");
         if(_loc3_ == null || _loc3_.visible)
         {
            return;
         }
         param2.width += 22;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function onNavigatorToolBarIconClick() : void
      {
         if(!_SafeStr_6552)
         {
            reloadData();
            return;
         }
         if(!_SafeStr_7040 || _SafeStr_7040.disposed)
         {
            _SafeStr_7040 = new WindowToggle(_SafeStr_6552,_SafeStr_6552.desktop,reloadData,close);
         }
         _SafeStr_7040.toggle();
      }
      
      private function reloadData() : void
      {
         var _loc1_:Tab = _navigator.tabs.getSelected();
         _loc1_.tabPageDecorator.navigatorOpenedWhileInTab();
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            _disposed = true;
            _navigator = null;
            if(_SafeStr_6552)
            {
               _SafeStr_6552.dispose();
               _SafeStr_6552 = null;
            }
            if(_SafeStr_7040)
            {
               _SafeStr_7040.dispose();
               _SafeStr_7040 = null;
            }
            if(_content)
            {
               _content.dispose();
               _content = null;
            }
            if(_SafeStr_7255)
            {
               _SafeStr_7255.removeEventListener("timer",onResizeTimer);
               _SafeStr_7255.reset();
               _SafeStr_7255 = null;
            }
            if(_SafeStr_7624)
            {
               _SafeStr_7624.dispose();
               _SafeStr_7624 = null;
            }
            if(_guestRooms)
            {
               _guestRooms.dispose();
               _guestRooms = null;
            }
            if(_officialRooms)
            {
               _officialRooms.dispose();
               _officialRooms = null;
            }
            if(_SafeStr_7572)
            {
               _SafeStr_7572.dispose();
               _SafeStr_7572 = null;
            }
            if(_SafeStr_7228)
            {
               _SafeStr_7228.dispose();
               _SafeStr_7228 = null;
            }
         }
      }
      
      public function open() : void
      {
         if(_SafeStr_6552 == null)
         {
            prepare();
         }
         refresh();
         _SafeStr_6552.visible = true;
         _SafeStr_6552.y = Math.max(_SafeStr_6552.y,60);
         _SafeStr_6552.activate();
      }
      
      public function isOpen() : Boolean
      {
         return _SafeStr_6552 != null && Boolean(_SafeStr_6552.visible);
      }
      
      public function close() : void
      {
         if(_SafeStr_6552 != null)
         {
            if(_SafeStr_7228)
            {
               _SafeStr_7228.dispose();
               _SafeStr_7228 = null;
            }
            if(_SafeStr_7040)
            {
               _SafeStr_7040.dispose();
               _SafeStr_7040 = null;
            }
            _SafeStr_6552.dispose();
            _SafeStr_6552 = null;
            _tabContext = null;
            _content = null;
            _SafeStr_6844 = null;
            _SafeStr_6803 = null;
            _footer = null;
            _loadingText = null;
            _SafeStr_7624.content = null;
            _guestRooms.content = null;
            _officialRooms.content = null;
            _SafeStr_9343.content = null;
            _SafeStr_7572.content = null;
            _SafeStr_8820 = 0;
         }
      }
      
      public function get mainWindow() : _SafeCls_6138
      {
         return _SafeStr_6552;
      }
      
      private function prepare() : void
      {
         var _loc2_:Boolean = _navigator.getBoolean("eventinfo.enabled");
         _SafeStr_6552 = _SafeCls_6138(_navigator.getXmlWindow("grs_main_window_new"));
         _tabContext = ITabContextWindow(_SafeStr_6552.findChildByName("tab_context"));
         _content = _SafeCls_5986(_SafeStr_6552.findChildByName("tab_content"));
         _SafeStr_6844 = _SafeCls_5986(_SafeStr_6552.findChildByName("custom_content"));
         _SafeStr_6803 = _SafeCls_5986(_SafeStr_6552.findChildByName("list_content"));
         _footer = _SafeCls_5986(_SafeStr_6552.findChildByName("custom_footer"));
         _loadingText = _SafeStr_6552.findChildByName("loading_text");
         var _loc3_:_SafeCls_5959 = _SafeStr_6552.findChildByTag("close");
         if(_loc3_ != null)
         {
            _loc3_.addEventListener("WME_CLICK",onWindowClose);
         }
         _SafeStr_6552.addEventListener("WE_RESIZED",onWindowResized);
         if(!_loc2_ || !_SafeStr_9205)
         {
            var _loc4_:Array = [];
            while(_tabContext.numTabItems > 0)
            {
               var _loc7_:ITabButtonWindow = _tabContext.getTabItemAt(0);
               null.push(null);
               _tabContext.removeTabItem(null);
            }
            for each(_loc7_ in null)
            {
               if(!(_loc7_.id == 1 && !_loc2_ || null.id == 6))
               {
                  _tabContext.addTabItem(null);
               }
            }
         }
         for each(var _loc1_ in _navigator.tabs.tabs)
         {
            var _loc5_:ITabButtonWindow = _tabContext.getTabItemByID(_loc1_.id);
            if(_loc5_ != null)
            {
               null.addEventListener("WE_SELECTED",onTabSelected);
               _loc1_.button = null;
            }
         }
         _SafeStr_6552.scaler.setParamFlag(12288,false);
         _SafeStr_6552.scaler.setParamFlag(8192,true);
         _SafeStr_6552.position = DEFAULT_VIEW_LOCATION;
         createSearchInput();
      }
      
      private function createSearchInput() : void
      {
         var _loc1_:_SafeCls_5986 = null;
         if(_SafeStr_7228 == null)
         {
            _loc1_ = _SafeStr_6552.findChildByName("search_header") as _SafeCls_5986;
            _SafeStr_7228 = new TextSearchInputs(_navigator,_loc1_);
         }
         var _loc3_:_SafeCls_5986 = _SafeStr_6552.findChildByName("search_header") as _SafeCls_5986;
         _loc3_.visible = true;
      }
      
      public function refresh() : void
      {
         if(_SafeStr_6552 == null)
         {
            return;
         }
         refreshTab();
         refreshCustomContent();
         refreshListContent(true);
         refreshFooter();
         _SafeStr_6844.height = Util.getLowestPoint(_SafeStr_6844);
         _footer.height = Util.getLowestPoint(_footer);
         var _loc1_:int = int(_SafeStr_6803.y);
         Util.moveChildrenToColumn(_content,["custom_content","list_content"],_SafeStr_6844.y,8);
         _SafeStr_6803.height = _SafeStr_6803.height + _loc1_ - _SafeStr_6803.y - _footer.height + _SafeStr_8820;
         Util.moveChildrenToColumn(_content,["list_content","custom_footer"],_SafeStr_6803.y,0);
         _SafeStr_8820 = _footer.height;
         onResizeTimer(null);
      }
      
      private function refreshTab() : void
      {
         var _loc2_:Tab = _navigator.tabs.getSelected();
         var _loc1_:ISelectableWindow = _tabContext.selector.getSelected();
         if(_loc2_.button != _loc1_)
         {
            _SafeStr_8952 = true;
            _tabContext.selector.setSelected(_loc2_.button);
         }
      }
      
      private function refreshCustomContent() : void
      {
         Util.hideChildren(_SafeStr_6844);
         var _loc1_:Tab = _navigator.tabs.getSelected();
         _loc1_.tabPageDecorator.refreshCustomContent(_SafeStr_6844);
         if(Util.hasVisibleChildren(_SafeStr_6844))
         {
            _SafeStr_6844.visible = true;
         }
         else
         {
            _SafeStr_6844.visible = false;
            _SafeStr_6844.blend = 1;
         }
      }
      
      private function refreshFooter() : void
      {
         Util.hideChildren(_footer);
         var _loc1_:Tab = _navigator.tabs.getSelected();
         _loc1_.tabPageDecorator.refreshFooter(_footer);
         _footer.visible = Util.hasVisibleChildren(_footer);
      }
      
      private function refreshListContent(param1:Boolean) : void
      {
         Util.hideChildren(_SafeStr_6803);
         var _loc2_:Tab = _navigator.tabs.getSelected();
         var _loc3_:Boolean = _navigator.data.guestRoomSearchArrived && _loc2_.defaultSearchType == 16;
         refreshRoomAds(param1,_loc3_);
         refreshGuestRooms(param1,!_loc3_);
         refreshPopularTags(param1,_navigator.data.popularTagsArrived);
         refreshOfficialRooms(param1,_navigator.data.officialRoomsArrived);
      }
      
      private function refreshGuestRooms(param1:Boolean, param2:Boolean) : void
      {
         refreshList(param1,param2,_guestRooms,"guest_rooms");
      }
      
      private function refreshPopularTags(param1:Boolean, param2:Boolean) : void
      {
         refreshList(param1,param2,_SafeStr_7624,"popular_tags");
      }
      
      private function refreshOfficialRooms(param1:Boolean, param2:Boolean) : void
      {
         refreshList(param1,param2,_officialRooms,"official_rooms");
      }
      
      private function refreshRoomAds(param1:Boolean, param2:Boolean) : void
      {
         refreshList(param1,param2,_SafeStr_7572,"room_ads");
      }
      
      private function refreshCategoryList(param1:Boolean, param2:Boolean) : void
      {
         refreshList(param1,param2,_SafeStr_9343,"categories_container");
      }
      
      private function refreshList(param1:Boolean, param2:Boolean, param3:IViewCtrl, param4:String) : void
      {
         var _loc5_:_SafeCls_5959 = null;
         if(param2)
         {
            if(param3.content == null)
            {
               _loc5_ = _SafeStr_6803.findChildByName(param4);
               param3.content = _SafeCls_5986(_loc5_);
            }
            if(param1)
            {
               param3.refresh();
            }
            param3.content.visible = true;
         }
      }
      
      private function onWindowClose(param1:_SafeCls_5966) : void
      {
         _SafeCls_48.log("Close navigator window");
         this.close();
      }
      
      private function onTabSelected(param1:_SafeCls_5966) : void
      {
         var _loc4_:_SafeCls_5959 = param1.target;
         var _loc2_:int = _loc4_.id;
         if(_SafeStr_8952)
         {
            _SafeStr_8952 = false;
            return;
         }
         var _loc3_:Tab = _navigator.tabs.getTab(_loc2_);
         _loc3_.sendSearchRequest();
         switch(_loc3_.id - 1)
         {
            case 0:
               _navigator.events.dispatchEvent(new Event("HABBO_NAVIGATOR_TRACKING_EVENT_EVENTS"));
               _navigator.send(new _SafeCls_1303());
               break;
            case 1:
               _navigator.events.dispatchEvent(new Event("HABBO_NAVIGATOR_TRACKING_EVENT_ROOMS"));
               break;
            case 2:
               _navigator.events.dispatchEvent(new Event("HABBO_NAVIGATOR_TRACKING_EVENT_ME"));
               break;
            case 3:
               _navigator.events.dispatchEvent(new Event("HABBO_NAVIGATOR_TRACKING_EVENT_OFFICIAL"));
               break;
            case 4:
               _navigator.events.dispatchEvent(new Event("HABBO_NAVIGATOR_TRACKING_EVENT_SEARCH"));
               break;
            case 5:
               _navigator.events.dispatchEvent(new Event("HABBO_NAVIGATOR_TRACKING_EVENT_CATEGORIES"));
         }
      }
      
      public function reloadRoomList(param1:int) : Boolean
      {
         ErrorReportStorage.addDebugData("MainViewCtrl","Reloading RoomList");
         if(this.isOpen() && this._navigator.data.guestRoomSearchResults != null && this._navigator.data.guestRoomSearchResults.searchType == param1)
         {
            startSearch(_navigator.tabs.getSelected().id,param1,"");
            return true;
         }
         return false;
      }
      
      public function startSearch(param1:int, param2:int, param3:String = "-1", param4:int = 1) : void
      {
         var _loc5_:Tab = _navigator.tabs.getSelected();
         _navigator.tabs.setSelectedTab(param1);
         var _loc6_:Tab = _navigator.tabs.getSelected();
         ErrorReportStorage.addDebugData("StartSearch","Start search " + _loc5_.id + " => " + _loc6_.id);
         if(_SafeStr_9205)
         {
            if(param3.substr(0,1) == "#")
            {
               param2 = 9;
               param3 = param3.substr(1,param3.length - 1);
            }
         }
         this._SafeStr_8991 = _loc5_ != _loc6_;
         if(_loc5_ != _loc6_)
         {
            _loc6_.tabPageDecorator.tabSelected();
         }
         _navigator.data.startLoading();
         if(param4 == 1)
         {
            _navigator.send(getSearchMsg(param2,param3));
         }
         else if(param4 == 2)
         {
            _navigator.send(new _SafeCls_182());
         }
         else if(param4 != 5)
         {
            _navigator.send(new _SafeCls_496(_navigator.data.adIndex));
         }
         if(!isOpen())
         {
            open();
            this._SafeStr_7335 = 2;
            this._SafeStr_6803.blend = 0;
            if(this._SafeStr_6844.visible)
            {
               this._SafeStr_6844.blend = 0;
               this._footer.blend = 0;
            }
         }
         else
         {
            this._SafeStr_7335 = 1;
         }
         this._SafeStr_8829 = 0;
         _navigator.registerUpdateReceiver(this,2);
         sendTrackingEvent(param2);
         _navigator.data.competitionRoomsData = null;
         if(_SafeStr_9205)
         {
            if(searchInput != null && param3 != "-1")
            {
               if(param2 != 1)
               {
                  searchInput.setText(param3,param2);
               }
            }
         }
      }
      
      private function sendTrackingEvent(param1:int) : void
      {
         switch(param1)
         {
            case 6:
               _navigator.events.dispatchEvent(new Event("HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_MY_FAVOURITES"));
               break;
            case 3:
               _navigator.events.dispatchEvent(new Event("HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_MY_FRIENDS_ROOMS"));
               break;
            case 7:
               _navigator.events.dispatchEvent(new Event("HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_MY_HISTORY"));
               break;
            case 5:
               _navigator.events.dispatchEvent(new Event("HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_MY_ROOMS"));
               break;
            case 11:
               _navigator.events.dispatchEvent(new Event("HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_OFFICIALROOMS"));
               break;
            case 1:
               _navigator.events.dispatchEvent(new Event("HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_POPULAR_ROOMS"));
               break;
            case 4:
               _navigator.events.dispatchEvent(new Event("HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_ROOMS_WHERE_MY_FRIENDS_ARE"));
               break;
            case 2:
               _navigator.events.dispatchEvent(new Event("HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_ROOMS_WITH_HIGHEST_SCORE"));
               break;
            case 9:
               _navigator.events.dispatchEvent(new Event("HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_TAG_SEARCH"));
               break;
            case 8:
               _navigator.events.dispatchEvent(new Event("HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_TEXT_SEARCH"));
               break;
            case 23:
               _navigator.events.dispatchEvent(new Event("HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_MY_FREQUENT_HISTORY"));
         }
      }
      
      private function getSearchMsg(param1:int, param2:String) : IMessageComposer
      {
         switch(param1)
         {
            case 6:
               return new _SafeCls_614();
            case 3:
               return new _SafeCls_998();
            case 7:
               return new _SafeCls_727();
            case 5:
               return new _SafeCls_822();
            case 1:
               return new _SafeCls_713(param2,_navigator.data.adIndex);
            case 4:
               return new _SafeCls_1066();
            case 2:
               return new _SafeCls_277(_navigator.data.adIndex);
            case 9:
               return new _SafeCls_824("tag:" + param2);
            case 8:
               return new _SafeCls_824(param2);
            case 13:
               return new _SafeCls_824("group:" + param2);
            case 10:
               return new _SafeCls_824("roomname:" + param2);
            case 14:
               return new _SafeCls_428(_navigator.data.adIndex);
            case 15:
               var _loc3_:_SafeCls_1984 = _navigator.data.competitionRoomsData;
               return new _SafeCls_287(null.goalId,null.pageIndex);
            case 16:
            case 17:
               return new _SafeCls_562(_navigator.data.adIndex,param1);
            case 18:
               return new _SafeCls_350();
            case 19:
               return new _SafeCls_956();
            case 20:
               return new _SafeCls_824("owner:" + param2);
            case 22:
               return new _SafeCls_372();
            case 23:
               return new _SafeCls_1060();
            default:
               _SafeCls_48.log("No message for searchType: " + param1);
               return null;
         }
      }
      
      public function update(param1:uint) : void
      {
         var _loc3_:Number = NaN;
         if(this._SafeStr_6803 == null)
         {
            return;
         }
         var _loc2_:Number = param1 / 150;
         if(_SafeStr_7335 == 1)
         {
            _loc3_ = Math.min(1,Math.max(0,this._SafeStr_6803.blend - _loc2_));
            this._SafeStr_6803.blend = _loc3_;
            this._SafeStr_6844.blend = _SafeStr_8991 ? _loc3_ : 1;
            this._footer.blend = _SafeStr_8991 ? _loc3_ : 1;
            if(_loc3_ == 0)
            {
               _SafeStr_7335 = 2;
            }
         }
         else if(_SafeStr_7335 == 2)
         {
            if(_SafeStr_8829 % 10 == 1)
            {
               _loadingText.visible = !_loadingText.visible;
            }
            _SafeStr_8829 = _SafeStr_8829 + 1;
            if(!_navigator.data.isLoading())
            {
               _SafeStr_7335 = 3;
            }
         }
         else if(_SafeStr_7335 == 3)
         {
            this.refresh();
            _SafeStr_7335 = 4;
         }
         else
         {
            _loadingText.visible = false;
            _loc3_ = Math.min(1,Math.max(0,this._SafeStr_6803.blend + _loc2_));
            this._SafeStr_6803.blend = _loc3_;
            this._SafeStr_6844.blend = _SafeStr_8991 ? _loc3_ : 1;
            this._footer.blend = _SafeStr_8991 ? _loc3_ : 1;
            if(_SafeStr_6803.blend >= 1)
            {
               _navigator.removeUpdateReceiver(this);
            }
         }
      }
      
      private function onWindowResized(param1:_SafeCls_5966) : void
      {
         var _loc2_:_SafeCls_5959 = param1.target;
         if(_loc2_ != _SafeStr_6552)
         {
            return;
         }
         if(!this._SafeStr_7255.running)
         {
            this._SafeStr_7255.reset();
            this._SafeStr_7255.start();
         }
      }
      
      private function onResizeTimer(param1:TimerEvent) : void
      {
         refreshScrollbar(_SafeStr_7624,false);
         refreshScrollbar(_guestRooms,false);
         refreshScrollbar(_SafeStr_7572,false);
         if(_navigator.isPerkAllowed("NAVIGATOR_PHASE_ONE_2014"))
         {
         }
      }
      
      public function get searchInput() : TextSearchInputs
      {
         return _SafeStr_7228;
      }
      
      public function openAtPosition(param1:Point) : void
      {
         reloadData();
         if(param1 != null)
         {
            _SafeStr_6552.position = param1;
         }
         else if(_SafeStr_6552.position.x == 0)
         {
            _SafeStr_6552.position = DEFAULT_VIEW_LOCATION;
         }
      }
      
      public function get isPhaseOneNavigator() : Boolean
      {
         return _SafeStr_9205;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_182 = "_-n1t"
 * @identifier _SafeCls_277 = "_-SO"
 * @identifier _SafeCls_287 = "_-kA"
 * @identifier _SafeCls_350 = "_-617"
 * @identifier _SafeCls_372 = "_-12X"
 * @identifier _SafeCls_428 = "_-12o"
 * @identifier _SafeCls_496 = "_-T1V"
 * @identifier _SafeCls_562 = "_-J23"
 * @identifier _SafeCls_614 = "_-tZ"
 * @identifier _SafeCls_713 = "_-K1i"
 * @identifier _SafeCls_727 = "_-eV"
 * @identifier _SafeCls_822 = "_-1l"
 * @identifier _SafeCls_824 = "_-Pm"
 * @identifier _SafeCls_956 = "_-K2D"
 * @identifier _SafeCls_998 = "_-IZ"
 * @identifier _SafeCls_1060 = "_-O2r"
 * @identifier _SafeCls_1066 = "_-Qe"
 * @identifier _SafeCls_1303 = "_-s1R"
 * @identifier _SafeCls_1984 = "_-ZO"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafePkg_156 = "_-y1G"
 * @identifier _SafePkg_174 = "_-y1E"
 * @identifier _SafeStr_6552 = "_-wO"
 * @identifier _SafeStr_6803 = "_-12Q"
 * @identifier _SafeStr_6844 = "_-xA"
 * @identifier _SafeStr_7040 = "_-UA"
 * @identifier _SafeStr_7228 = "_-lb"
 * @identifier _SafeStr_7255 = "_-M"
 * @identifier _SafeStr_7335 = "_-f1W"
 * @identifier _SafeStr_7572 = "_-X1j"
 * @identifier _SafeStr_7624 = "_-BU"
 * @identifier _SafeStr_8820 = "_-H2e"
 * @identifier _SafeStr_8829 = "_-b10"
 * @identifier _SafeStr_8952 = "_-eu"
 * @identifier _SafeStr_8991 = "_-bN"
 * @identifier _SafeStr_9205 = "_-z1e"
 * @identifier _SafeStr_9343 = "_-52I"
 * @identifier _SafeStr_10300 = "_-g13"
 * @identifier _SafeStr_10598 = "_-Xk"
 */
