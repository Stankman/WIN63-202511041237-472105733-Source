package com.sulake.habbo.navigator
{
   import _SafePkg_162._SafeCls_1030;
   import _SafePkg_220._SafeCls_533;
   import _SafePkg_220._SafeCls_574;
   import _SafePkg_1364._SafeCls_1548;
   import _SafePkg_164._SafeCls_723;
   import _SafePkg_164._SafeCls_192;
   import _SafePkg_1346._SafeCls_1345;
   import _SafePkg_1346._SafeCls_1474;
   import _SafePkg_1346._SafeCls_1445;
   import _SafePkg_1346._SafeCls_1579;
   import _SafePkg_1346._SafeCls_1717;
   import _SafePkg_1346._SafeCls_1669;
   import _SafePkg_1346._SafeCls_1730;
   import _SafePkg_1346._SafeCls_1582;
   import _SafePkg_1346._SafeCls_1697;
   import _SafePkg_1346._SafeCls_1824;
   import _SafePkg_205._SafeCls_204;
   import _SafePkg_205._SafeCls_482;
   import _SafePkg_205._SafeCls_1157;
   import _SafePkg_205._SafeCls_897;
   import _SafePkg_205._SafeCls_501;
   import _SafePkg_205._SafeCls_6059;
   import _SafePkg_205._SafeCls_951;
   import _SafePkg_413._SafeCls_412;
   import _SafePkg_1407._SafeCls_1825;
   import _SafePkg_1407._SafeCls_1729;
   import _SafePkg_213._SafeCls_453;
   import _SafePkg_447._SafeCls_962;
   import _SafePkg_447._SafeCls_1298;
   import _SafePkg_447._SafeCls_1034;
   import _SafePkg_447._SafeCls_1125;
   import _SafePkg_447._SafeCls_1278;
   import _SafePkg_447._SafeCls_902;
   import _SafePkg_447._SafeCls_707;
   import _SafePkg_447._SafeCls_1166;
   import _SafePkg_447._SafeCls_446;
   import _SafePkg_447._SafeCls_1191;
   import _SafePkg_447._SafeCls_1254;
   import _SafePkg_263._SafeCls_752;
   import _SafePkg_172._SafeCls_816;
   import _SafePkg_172._SafeCls_494;
   import _SafePkg_172._SafeCls_1070;
   import _SafePkg_1361._SafeCls_1934;
   import _SafePkg_1361._SafeCls_1672;
   import _SafePkg_1361._SafeCls_1904;
   import _SafePkg_1361._SafeCls_1360;
   import _SafePkg_1361._SafeCls_1775;
   import _SafePkg_1361._SafeCls_1834;
   import _SafePkg_1361._SafeCls_1683;
   import _SafePkg_1361._SafeCls_1853;
   import _SafePkg_1361._SafeCls_1640;
   import _SafePkg_1361._SafeCls_1662;
   import _SafePkg_1361._SafeCls_1751;
   import _SafePkg_1361._SafeCls_1403;
   import _SafePkg_174._SafeCls_625;
   import _SafePkg_174._SafeCls_801;
   import _SafePkg_174._SafeCls_610;
   import _SafePkg_174._SafeCls_1138;
   import _SafePkg_174._SafeCls_1994;
   import _SafePkg_174._SafeCls_988;
   import _SafePkg_174._SafeCls_935;
   import _SafePkg_174._SafeCls_693;
   import _SafePkg_174._SafeCls_1032;
   import _SafePkg_174._SafeCls_2051;
   import _SafePkg_174._SafeCls_952;
   import _SafePkg_174._SafeCls_777;
   import _SafePkg_174._SafeCls_906;
   import _SafePkg_174._SafeCls_939;
   import _SafePkg_174._SafeCls_1248;
   import _SafePkg_174._SafeCls_2068;
   import _SafePkg_174._SafeCls_173;
   import _SafePkg_174._SafeCls_701;
   import _SafePkg_174._SafeCls_649;
   import _SafePkg_174._SafeCls_417;
   import _SafePkg_156._SafeCls_1202;
   import _SafePkg_156._SafeCls_720;
   import _SafePkg_156._SafeCls_1026;
   import _SafePkg_1496._SafeCls_1534;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.utils.ErrorReportStorage;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_6018;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.navigator.domain.NavigatorData;
   import com.sulake.habbo.navigator.mainview.tabpagedecorators.RoomsTabPageDecorator;
   import com.sulake.habbo.navigator.transitional.LegacyNavigator;
   import com.sulake.habbo.toolbar.events.HabboToolbarEvent;
   import com.sulake.habbo.utils.HabboWebTools;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_6068
   {
      
      private var _navigator:HabboNewNavigator;
      
      private var _messageListeners:Array = [];
      
      public function _SafeCls_6068(param1:HabboNewNavigator)
      {
         super();
         _navigator = param1;
         var _loc2_:_SafeCls_59 = _navigator.communication;
         addMessageListeners();
      }
      
      public function addMessageListeners() : void
      {
         var _loc1_:_SafeCls_59 = _navigator.communication;
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_906(onCanCreateRoomEventEvent)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_1248(onFlatAccessDenied)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_417(onOfficialRooms)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_1034(onFlatControllerRemoved)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_533(onFriendsListFragment)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_1278(onUserUnbannedFromRoom)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_1125(onBannedUsersFromRoom)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_707(onRoomSettingsSaved)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_962(onRoomSettingsData)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_777(onUserFlatCats)));
         _messageListeners.push(_loc1_.connection.addMessageEvent(new _SafeCls_482(onNavigatorLiftedRooms)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_446(onRoomSettingsError)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_801(onRoomEventEvent)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_494(onDoorOpened)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_1298(onNoSuchFlat)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_988(onFlatCreated)));
         _messageListeners.push(_loc1_.connection.addMessageEvent(new _SafeCls_1157(onCollapsedCategories)));
         _messageListeners.push(_loc1_.connection.addMessageEvent(new _SafeCls_1030(onGroupDetails)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_1191(onRoomSettingsSaveError)));
         _messageListeners.push(_loc1_.connection.addMessageEvent(new _SafeCls_951(onNavigatorMetaData)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_1166(onMuteAllEvent)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_693(onUserEventCats)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_625(onCategoriesWithUserCount)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_752(onRoomFilterSettings)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_935(onRoomRating)));
         _messageListeners.push(_loc1_.connection.addMessageEvent(new _SafeCls_897(onSavedSearches)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_1032(onDoorbell)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_701(onCompetitionData)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_610(onGuestRoomSearchResult)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_939(onRoomEventCancel)));
         _messageListeners.push(_loc1_.connection.addMessageEvent(new _SafeCls_501(onNavigatorPreferences)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_952(onFavouriteChanged)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_816(onRoomExit)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_173(onFavourites)));
         _messageListeners.push(_loc1_.connection.addMessageEvent(new _SafeCls_204(onNavigatorSearchResultBlocks)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_649(onRoomInfoUpdated)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_574(onFriendListUpdate)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_1070(onCantConnect)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_902(onFlatControllers)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_1254(onFlatControllerAdded)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_1138(onPopularRoomTagsResult)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_412(onNoOwnedRoomsAlert)));
      }
      
      public function removeLegacyMessageListeners() : void
      {
         var _loc1_:_SafeCls_59 = _navigator.communication;
         for each(var _loc2_ in _messageListeners)
         {
            _loc1_.removeHabboConnectionMessageEvent(_loc2_);
         }
         _messageListeners = [];
      }
      
      private function onNavigatorMetaData(param1:_SafeCls_951) : void
      {
         _navigator.initialize(param1.getParser());
      }
      
      private function onNavigatorSearchResultBlocks(param1:_SafeCls_204) : void
      {
         _navigator.onSearchResult(new _SafeCls_6059(param1.getParser().searchResult));
      }
      
      private function onNavigatorLiftedRooms(param1:_SafeCls_482) : void
      {
         _navigator.onLiftedRooms(param1.getParser());
      }
      
      private function onNavigatorPreferences(param1:_SafeCls_501) : void
      {
         _navigator.onPreferences(param1.getParser());
      }
      
      private function onSavedSearches(param1:_SafeCls_897) : void
      {
         _navigator.onSavedSearches(param1.getParser());
      }
      
      private function onGroupDetails(param1:_SafeCls_1030) : void
      {
         _navigator.onGroupDetails(param1.data);
      }
      
      private function onCollapsedCategories(param1:_SafeCls_1157) : void
      {
         _navigator.onCollapsedCategories(param1.getParser().collapsedCategories);
      }
      
      private function get data() : NavigatorData
      {
         return _navigator.data;
      }
      
      private function onMuteAllEvent(param1:IMessageEvent) : void
      {
         var _loc4_:_SafeCls_1166 = param1 as _SafeCls_1166;
         var _loc3_:_SafeCls_1669 = _loc4_.getParser();
         var _loc2_:_SafeCls_1994 = _navigator.data.enteredGuestRoom;
         if(_loc2_ != null)
         {
            _loc2_.allInRoomMuted = _loc3_.allMuted;
            if(LegacyNavigator(_navigator.legacyNavigator).roomInfoViewCtrl != null)
            {
               LegacyNavigator(_navigator.legacyNavigator).roomInfoViewCtrl.refreshButtons(_navigator.data.enteredGuestRoom);
            }
         }
      }
      
      private function onNoSuchFlat(param1:IMessageEvent) : void
      {
      }
      
      private function onUserObject(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1548 = _SafeCls_723(param1).getParser();
         _navigator.data.avatarId = _loc2_.id;
         LegacyNavigator(_navigator.legacyNavigator).send(new _SafeCls_1026());
         LegacyNavigator(_navigator.legacyNavigator).send(new _SafeCls_1202());
      }
      
      private function onUserRights(param1:IMessageEvent) : void
      {
         if(_navigator)
         {
            var _loc2_:_SafeCls_192 = _SafeCls_192(param1);
            if(null.securityLevel >= 5)
            {
               _navigator.data.eventMod = true;
            }
            if(null.securityLevel >= 7)
            {
               _navigator.data.roomPicker = true;
            }
         }
      }
      
      private function onCategoriesWithUserCount(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1683 = _SafeCls_625(param1).getParser();
         data.categoriesWithVisitorData = _loc2_.data;
         _SafeCls_48.log("Received Categories with user count: " + data.categoriesWithVisitorData.categoryToCurrentUserCountMap.length);
      }
      
      private function onOfficialRooms(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1662 = _SafeCls_417(param1).getParser();
         data.officialRooms = _loc2_.data;
         data.adRoom = _loc2_.adRoom;
         data.promotedRooms = _loc2_.promotedRooms;
         _SafeCls_48.log("Received Official rooms: " + data.officialRooms.entries.length);
      }
      
      private function onGuestRoomSearchResult(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2068 = _SafeCls_610(param1).getParser().data;
         data.guestRoomSearchResults = _loc2_;
         _SafeCls_48.log("Received GuestRoomSearch: " + (data.guestRoomSearchResults.rooms ? data.guestRoomSearchResults.rooms.length : " no rooms"));
      }
      
      private function onPopularRoomTagsResult(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2051 = _SafeCls_1138(param1).getParser().data;
         data.popularTags = _loc2_;
         _SafeCls_48.log("Received popular room tags: " + data.popularTags.tags.length);
      }
      
      private function onRoomEventEvent(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1403 = _SafeCls_801(param1).getParser();
         _SafeCls_48.log("Got room event: " + _loc2_.data.ownerAvatarId + ", " + _loc2_.data.eventName);
         data.roomEventData = _loc2_.data.ownerAvatarId > 0 ? _loc2_.data : null;
         LegacyNavigator(_navigator.legacyNavigator).roomEventInfoCtrl.refresh();
      }
      
      private function onRoomEventCancel(param1:IMessageEvent) : void
      {
         data.roomEventData = null;
         LegacyNavigator(_navigator.legacyNavigator).roomEventInfoCtrl.refresh();
      }
      
      private function onCanCreateRoomEventEvent(param1:IMessageEvent) : void
      {
         var _loc3_:SimpleAlertView = null;
         var _loc2_:_SafeCls_1640 = _SafeCls_906(param1).getParser();
         _SafeCls_48.log("CAN CREATE EVENT: " + _loc2_.canCreateEvent);
         if(_loc2_.canCreateEvent)
         {
            LegacyNavigator(_navigator.legacyNavigator).roomEventViewCtrl.show();
         }
         else
         {
            _loc3_ = new SimpleAlertView(LegacyNavigator(_navigator.legacyNavigator),"${navigator.cannotcreateevent.title}","${navigator.cannotcreateevent.error." + _loc2_.errorCode + "}");
            _loc3_.show();
            _SafeCls_48.log("Cannot create an event just now...");
         }
      }
      
      private function requestRoomEnterAd() : void
      {
         if(_navigator.getProperty("roomenterad.habblet.enabled") == "true")
         {
            HabboWebTools.openRoomEnterAd();
         }
      }
      
      private function onFlatCreated(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1934 = _SafeCls_988(param1).getParser();
         ErrorReportStorage.addDebugData("IncomingEvent","Flat created: " + _loc2_.flatId + ", " + _loc2_.flatName);
         data.createdFlatId = _loc2_.flatId;
         LegacyNavigator(_navigator.legacyNavigator).goToRoom(_loc2_.flatId,true);
         LegacyNavigator(_navigator.legacyNavigator).mainViewCtrl.reloadRoomList(5);
         LegacyNavigator(_navigator.legacyNavigator).goToMainView();
         LegacyNavigator(_navigator.legacyNavigator).closeNavigator();
      }
      
      private function onGameStarted(param1:IMessageEvent) : void
      {
         LegacyNavigator(_navigator.legacyNavigator).mainViewCtrl.close();
      }
      
      private function onRoomExit(param1:IMessageEvent) : void
      {
         _SafeCls_48.log("Navigator: exiting room");
         data.onRoomExit();
         LegacyNavigator(_navigator.legacyNavigator).roomInfoViewCtrl.close();
         LegacyNavigator(_navigator.legacyNavigator).roomEventInfoCtrl.close();
         LegacyNavigator(_navigator.legacyNavigator).roomEventViewCtrl.close();
         LegacyNavigator(_navigator.legacyNavigator).roomSettingsCtrl.close();
         LegacyNavigator(_navigator.legacyNavigator).roomFilterCtrl.close();
         var _loc2_:Boolean = _navigator.getBoolean("news.auto_popup.enabled");
         if(_loc2_)
         {
            HabboWebTools.openNews();
         }
      }
      
      private function onUserFlatCats(param1:IMessageEvent) : void
      {
         var _loc3_:_SafeCls_1672 = (param1 as _SafeCls_777).getParser();
         _navigator.data.categories = _loc3_.nodes;
         var _loc2_:RoomsTabPageDecorator = RoomsTabPageDecorator(LegacyNavigator(_navigator.legacyNavigator).tabs.getTab(2).tabPageDecorator);
         _loc2_.prepareRoomCategories();
      }
      
      private function onUserEventCats(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1360 = (param1 as _SafeCls_693).getParser();
         _navigator.data.eventCategories = _loc2_.eventCategories;
      }
      
      private function onRoomSettingsData(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1345 = null;
         try
         {
            _loc2_ = (param1 as _SafeCls_962).getParser();
            LegacyNavigator(_navigator.legacyNavigator).roomSettingsCtrl.onRoomSettings(_loc2_.data);
            _SafeCls_48.log("GOT ROOM SETTINGS DATA: " + _loc2_.data.name + ", " + _loc2_.data.maximumVisitors + ", " + _loc2_.data.maximumVisitorsLimit);
         }
         catch(e:Error)
         {
            _SafeCls_48.log("CRASHED WHILE PROCESSING ROOM SETTINGS DATA!");
         }
      }
      
      private function onRoomFilterSettings(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1534 = (param1 as _SafeCls_752).getParser();
         LegacyNavigator(_navigator.legacyNavigator).roomFilterCtrl.onRoomFilterSettings(_loc2_.badWords);
         _SafeCls_48.log("GOT ROOM FILTER SETTINGS: " + _loc2_.badWords);
      }
      
      private function onRoomSettingsError(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1582 = (param1 as _SafeCls_446).getParser();
      }
      
      private function onRoomSettingsSaved(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1824 = (param1 as _SafeCls_707).getParser();
         ErrorReportStorage.addDebugData("IncomingEvent","Room settings saved: " + _loc2_.roomId);
         LegacyNavigator(_navigator.legacyNavigator).mainViewCtrl.reloadRoomList(5);
      }
      
      private function onRoomSettingsSaveError(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1474 = (param1 as _SafeCls_1191).getParser();
         LegacyNavigator(_navigator.legacyNavigator).roomSettingsCtrl.onRoomSettingsSaveError(_loc2_.roomId,_loc2_.errorCode,_loc2_.info);
      }
      
      private function onRoomInfoUpdated(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1775 = (param1 as _SafeCls_649).getParser();
         LegacyNavigator(_navigator.legacyNavigator).send(new _SafeCls_720(_loc2_.flatId,false,false));
      }
      
      private function onFavourites(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1904 = (param1 as _SafeCls_173).getParser();
         _navigator.data.onFavourites(_loc2_);
      }
      
      private function onFavouriteChanged(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1751 = (param1 as _SafeCls_952).getParser();
         data.favouriteChanged(_loc2_.flatId,_loc2_.added);
         LegacyNavigator(_navigator.legacyNavigator).roomInfoViewCtrl.reload();
         LegacyNavigator(_navigator.legacyNavigator).mainViewCtrl.refresh();
      }
      
      private function onFlatControllers(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1445 = (param1 as _SafeCls_902).getParser();
         LegacyNavigator(_navigator.legacyNavigator).roomSettingsCtrl.onFlatControllers(_loc2_.roomId,_loc2_.controllers);
      }
      
      private function onFlatControllerAdded(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1697 = (param1 as _SafeCls_1254).getParser();
         LegacyNavigator(_navigator.legacyNavigator).roomSettingsCtrl.onFlatControllerAdded(_loc2_.flatId,_loc2_.data);
      }
      
      private function onFlatControllerRemoved(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1579 = (param1 as _SafeCls_1034).getParser();
         _SafeCls_48.log("Flat controller removed: " + _loc2_.flatId + ", " + _loc2_.userId);
         LegacyNavigator(_navigator.legacyNavigator).roomSettingsCtrl.onFlatControllerRemoved(_loc2_.flatId,_loc2_.userId);
      }
      
      private function onBannedUsersFromRoom(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1730 = (param1 as _SafeCls_1125).getParser();
         _SafeCls_48.log("Got Banned users for room: " + _loc2_.roomId + ", " + _loc2_.bannedUsers.length);
         LegacyNavigator(_navigator.legacyNavigator).roomSettingsCtrl.onBannedUsersFromRoom(_loc2_.roomId,_loc2_.bannedUsers);
      }
      
      private function onUserUnbannedFromRoom(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1717 = (param1 as _SafeCls_1278).getParser();
         _SafeCls_48.log("User was unbanned from room. User Id: " + _loc2_.userId + " Room Id: " + _loc2_.roomId);
         LegacyNavigator(_navigator.legacyNavigator).roomSettingsCtrl.onUserUnbannedFromRoom(_loc2_.roomId,_loc2_.userId);
      }
      
      private function onDoorbell(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1032 = param1 as _SafeCls_1032;
         if(_loc2_ == null)
         {
            return;
         }
         if(_loc2_.userName != "")
         {
            return;
         }
         LegacyNavigator(_navigator.legacyNavigator).doorbell.showWaiting();
      }
      
      private function onDoorOpened(param1:IMessageEvent) : void
      {
         var _loc3_:_SafeCls_494 = param1 as _SafeCls_494;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1825 = _loc3_.getParser();
         if(_loc2_ != null && (_loc2_.userName == null || _loc2_.userName.length == 0))
         {
            LegacyNavigator(_navigator.legacyNavigator).doorbell.hide();
         }
      }
      
      private function onRoomRating(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1834 = (param1 as _SafeCls_935).getParser();
         data.currentRoomRating = _loc2_.rating;
         data.canRate = _loc2_.canRate;
         LegacyNavigator(_navigator.legacyNavigator).roomInfoViewCtrl.reload();
      }
      
      private function onFlatAccessDenied(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1853 = (param1 as _SafeCls_1248).getParser();
         if(_loc2_.userName == null || _loc2_.userName == "")
         {
            LegacyNavigator(_navigator.legacyNavigator).doorbell.showNoAnswer();
         }
      }
      
      private function onFriendsListFragment(param1:IMessageEvent) : void
      {
         data.friendList.onFriendsListFragment(param1);
      }
      
      private function onFriendListUpdate(param1:IMessageEvent) : void
      {
         data.friendList.onFriendListUpdate(param1);
         LegacyNavigator(_navigator.legacyNavigator).roomSettingsCtrl.onFriendListUpdate();
      }
      
      private function onCompetitionData(param1:_SafeCls_701) : void
      {
         data.competitionRoomsData = param1.getParser().data;
      }
      
      private function forwardToRoom(param1:int) : void
      {
         LegacyNavigator(_navigator.legacyNavigator).send(new _SafeCls_720(param1,false,true));
         LegacyNavigator(_navigator.legacyNavigator).trackNavigationDataPoint("Room Forward","go.roomforward","",param1);
      }
      
      private function onNoOwnedRoomsAlert(param1:_SafeCls_412) : void
      {
         LegacyNavigator(_navigator.legacyNavigator).startRoomCreation();
      }
      
      private function closeOpenCantConnectAlerts() : void
      {
         var _loc1_:Array = null;
         var _loc7_:_SafeCls_6018 = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:_SafeCls_5959 = null;
         var _loc3_:AlertView = null;
         if(_navigator != null)
         {
            _loc1_ = [];
            _loc7_ = _navigator.windowManager.getWindowContext(2);
            _loc4_ = int(_loc7_.getDesktopWindow().numChildren);
            _loc5_ = 0;
            while(_loc5_ < _loc4_)
            {
               _loc6_ = _loc7_.getDesktopWindow().getChildAt(_loc5_);
               if(_loc6_.tags.indexOf("SimpleAlertView") > -1)
               {
                  _loc1_.push(_loc6_);
               }
               _loc5_++;
            }
            if(_loc1_.length > 0)
            {
               for each(var _loc2_ in _loc1_)
               {
                  _loc3_ = AlertView.findAlertView(_loc2_);
                  if(_loc3_ != null)
                  {
                     _loc3_.dispose();
                  }
               }
            }
         }
      }
      
      private function onCantConnect(param1:IMessageEvent) : void
      {
         var _loc2_:SimpleAlertView = null;
         var _loc3_:_SafeCls_1729 = (param1 as _SafeCls_1070).getParser();
         _SafeCls_48.log("FAILED TO CONNECT: REASON: " + _loc3_.reason);
         switch(_loc3_.reason - 1)
         {
            case 0:
               _loc2_ = new SimpleAlertView(LegacyNavigator(_navigator.legacyNavigator),"${navigator.guestroomfull.title}","${navigator.guestroomfull.text}");
               _loc2_.show();
               break;
            case 2:
               _loc2_ = new SimpleAlertView(LegacyNavigator(_navigator.legacyNavigator),"${room.queue.error.title}","${room.queue.error." + _loc3_.parameter + "}");
               _loc2_.show();
               break;
            case 3:
               _loc2_ = new SimpleAlertView(LegacyNavigator(_navigator.legacyNavigator),"${navigator.banned.title}","${navigator.banned.text}");
               _loc2_.show();
               break;
            default:
               _loc2_ = new SimpleAlertView(LegacyNavigator(_navigator.legacyNavigator),"${room.queue.error.title}","${room.queue.error.title}");
               _loc2_.show();
         }
         LegacyNavigator(_navigator.legacyNavigator).send(new _SafeCls_453());
         var _loc4_:HabboToolbarEvent = new HabboToolbarEvent("HTE_TOOLBAR_CLICK");
         _loc4_.iconId = "HTIE_ICON_RECEPTION";
         LegacyNavigator(_navigator.legacyNavigator).toolbar.events.dispatchEvent(_loc4_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_173 = "_-qR"
 * @identifier _SafeCls_192 = "_-b16"
 * @identifier _SafeCls_204 = "_-8m"
 * @identifier _SafeCls_412 = "_-C2f"
 * @identifier _SafeCls_417 = "_-z1i"
 * @identifier _SafeCls_446 = "_-pc"
 * @identifier _SafeCls_453 = "_-Op"
 * @identifier _SafeCls_482 = "_-C2o"
 * @identifier _SafeCls_494 = "_-e1N"
 * @identifier _SafeCls_501 = "_-U17"
 * @identifier _SafeCls_533 = "_-L16"
 * @identifier _SafeCls_574 = "_-Xg"
 * @identifier _SafeCls_610 = "_-72o"
 * @identifier _SafeCls_625 = "_-220"
 * @identifier _SafeCls_649 = "_-x19"
 * @identifier _SafeCls_693 = "_-L2G"
 * @identifier _SafeCls_701 = "_-vn"
 * @identifier _SafeCls_707 = "_-h1k"
 * @identifier _SafeCls_720 = "_-cX"
 * @identifier _SafeCls_723 = "_-51O"
 * @identifier _SafeCls_752 = "_-11N"
 * @identifier _SafeCls_777 = "_-U1f"
 * @identifier _SafeCls_801 = "_-6k"
 * @identifier _SafeCls_816 = "_-41H"
 * @identifier _SafeCls_897 = "_-L2r"
 * @identifier _SafeCls_902 = "_-dW"
 * @identifier _SafeCls_906 = "_-X1b"
 * @identifier _SafeCls_935 = "_-Ks"
 * @identifier _SafeCls_939 = "_-d1b"
 * @identifier _SafeCls_951 = "_-i5"
 * @identifier _SafeCls_952 = "_-QF"
 * @identifier _SafeCls_962 = "_-82E"
 * @identifier _SafeCls_988 = "_-K2w"
 * @identifier _SafeCls_1026 = "_-u1x"
 * @identifier _SafeCls_1030 = "_-j1F"
 * @identifier _SafeCls_1032 = "_-M2J"
 * @identifier _SafeCls_1034 = "_-GV"
 * @identifier _SafeCls_1070 = "_-fn"
 * @identifier _SafeCls_1125 = "_-Nc"
 * @identifier _SafeCls_1138 = "_-F1W"
 * @identifier _SafeCls_1157 = "_-EJ"
 * @identifier _SafeCls_1166 = "_-n12"
 * @identifier _SafeCls_1191 = "_-v3"
 * @identifier _SafeCls_1202 = "_-5y"
 * @identifier _SafeCls_1248 = "_-fu"
 * @identifier _SafeCls_1254 = "_-zo"
 * @identifier _SafeCls_1278 = "_-Ob"
 * @identifier _SafeCls_1298 = "_-D4"
 * @identifier _SafeCls_1345 = "_-11m"
 * @identifier _SafeCls_1360 = "_-91F"
 * @identifier _SafeCls_1403 = "_-t11"
 * @identifier _SafeCls_1445 = "_-99"
 * @identifier _SafeCls_1474 = "_-11n"
 * @identifier _SafeCls_1534 = "_-11L"
 * @identifier _SafeCls_1548 = "_-K2F"
 * @identifier _SafeCls_1579 = "_-A4"
 * @identifier _SafeCls_1582 = "_-Y8"
 * @identifier _SafeCls_1640 = "_-Kk"
 * @identifier _SafeCls_1662 = "_-RM"
 * @identifier _SafeCls_1669 = "_-Gu"
 * @identifier _SafeCls_1672 = "_-02Y"
 * @identifier _SafeCls_1683 = "_-J10"
 * @identifier _SafeCls_1697 = "_-h1L"
 * @identifier _SafeCls_1717 = "_-Cy"
 * @identifier _SafeCls_1729 = "_-R11"
 * @identifier _SafeCls_1730 = "_-I8"
 * @identifier _SafeCls_1751 = "_-S15"
 * @identifier _SafeCls_1775 = "_-Ew"
 * @identifier _SafeCls_1824 = "_-v1i"
 * @identifier _SafeCls_1825 = "_-N1D"
 * @identifier _SafeCls_1834 = "_-F2v"
 * @identifier _SafeCls_1853 = "_-K2I"
 * @identifier _SafeCls_1904 = "_-21M"
 * @identifier _SafeCls_1934 = "_-02O"
 * @identifier _SafeCls_1994 = "_-I17"
 * @identifier _SafeCls_2051 = "_-Q1y"
 * @identifier _SafeCls_2068 = "_-lc"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_6018 = "_-kc"
 * @identifier _SafeCls_6059 = "_-V1x"
 * @identifier _SafeCls_6068 = "_-1Q"
 * @identifier _SafePkg_156 = "_-y1G"
 * @identifier _SafePkg_162 = "_-529"
 * @identifier _SafePkg_164 = "_-M1b"
 * @identifier _SafePkg_172 = "_-l18"
 * @identifier _SafePkg_174 = "_-y1E"
 * @identifier _SafePkg_205 = "_-Rx"
 * @identifier _SafePkg_213 = "_-WL"
 * @identifier _SafePkg_220 = "_-9Z"
 * @identifier _SafePkg_263 = "_-g1K"
 * @identifier _SafePkg_413 = "_-UU"
 * @identifier _SafePkg_447 = "_-e19"
 * @identifier _SafePkg_1346 = "_-Q1"
 * @identifier _SafePkg_1361 = "_-sB"
 * @identifier _SafePkg_1364 = "_-K1A"
 * @identifier _SafePkg_1407 = "_-W15"
 * @identifier _SafePkg_1496 = "_-z1w"
 */
