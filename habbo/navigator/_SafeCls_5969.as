package com.sulake.habbo.navigator
{
   import _SafePkg_243._SafeCls_606;
   import _SafePkg_162._SafeCls_1269;
   import _SafePkg_220._SafeCls_533;
   import _SafePkg_220._SafeCls_574;
   import _SafePkg_1436._SafeCls_1629;
   import _SafePkg_424._SafeCls_568;
   import _SafePkg_1357._SafeCls_1651;
   import _SafePkg_1364._SafeCls_1548;
   import _SafePkg_164._SafeCls_647;
   import _SafePkg_164._SafeCls_723;
   import _SafePkg_164._SafeCls_192;
   import _SafePkg_1346._SafeCls_1345;
   import _SafePkg_1346._SafeCls_1474;
   import _SafePkg_1346._SafeCls_1903;
   import _SafePkg_1346._SafeCls_1445;
   import _SafePkg_1346._SafeCls_1579;
   import _SafePkg_1346._SafeCls_1717;
   import _SafePkg_1346._SafeCls_1669;
   import _SafePkg_1346._SafeCls_1730;
   import _SafePkg_1346._SafeCls_1582;
   import _SafePkg_1346._SafeCls_1697;
   import _SafePkg_1346._SafeCls_1824;
   import _SafePkg_413._SafeCls_412;
   import _SafePkg_1407._SafeCls_1480;
   import _SafePkg_1407._SafeCls_1825;
   import _SafePkg_1407._SafeCls_1729;
   import _SafePkg_213._SafeCls_453;
   import _SafePkg_447._SafeCls_962;
   import _SafePkg_447._SafeCls_1298;
   import _SafePkg_447._SafeCls_1034;
   import _SafePkg_447._SafeCls_1125;
   import _SafePkg_447._SafeCls_1278;
   import _SafePkg_447._SafeCls_1242;
   import _SafePkg_447._SafeCls_902;
   import _SafePkg_447._SafeCls_707;
   import _SafePkg_447._SafeCls_1166;
   import _SafePkg_447._SafeCls_446;
   import _SafePkg_447._SafeCls_1191;
   import _SafePkg_447._SafeCls_1254;
   import _SafePkg_263._SafeCls_752;
   import _SafePkg_199._SafeCls_674;
   import _SafePkg_172._SafeCls_816;
   import _SafePkg_172._SafeCls_494;
   import _SafePkg_172._SafeCls_1070;
   import _SafePkg_172._SafeCls_171;
   import _SafePkg_1361._SafeCls_1934;
   import _SafePkg_1361._SafeCls_1672;
   import _SafePkg_1361._SafeCls_1904;
   import _SafePkg_1361._SafeCls_1360;
   import _SafePkg_1361._SafeCls_1792;
   import _SafePkg_1361._SafeCls_1775;
   import _SafePkg_1361._SafeCls_1834;
   import _SafePkg_1361._SafeCls_1683;
   import _SafePkg_1361._SafeCls_1853;
   import _SafePkg_1361._SafeCls_1640;
   import _SafePkg_1361._SafeCls_1662;
   import _SafePkg_1361._SafeCls_1751;
   import _SafePkg_1361._SafeCls_1399;
   import _SafePkg_1361._SafeCls_1440;
   import _SafePkg_1361._SafeCls_1403;
   import _SafePkg_1361._SafeCls_1547;
   import _SafePkg_174._SafeCls_625;
   import _SafePkg_174._SafeCls_1294;
   import _SafePkg_174._SafeCls_801;
   import _SafePkg_174._SafeCls_610;
   import _SafePkg_174._SafeCls_1138;
   import _SafePkg_174._SafeCls_1994;
   import _SafePkg_174._SafeCls_1096;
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
   import _SafePkg_174._SafeCls_654;
   import _SafePkg_174._SafeCls_2068;
   import _SafePkg_174._SafeCls_1182;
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
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_5964;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.configuration.enum.HabboComponentFlags;
   import com.sulake.habbo.navigator.domain.NavigatorData;
   import com.sulake.habbo.navigator.domain.RoomSessionTags;
   import com.sulake.habbo.navigator.mainview.tabpagedecorators.RoomsTabPageDecorator;
   import com.sulake.habbo.toolbar.events.HabboToolbarEvent;
   import com.sulake.habbo.utils.HabboWebTools;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_5969
   {
      
      private var _navigator:HabboNavigator;
      
      public function _SafeCls_5969(param1:HabboNavigator)
      {
         super();
         _navigator = param1;
         var _loc2_:_SafeCls_59 = _navigator.communication;
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_654(onNavigatorSettings));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_962(onRoomSettingsData));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_625(onCategoriesWithUserCount));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_1254(onFlatControllerAdded));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_1242(onEnforceRoomCategorySelection));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_707(onRoomSettingsSaved));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_446(onRoomSettingsError));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_1070(onCantConnect));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_412(onNoOwnedRoomsAlert));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_952(onFavouriteChanged));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_647(onError));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_939(onRoomEventCancel));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_801(onRoomEventEvent));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_1166(onMuteAllEvent));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_533(onFriendsListFragment));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_816(onRoomExit));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_610(onGuestRoomSearchResult));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_1096(onRoomInfo));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_171(onRoomForward));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_417(onOfficialRooms));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_1191(onRoomSettingsSaveError));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_192(onUserRights));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_723(onUserObject));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_693(onUserEventCats));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_574(onFriendListUpdate));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_494(onDoorOpened));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_1294(onConvertedRoomId));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_1032(onDoorbell));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_649(onRoomInfoUpdated));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_1182(onCanCreateRoom));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_1298(onNoSuchFlat));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_902(onFlatControllers));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_988(onFlatCreated));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_1138(onPopularRoomTagsResult));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_1034(onFlatControllerRemoved));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_701(onCompetitionData));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_1278(onUserUnbannedFromRoom));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_1248(onFlatAccessDenied));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_173(onFavourites));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_1125(onBannedUsersFromRoom));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_752(onRoomFilterSettings));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_1269(onSubscriptionInfo));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_568(onGameStarted));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_935(onRoomRating));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_906(onCanCreateRoomEventEvent));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_674(onRoomEnter));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_777(onUserFlatCats));
      }
      
      public function get data() : NavigatorData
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
            if(_navigator.roomInfoViewCtrl != null)
            {
               _navigator.roomInfoViewCtrl.refreshButtons(_navigator.data.enteredGuestRoom);
            }
         }
      }
      
      private function onNoSuchFlat(param1:IMessageEvent) : void
      {
      }
      
      private function onUserObject(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1548 = _SafeCls_723(param1).getParser();
         data.avatarId = _loc2_.id;
         _navigator.send(new _SafeCls_1026());
         _navigator.send(new _SafeCls_1202());
      }
      
      private function onUserRights(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_192 = _SafeCls_192(param1);
         if(_loc2_.securityLevel >= 5)
         {
            _navigator.data.eventMod = true;
         }
         if(_loc2_.securityLevel >= 7)
         {
            _navigator.data.roomPicker = true;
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
         _SafeCls_48.log("Received GuestRoomSearch: " + data.guestRoomSearchResults.rooms.length);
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
         _navigator.roomEventInfoCtrl.refresh();
      }
      
      private function onRoomEventCancel(param1:IMessageEvent) : void
      {
         data.roomEventData = null;
         _navigator.roomEventInfoCtrl.refresh();
      }
      
      private function onCanCreateRoomEventEvent(param1:IMessageEvent) : void
      {
         var _loc3_:SimpleAlertView = null;
         var _loc2_:_SafeCls_1640 = _SafeCls_906(param1).getParser();
         _SafeCls_48.log("CAN CREATE EVENT: " + _loc2_.canCreateEvent);
         if(_loc2_.canCreateEvent)
         {
            _navigator.roomEventViewCtrl.show();
         }
         else
         {
            _loc3_ = new SimpleAlertView(_navigator,"${navigator.cannotcreateevent.title}","${navigator.cannotcreateevent.error." + _loc2_.errorCode + "}");
            _loc3_.show();
            _SafeCls_48.log("Cannot create an event just now...");
         }
      }
      
      private function onRoomEnter(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1629 = _SafeCls_674(param1).getParser();
         _SafeCls_48.log("Navigator: entering room");
         data.onRoomEnter(_loc2_);
         closeOpenCantConnectAlerts();
         _navigator.roomInfoViewCtrl.close();
         _navigator.send(new _SafeCls_720(_loc2_.guestRoomId,true,false));
         _SafeCls_48.log("Sent get guest room...");
         _navigator.roomEventInfoCtrl.refresh();
         _navigator.roomEventViewCtrl.close();
         _navigator.roomSettingsCtrl.close();
         _navigator.roomFilterCtrl.close();
         HabboWebTools.closeNews();
      }
      
      private function onRoomInfo(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1399 = _SafeCls_1096(param1).getParser();
         _SafeCls_48.log("Got room info: " + _loc2_.enterRoom + ", " + _loc2_.roomForward);
         if(_loc2_.enterRoom)
         {
            data.enteredRoom = _loc2_.data;
            data.currentRoomIsStaffPick = _loc2_.staffPick;
            var _loc3_:* = data.createdFlatId == _loc2_.data.flatId;
            if(_loc2_.data.displayRoomEntryAd)
            {
               requestRoomEnterAd();
            }
            data.createdFlatId = 0;
            if(data.enteredGuestRoom != null && data.enteredGuestRoom.habboGroupId > 0)
            {
               _navigator.roomEventInfoCtrl.expanded = false;
               _navigator.roomEventInfoCtrl.refresh();
            }
            var _loc4_:RoomSessionTags = _navigator.data.getAndResetSessionTags();
            if(_loc4_ != null)
            {
               _navigator.send(null.getMsg());
            }
         }
         else if(_loc2_.roomForward)
         {
            if(_loc2_.openingConnection)
            {
               _navigator.goToRoom(_loc2_.data.flatId,false,"",-1,true);
            }
            else if(_loc2_.data.doorMode == 1 && (!_loc2_.isGroupMember && _navigator.sessionData.userName != _loc2_.data.ownerName))
            {
               _navigator.doorbell.show(_loc2_.data);
            }
            else if(_loc2_.data.doorMode == 2 && (_navigator.sessionData.userName != _loc2_.data.ownerName && !_loc2_.isGroupMember))
            {
               _navigator.passwordInput.show(_loc2_.data);
            }
            else
            {
               if(_loc2_.data.doorMode == 4 && !_navigator.sessionData.isAmbassador && !_navigator.sessionData.isRealNoob && !_navigator.sessionData.isAnyRoomController)
               {
                  return;
               }
               _navigator.goToRoom(_loc2_.data.flatId,false);
            }
         }
         else
         {
            data.enteredRoom = _loc2_.data;
            data.currentRoomIsStaffPick = _loc2_.staffPick;
            _navigator.roomInfoViewCtrl.reload();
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
         _navigator.goToRoom(_loc2_.flatId,true);
         _navigator.mainViewCtrl.reloadRoomList(5);
         _navigator.goToMainView();
         _navigator.closeNavigator();
      }
      
      private function onGameStarted(param1:IMessageEvent) : void
      {
         _navigator.mainViewCtrl.close();
      }
      
      private function onSubscriptionInfo(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1651 = _SafeCls_1269(param1).getParser();
         _SafeCls_48.log("Got subscription info: " + _loc2_.productName + ", " + _loc2_.daysToPeriodEnd + ", " + _loc2_.memberPeriods + ", " + _loc2_.periodsSubscribedAhead + ", " + _loc2_.responseType);
         data.hcMember = _loc2_.daysToPeriodEnd > 0;
      }
      
      private function onRoomForward(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1480 = _SafeCls_171(param1).getParser();
         _SafeCls_48.log("Got room forward: " + _loc2_.roomId);
         forwardToRoom(_loc2_.roomId);
      }
      
      private function onConvertedRoomId(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1440 = _SafeCls_1294(param1).getParser();
         if(_navigator.webRoomReport)
         {
            _navigator.habboHelp.reportRoom(_loc2_.convertedId,_navigator.webRoomReportedName,"");
         }
         else
         {
            _SafeCls_48.log("Got converted room ID for " + _loc2_.globalId + ", forward to room " + _loc2_.convertedId);
            forwardToRoom(_loc2_.convertedId);
         }
      }
      
      private function onNavigatorSettings(param1:IMessageEvent) : void
      {
         var _loc6_:Boolean = false;
         var _loc4_:* = false;
         var _loc7_:int = 0;
         var _loc5_:Boolean = false;
         var _loc2_:_SafeCls_1547 = _SafeCls_654(param1).getParser();
         _SafeCls_48.log("Got navigator settings: " + _loc2_.homeRoomId);
         var _loc3_:* = !_navigator.data.settingsReceived;
         _navigator.data.homeRoomId = _loc2_.homeRoomId;
         _navigator.data.settingsReceived = true;
         _navigator.mainViewCtrl.refresh();
         var _loc8_:int = -1;
         var _loc9_:int = -1;
         if(_loc3_ && !HabboComponentFlags.isRoomViewerMode(_navigator.flags))
         {
            _loc6_ = false;
            _loc4_ = false;
            if(_navigator.propertyExists("friend.id"))
            {
               _loc8_ = 0;
               _navigator.send(new _SafeCls_606(int(_navigator.getProperty("friend.id"))));
            }
            if(_navigator.propertyExists("forward.type") && _navigator.propertyExists("forward.id"))
            {
               _loc8_ = int(_navigator.getProperty("forward.type"));
               _loc9_ = int(_navigator.getProperty("forward.id"));
            }
            _loc4_ = _loc2_.roomIdToEnter <= 0;
            if(_loc8_ == 2)
            {
               _SafeCls_48.log("Guest room forward on enter: " + _loc9_);
               forwardToRoom(_loc9_);
            }
            else if(_loc8_ == -1)
            {
               if(!_loc4_)
               {
                  _loc7_ = _loc2_.roomIdToEnter;
                  if(_loc7_ != _navigator.data.homeRoomId)
                  {
                     this._navigator.goToRoom(_loc7_,true);
                  }
                  else
                  {
                     _loc5_ = this._navigator.goToHomeRoom();
                     if(!_loc5_)
                     {
                        _loc6_ = true;
                     }
                  }
               }
            }
            if(_loc6_ && !_navigator.mainViewCtrl.isOpen())
            {
               _navigator.mainViewCtrl.onNavigatorToolBarIconClick();
            }
         }
         else
         {
            _navigator.roomInfoViewCtrl.reload();
         }
      }
      
      private function onRoomExit(param1:IMessageEvent) : void
      {
         _SafeCls_48.log("Navigator: exiting room");
         data.onRoomExit();
         _navigator.roomInfoViewCtrl.close();
         _navigator.roomEventInfoCtrl.close();
         _navigator.roomEventViewCtrl.close();
         _navigator.roomSettingsCtrl.close();
         _navigator.roomFilterCtrl.close();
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
         var _loc2_:RoomsTabPageDecorator = RoomsTabPageDecorator(_navigator.tabs.getTab(2).tabPageDecorator);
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
            _navigator.roomSettingsCtrl.onRoomSettings(_loc2_.data);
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
         _navigator.roomFilterCtrl.onRoomFilterSettings(_loc2_.badWords);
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
         _navigator.mainViewCtrl.reloadRoomList(5);
      }
      
      private function onRoomSettingsSaveError(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1474 = (param1 as _SafeCls_1191).getParser();
         _navigator.roomSettingsCtrl.onRoomSettingsSaveError(_loc2_.roomId,_loc2_.errorCode,_loc2_.info);
      }
      
      private function onRoomInfoUpdated(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1775 = (param1 as _SafeCls_649).getParser();
         _SafeCls_48.log("ROOM UPDATED: " + _loc2_.flatId);
         _navigator.send(new _SafeCls_720(_loc2_.flatId,false,false));
      }
      
      private function onFavourites(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1904 = (param1 as _SafeCls_173).getParser();
         _navigator.data.onFavourites(_loc2_);
      }
      
      private function onFavouriteChanged(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1751 = (param1 as _SafeCls_952).getParser();
         _SafeCls_48.log("Received favourite changed: " + _loc2_.flatId + ", " + _loc2_.added);
         _navigator.data.favouriteChanged(_loc2_.flatId,_loc2_.added);
         _navigator.roomInfoViewCtrl.reload();
         _navigator.mainViewCtrl.refresh();
      }
      
      private function onCanCreateRoom(param1:IMessageEvent) : void
      {
         var _loc2_:AlertView = null;
         var _loc3_:_SafeCls_1792 = (param1 as _SafeCls_1182).getParser();
         _SafeCls_48.log("Can create room: " + _loc3_.resultCode + ", " + _loc3_.roomLimit);
         if(_loc3_.resultCode == 0)
         {
            _navigator.roomCreateViewCtrl.show();
         }
         else
         {
            _navigator.registerParameter("navigator.createroom.limitreached","limit","" + _loc3_.roomLimit);
            if(_navigator.sessionData.hasVip)
            {
               _loc2_ = new SimpleAlertView(_navigator,"${navigator.createroom.error}","${navigator.createroom.limitreached}");
            }
            else
            {
               _loc2_ = new ClubPromoAlertView(_navigator,"${navigator.createroom.error}","${navigator.createroom.limitreached}","${navigator.createroom.vippromo}");
            }
            _loc2_.show();
         }
      }
      
      private function onFlatControllers(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1445 = (param1 as _SafeCls_902).getParser();
         _SafeCls_48.log("Got flat controllers: " + _loc2_.roomId + ", " + _loc2_.controllers.length);
         _navigator.roomSettingsCtrl.onFlatControllers(_loc2_.roomId,_loc2_.controllers);
      }
      
      private function onFlatControllerAdded(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1697 = (param1 as _SafeCls_1254).getParser();
         _SafeCls_48.log("Flat controller added: " + _loc2_.flatId + ", " + _loc2_.data.userId + ", " + _loc2_.data.userName);
         _navigator.roomSettingsCtrl.onFlatControllerAdded(_loc2_.flatId,_loc2_.data);
      }
      
      private function onFlatControllerRemoved(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1579 = (param1 as _SafeCls_1034).getParser();
         _SafeCls_48.log("Flat controller removed: " + _loc2_.flatId + ", " + _loc2_.userId);
         _navigator.roomSettingsCtrl.onFlatControllerRemoved(_loc2_.flatId,_loc2_.userId);
      }
      
      private function onBannedUsersFromRoom(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1730 = (param1 as _SafeCls_1125).getParser();
         _SafeCls_48.log("Got Banned users for room: " + _loc2_.roomId + ", " + _loc2_.bannedUsers.length);
         _navigator.roomSettingsCtrl.onBannedUsersFromRoom(_loc2_.roomId,_loc2_.bannedUsers);
      }
      
      private function onUserUnbannedFromRoom(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1717 = (param1 as _SafeCls_1278).getParser();
         _SafeCls_48.log("User was unbanned from room. User Id: " + _loc2_.userId + " Room Id: " + _loc2_.roomId);
         _navigator.roomSettingsCtrl.onUserUnbannedFromRoom(_loc2_.roomId,_loc2_.userId);
      }
      
      private function onError(param1:IMessageEvent) : void
      {
         var event:IMessageEvent = param1;
         var error:_SafeCls_647 = event as _SafeCls_647;
         if(error == null)
         {
            return;
         }
         switch(error.getParser().errorCode)
         {
            case -100002:
               _navigator.passwordInput.showRetry();
               break;
            case 4009:
               _navigator.windowManager.alert("${generic.alert.title}","${navigator.alert.need.to.be.vip}",0,function(param1:_SafeCls_5964, param2:_SafeCls_5966):void
               {
                  param1.dispose();
               });
               break;
            case 4010:
               _navigator.windowManager.alert("${generic.alert.title}","${navigator.alert.invalid_room_name}",0,function(param1:_SafeCls_5964, param2:_SafeCls_5966):void
               {
                  param1.dispose();
               });
               break;
            case 4011:
               _navigator.windowManager.alert("${generic.alert.title}","${navigator.alert.cannot_perm_ban}",0,function(param1:_SafeCls_5964, param2:_SafeCls_5966):void
               {
                  param1.dispose();
               });
               break;
            case 4013:
               _navigator.windowManager.alert("${generic.alert.title}","${navigator.alert.room_in_maintenance}",0,function(param1:_SafeCls_5964, param2:_SafeCls_5966):void
               {
                  param1.dispose();
               });
               break;
            case -100005:
               _navigator.windowManager.alert("${generic.alert.title}","${notification.nft_token_required}",0,function(param1:_SafeCls_5964, param2:_SafeCls_5966):void
               {
                  param1.dispose();
               });
         }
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
         _navigator.doorbell.showWaiting();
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
            _navigator.doorbell.hide();
         }
      }
      
      private function onRoomRating(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1834 = (param1 as _SafeCls_935).getParser();
         _navigator.data.currentRoomRating = _loc2_.rating;
         _navigator.data.canRate = _loc2_.canRate;
         this._navigator.roomInfoViewCtrl.reload();
      }
      
      private function onFlatAccessDenied(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1853 = (param1 as _SafeCls_1248).getParser();
         if(_loc2_.userName == null || _loc2_.userName == "")
         {
            _navigator.doorbell.showNoAnswer();
         }
      }
      
      private function onFriendsListFragment(param1:IMessageEvent) : void
      {
         _navigator.data.friendList.onFriendsListFragment(param1);
      }
      
      private function onFriendListUpdate(param1:IMessageEvent) : void
      {
         _navigator.data.friendList.onFriendListUpdate(param1);
         _navigator.roomSettingsCtrl.onFriendListUpdate();
      }
      
      private function onCompetitionData(param1:_SafeCls_701) : void
      {
         _navigator.data.competitionRoomsData = param1.getParser().data;
      }
      
      private function forwardToRoom(param1:int) : void
      {
         _navigator.send(new _SafeCls_720(param1,false,true));
         _navigator.trackNavigationDataPoint("Room Forward","go.roomforward","",param1);
      }
      
      private function onNoOwnedRoomsAlert(param1:_SafeCls_412) : void
      {
         _navigator.startRoomCreation();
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
               _loc2_ = new SimpleAlertView(_navigator,"${navigator.guestroomfull.title}","${navigator.guestroomfull.text}");
               _loc2_.show();
               break;
            case 2:
               _loc2_ = new SimpleAlertView(_navigator,"${room.queue.error.title}","${room.queue.error." + _loc3_.parameter + "}");
               _loc2_.show();
               break;
            case 3:
               _loc2_ = new SimpleAlertView(_navigator,"${navigator.banned.title}","${navigator.banned.text}");
               _loc2_.show();
               break;
            default:
               _loc2_ = new SimpleAlertView(_navigator,"${room.queue.error.title}","${room.queue.error.title}");
               _loc2_.show();
         }
         _navigator.send(new _SafeCls_453());
         var _loc4_:HabboToolbarEvent = new HabboToolbarEvent("HTE_TOOLBAR_CLICK");
         _loc4_.iconId = "HTIE_ICON_RECEPTION";
         _navigator.toolbar.events.dispatchEvent(_loc4_);
      }
      
      private function onEnforceRoomCategorySelection(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1903 = (param1 as _SafeCls_1242).getParser();
         _navigator.enforceCategoryCtrl.show(_loc2_.selectionType);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_171 = "_-gl"
 * @identifier _SafeCls_173 = "_-qR"
 * @identifier _SafeCls_192 = "_-b16"
 * @identifier _SafeCls_412 = "_-C2f"
 * @identifier _SafeCls_417 = "_-z1i"
 * @identifier _SafeCls_446 = "_-pc"
 * @identifier _SafeCls_453 = "_-Op"
 * @identifier _SafeCls_494 = "_-e1N"
 * @identifier _SafeCls_533 = "_-L16"
 * @identifier _SafeCls_568 = "_-65"
 * @identifier _SafeCls_574 = "_-Xg"
 * @identifier _SafeCls_606 = "_-o1D"
 * @identifier _SafeCls_610 = "_-72o"
 * @identifier _SafeCls_625 = "_-220"
 * @identifier _SafeCls_647 = "_-11r"
 * @identifier _SafeCls_649 = "_-x19"
 * @identifier _SafeCls_654 = "_-id"
 * @identifier _SafeCls_674 = "_-f1e"
 * @identifier _SafeCls_693 = "_-L2G"
 * @identifier _SafeCls_701 = "_-vn"
 * @identifier _SafeCls_707 = "_-h1k"
 * @identifier _SafeCls_720 = "_-cX"
 * @identifier _SafeCls_723 = "_-51O"
 * @identifier _SafeCls_752 = "_-11N"
 * @identifier _SafeCls_777 = "_-U1f"
 * @identifier _SafeCls_801 = "_-6k"
 * @identifier _SafeCls_816 = "_-41H"
 * @identifier _SafeCls_902 = "_-dW"
 * @identifier _SafeCls_906 = "_-X1b"
 * @identifier _SafeCls_935 = "_-Ks"
 * @identifier _SafeCls_939 = "_-d1b"
 * @identifier _SafeCls_952 = "_-QF"
 * @identifier _SafeCls_962 = "_-82E"
 * @identifier _SafeCls_988 = "_-K2w"
 * @identifier _SafeCls_1026 = "_-u1x"
 * @identifier _SafeCls_1032 = "_-M2J"
 * @identifier _SafeCls_1034 = "_-GV"
 * @identifier _SafeCls_1070 = "_-fn"
 * @identifier _SafeCls_1096 = "_-I1A"
 * @identifier _SafeCls_1125 = "_-Nc"
 * @identifier _SafeCls_1138 = "_-F1W"
 * @identifier _SafeCls_1166 = "_-n12"
 * @identifier _SafeCls_1182 = "_-n11"
 * @identifier _SafeCls_1191 = "_-v3"
 * @identifier _SafeCls_1202 = "_-5y"
 * @identifier _SafeCls_1242 = "_-ZJ"
 * @identifier _SafeCls_1248 = "_-fu"
 * @identifier _SafeCls_1254 = "_-zo"
 * @identifier _SafeCls_1269 = "_-N1r"
 * @identifier _SafeCls_1278 = "_-Ob"
 * @identifier _SafeCls_1294 = "_-61z"
 * @identifier _SafeCls_1298 = "_-D4"
 * @identifier _SafeCls_1345 = "_-11m"
 * @identifier _SafeCls_1360 = "_-91F"
 * @identifier _SafeCls_1399 = "_-V1r"
 * @identifier _SafeCls_1403 = "_-t11"
 * @identifier _SafeCls_1440 = "_-VF"
 * @identifier _SafeCls_1445 = "_-99"
 * @identifier _SafeCls_1474 = "_-11n"
 * @identifier _SafeCls_1480 = "_-29"
 * @identifier _SafeCls_1534 = "_-11L"
 * @identifier _SafeCls_1547 = "_-uT"
 * @identifier _SafeCls_1548 = "_-K2F"
 * @identifier _SafeCls_1579 = "_-A4"
 * @identifier _SafeCls_1582 = "_-Y8"
 * @identifier _SafeCls_1629 = "_-113"
 * @identifier _SafeCls_1640 = "_-Kk"
 * @identifier _SafeCls_1651 = "_-TM"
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
 * @identifier _SafeCls_1792 = "_-91Y"
 * @identifier _SafeCls_1824 = "_-v1i"
 * @identifier _SafeCls_1825 = "_-N1D"
 * @identifier _SafeCls_1834 = "_-F2v"
 * @identifier _SafeCls_1853 = "_-K2I"
 * @identifier _SafeCls_1903 = "_-71Y"
 * @identifier _SafeCls_1904 = "_-21M"
 * @identifier _SafeCls_1934 = "_-02O"
 * @identifier _SafeCls_1994 = "_-I17"
 * @identifier _SafeCls_2051 = "_-Q1y"
 * @identifier _SafeCls_2068 = "_-lc"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5964 = "_-H1p"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5969 = "_-J1P"
 * @identifier _SafeCls_6018 = "_-kc"
 * @identifier _SafePkg_156 = "_-y1G"
 * @identifier _SafePkg_162 = "_-529"
 * @identifier _SafePkg_164 = "_-M1b"
 * @identifier _SafePkg_172 = "_-l18"
 * @identifier _SafePkg_174 = "_-y1E"
 * @identifier _SafePkg_199 = "_-k1T"
 * @identifier _SafePkg_213 = "_-WL"
 * @identifier _SafePkg_220 = "_-9Z"
 * @identifier _SafePkg_243 = "_-32"
 * @identifier _SafePkg_263 = "_-g1K"
 * @identifier _SafePkg_413 = "_-UU"
 * @identifier _SafePkg_424 = "_-H1u"
 * @identifier _SafePkg_447 = "_-e19"
 * @identifier _SafePkg_1346 = "_-Q1"
 * @identifier _SafePkg_1357 = "_-HE"
 * @identifier _SafePkg_1361 = "_-sB"
 * @identifier _SafePkg_1364 = "_-K1A"
 * @identifier _SafePkg_1407 = "_-W15"
 * @identifier _SafePkg_1436 = "_-D2E"
 * @identifier _SafePkg_1496 = "_-z1w"
 */
