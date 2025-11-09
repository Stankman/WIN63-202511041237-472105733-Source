package com.sulake.habbo.notifications
{
   import _SafePkg_1494._SafeCls_1692;
   import _SafePkg_168._SafeCls_1147;
   import _SafePkg_168._SafeCls_2042;
   import _SafePkg_272._SafeCls_863;
   import _SafePkg_272._SafeCls_1163;
   import _SafePkg_272._SafeCls_1299;
   import _SafePkg_272._SafeCls_1306;
   import _SafePkg_162._SafeCls_311;
   import _SafePkg_162._SafeCls_992;
   import _SafePkg_1476.TreasureHuntWinnerInfo;
   import _SafePkg_1476._SafeCls_1837;
   import _SafePkg_1476._SafeCls_1475;
   import _SafePkg_1476._SafeCls_1895;
   import _SafePkg_1432._SafeCls_1431;
   import _SafePkg_637._SafeCls_1318;
   import _SafePkg_637._SafeCls_636;
   import _SafePkg_637._SafeCls_911;
   import _SafePkg_301._SafeCls_857;
   import _SafePkg_301._SafeCls_986;
   import _SafePkg_301._SafeCls_452;
   import _SafePkg_301._SafeCls_300;
   import _SafePkg_270._SafeCls_420;
   import _SafePkg_1357._SafeCls_1901;
   import _SafePkg_1456._SafeCls_1455;
   import _SafePkg_345.NftEmeraldConvertResultMessageEvent;
   import _SafePkg_389._SafeCls_653;
   import _SafePkg_1364._SafeCls_1548;
   import _SafePkg_226._SafeCls_804;
   import _SafePkg_164._SafeCls_723;
   import _SafePkg_1372._SafeCls_1371;
   import _SafePkg_1374._SafeCls_1612;
   import _SafePkg_1374._SafeCls_1589;
   import _SafePkg_1374._SafeCls_1384;
   import _SafePkg_1374._SafeCls_1893;
   import _SafePkg_689._SafeCls_1226;
   import _SafePkg_1351._SafeCls_1854;
   import _SafePkg_1398._SafeCls_1653;
   import _SafePkg_1398._SafeCls_1552;
   import _SafePkg_1398._SafeCls_1759;
   import _SafePkg_1398._SafeCls_1815;
   import _SafePkg_1398._SafeCls_1736;
   import _SafePkg_1398._SafeCls_1722;
   import _SafePkg_188._SafeCls_437;
   import _SafePkg_1487._SafeCls_1840;
   import _SafePkg_1487._SafeCls_1486;
   import _SafePkg_1487._SafeCls_1529;
   import _SafePkg_1487._SafeCls_1536;
   import _SafePkg_573._SafeCls_572;
   import _SafePkg_1367._SafeCls_1758;
   import _SafePkg_199._SafeCls_674;
   import _SafePkg_172._SafeCls_1325;
   import _SafePkg_1391._SafeCls_1741;
   import _SafePkg_1391._SafeCls_1976;
   import _SafePkg_1391._SafeCls_1999;
   import _SafePkg_232._SafeCls_292;
   import _SafePkg_232._SafeCls_517;
   import _SafePkg_232._SafeCls_996;
   import _SafePkg_232._SafeCls_627;
   import _SafePkg_232._SafeCls_1162;
   import _SafePkg_232._SafeCls_380;
   import _SafePkg_232._SafeCls_1053;
   import _SafePkg_232._SafeCls_231;
   import _SafePkg_232._SafeCls_690;
   import _SafePkg_1410._SafeCls_1737;
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.localization.ILocalization;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_5964;
   import com.sulake.habbo.avatar._SafeCls_5991;
   import com.sulake.habbo.avatar._SafeCls_4502;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.notifications.feed.data.GenericNotificationItemData;
   import com.sulake.habbo.notifications.singular.MOTDNotification;
   import com.sulake.habbo.utils.HabboFaceFocuser;
   import com.sulake.habbo.utils.HabboWebTools;
   import flash.display.BitmapData;
   import flash.utils.getTimer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_5969 implements _SafeCls_4502
   {
      
      private var _notifications:HabboNotifications;
      
      private var _communication:_SafeCls_59;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _bufferedTreasureHuntWinnerInfo:TreasureHuntWinnerInfo;
      
      private const CALL_FOR_HELP_NOTIFICATION_TYPE:String = "cfh.created";
      
      public function _SafeCls_5969(param1:HabboNotifications, param2:_SafeCls_59)
      {
         super();
         _notifications = param1;
         _communication = param2;
         _messageEvents = new Vector.<IMessageEvent>(0);
         addMessageEvent(new _SafeCls_1325(onRoomEnter));
         addMessageEvent(new _SafeCls_231(onClubGiftNotification));
         addMessageEvent(new _SafeCls_292(onLevelUp));
         addMessageEvent(new _SafeCls_1163(onHotelClosed));
         addMessageEvent(new _SafeCls_437(onPetReceived));
         addMessageEvent(new _SafeCls_1162(onRestoreClientMessageEvent));
         addMessageEvent(new _SafeCls_1053(onPetLevelNotification));
         addMessageEvent(new _SafeCls_986(onBanInfoMessageEvent));
         addMessageEvent(new _SafeCls_690(onNotificationDialogMessageEvent));
         addMessageEvent(new _SafeCls_996(onInfoFeedEnable));
         addMessageEvent(new _SafeCls_804(onRoomMessagesNotification));
         addMessageEvent(new _SafeCls_420(onPetRespectFailed));
         addMessageEvent(new _SafeCls_1299(onLoginFailedHotelClosed));
         addMessageEvent(new _SafeCls_857(onModCautionEvent));
         addMessageEvent(new _SafeCls_863(onHotelClosing));
         addMessageEvent(new _SafeCls_674(onRoomEnter));
         addMessageEvent(new _SafeCls_311(onAccountSafetyLockStatusChanged));
         addMessageEvent(new _SafeCls_653(onChatStyleNotification));
         addMessageEvent(new _SafeCls_300(onUserBannedMessageEvent));
         addMessageEvent(new _SafeCls_1226(onBadgeReceived));
         addMessageEvent(new _SafeCls_517(onMOTD));
         addMessageEvent(new _SafeCls_1147(onClubGiftSelected));
         addMessageEvent(new _SafeCls_911(onTreasureHuntFirstWinner));
         addMessageEvent(new _SafeCls_1318(onTreasureHuntUpdate));
         addMessageEvent(new NftEmeraldConvertResultMessageEvent(onNftEmeraldConvertResult));
         addMessageEvent(new _SafeCls_992(onRespectNotification));
         addMessageEvent(new _SafeCls_627(onActivityPointNotification));
         addMessageEvent(new _SafeCls_380(onBroadcastMessageEvent));
         addMessageEvent(new _SafeCls_1306(onHotelMaintenance));
         addMessageEvent(new _SafeCls_572(onRecyclerFinished));
         addMessageEvent(new _SafeCls_636(onTreasureHuntFail));
         addMessageEvent(new _SafeCls_452(onModMessageEvent));
         addMessageEvent(new _SafeCls_723(onUserObject));
         _notifications.activate();
      }
      
      private function getHuntName(param1:String) : String
      {
         return _notifications.localization.getLocalization("treasure_hunt." + param1 + ".name",param1);
      }
      
      private function onTreasureHuntUpdate(param1:_SafeCls_1318) : void
      {
         var _loc3_:String = null;
         var _loc2_:_SafeCls_1475 = param1.getParser();
         if(!_loc2_.isCompleted)
         {
            _loc3_ = _notifications.localization.getLocalizationWithParams("treasure_hunt.progress.desc","","current",_loc2_.stepsCompleted,"total",_loc2_.totalSteps,"hunt_name",getHuntName(_loc2_.huntId));
         }
         else
         {
            _loc3_ = _notifications.localization.getLocalizationWithParams("treasure_hunt.won.desc","","hunt_name",getHuntName(_loc2_.huntId));
         }
         _notifications.addItem(_loc3_,"treasure_hunt");
      }
      
      private function onTreasureHuntFail(param1:_SafeCls_636) : void
      {
         var _loc2_:_SafeCls_1895 = param1.getParser();
         var _loc3_:String = _notifications.localization.getLocalizationWithParams("treasure_hunt.level_fail.desc","","level",_loc2_.requiredLevel,"level_paying",_loc2_.requiredLevelPaying);
         _notifications.addItem(_loc3_,"treasure_hunt");
      }
      
      private function onTreasureHuntFirstWinner(param1:_SafeCls_911) : void
      {
         var _loc2_:_SafeCls_1837 = param1.getParser();
         _bufferedTreasureHuntWinnerInfo = _loc2_.winnerInfo;
         showTreasureHuntWinner();
      }
      
      private function showTreasureHuntWinner(param1:Boolean = false) : void
      {
         var _loc5_:TreasureHuntWinnerInfo = _bufferedTreasureHuntWinnerInfo;
         if(_loc5_ == null)
         {
            return;
         }
         var _loc3_:String = _notifications.localization.getLocalizationWithParams("treasure_hunt.winner.desc","","user_name",_loc5_.userName,"hunt_name",getHuntName(_loc5_.huntId));
         var _loc4_:_SafeCls_5991 = _notifications.avatarRenderManager.createAvatarImage(_loc5_.userFigure,"h",_loc5_.userGender,param1 ? null : this);
         var _loc2_:BitmapData = null;
         if(_loc4_ != null && !_loc4_.isPlaceholder())
         {
            _loc2_ = HabboFaceFocuser.focusUserFace(_loc4_,"head",3,1);
            _loc4_.dispose();
         }
         if(_loc4_ != null || param1)
         {
            _notifications.addItemWithBitmap(_loc3_,"treasure_hunt",_loc2_);
         }
      }
      
      public function avatarImageReady(param1:String) : void
      {
         if(_bufferedTreasureHuntWinnerInfo != null && _bufferedTreasureHuntWinnerInfo.userFigure == param1)
         {
            showTreasureHuntWinner(true);
         }
      }
      
      private function addMessageEvent(param1:IMessageEvent) : void
      {
         _messageEvents.push(_communication.addHabboConnectionMessageEvent(param1));
      }
      
      public function dispose() : void
      {
         if(_messageEvents != null && _communication != null)
         {
            for each(var _loc1_ in _messageEvents)
            {
               _communication.removeHabboConnectionMessageEvent(_loc1_);
            }
         }
         _messageEvents = null;
         _notifications = null;
         _communication = null;
      }
      
      private function useNotificationFeed() : Boolean
      {
         return _notifications.getBoolean("notification.feed.enabled");
      }
      
      private function useNotifications() : Boolean
      {
         return _notifications.getBoolean("notification.items.enabled");
      }
      
      internal function onMOTD(param1:IMessageEvent) : void
      {
         var _loc4_:GenericNotificationItemData = null;
         var _loc5_:_SafeCls_517 = param1 as _SafeCls_517;
         var _loc3_:_SafeCls_1653 = _loc5_.getParser() as _SafeCls_1653;
         if(_loc3_.messages && _loc3_.messages.length > 0)
         {
            if(useNotifications())
            {
               new MOTDNotification(_loc3_.messages,_notifications.assetLibrary,_notifications.windowManager);
            }
            if(useNotificationFeed())
            {
               for each(var _loc2_ in _loc3_.messages)
               {
                  _loc4_ = new GenericNotificationItemData();
                  _loc4_.title = _loc2_;
                  _loc4_.timeStamp = getTimer();
                  _notifications.feedController.addFeedItem(3,_loc4_);
               }
            }
         }
      }
      
      private function onLevelUp(param1:IMessageEvent) : void
      {
         var _loc4_:String = null;
         _loc4_ = "notification.new.achievement";
         var _loc2_:_SafeCls_292 = param1 as _SafeCls_292;
         var _loc3_:_SafeCls_1552 = _loc2_.getParser();
         var _loc6_:String = _notifications.localization.getBadgeName(_loc3_.data.badgeCode);
         _notifications.localization.registerParameter("notification.new.achievement","achievement_name",_loc6_);
         var _loc7_:String = _notifications.localization.getLocalization("notification.new.achievement");
         var _loc5_:BitmapData = _notifications.sessionDataManager.requestBadgeImage(_loc3_.data.badgeCode);
         _notifications.singularController.addItem(_loc7_,"achievement",_loc5_,null,_loc3_.data.badgeCode,"questengine/achievements/" + _loc3_.data.category);
      }
      
      private function onBadgeReceived(param1:IMessageEvent) : void
      {
         var _loc5_:String = null;
         _loc5_ = "notification.new.badge";
         var _loc2_:_SafeCls_1226 = param1 as _SafeCls_1226;
         var _loc3_:_SafeCls_1431 = _loc2_.getParser();
         var _loc4_:String = _notifications.localization.getBadgeName(_loc3_.badgeCode);
         _notifications.localization.registerParameter("notification.new.badge","badge_name",_loc4_);
         var _loc7_:String = _notifications.localization.getLocalization("notification.new.badge");
         var _loc6_:BitmapData = _notifications.sessionDataManager.requestBadgeImage(_loc3_.badgeCode);
         _notifications.singularController.addItem(_loc7_,"badge_received",_loc6_,null,_loc3_.badgeCode,"inventory/open/badges");
      }
      
      internal function onRespectNotification(param1:IMessageEvent) : void
      {
         var _loc3_:_SafeCls_992 = param1 as _SafeCls_992;
         if(_notifications.sessionDataManager.userId == _loc3_.userId)
         {
            _notifications.localization.registerParameter("notifications.text.respect.2","count",String(_loc3_.respectTotal));
            var _loc4_:ILocalization = _notifications.localization.getLocalizationRaw("notifications.text.respect.1");
            var _loc2_:ILocalization = _notifications.localization.getLocalizationRaw("notifications.text.respect.2");
         }
      }
      
      private function onRoomMessagesNotification(param1:_SafeCls_804) : void
      {
         var _loc2_:ILocalization = null;
         var _loc3_:_SafeCls_1371 = param1.getParser();
         _notifications.localization.registerParameter("notifications.text.room.messages.posted","room_name",_loc3_.roomName);
         _notifications.localization.registerParameter("notifications.text.room.messages.posted","messages_count",_loc3_.messageCount.toString());
         _loc2_ = _notifications.localization.getLocalizationRaw("notifications.text.room.messages.posted");
         var _loc6_:BitmapDataAsset = _notifications.assets.getAssetByName("if_icon_temp_png") as BitmapDataAsset;
         var _loc4_:BitmapData = _loc6_.content as BitmapData;
         if(_loc2_)
         {
            _notifications.singularController.addItem(_loc2_.value,"roommessagesposted",_loc4_.clone());
         }
      }
      
      private function onRecyclerFinished(param1:IMessageEvent) : void
      {
         var _loc3_:_SafeCls_1737 = (param1 as _SafeCls_572).getParser();
         if(_loc3_ == null || _loc3_.recyclerFinishedStatus != 1)
         {
            return;
         }
         var _loc2_:ILocalization = _notifications.localization.getLocalizationRaw("notifications.text.recycle.ok");
         if(_loc2_)
         {
            _notifications.singularController.addItem(_loc2_.value,"recyclerok",null);
         }
         _SafeCls_48.log("[HabboNotifications] recycle ok");
      }
      
      private function onInfoFeedEnable(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_996 = param1 as _SafeCls_996;
         if(_loc2_ != null)
         {
            _notifications.disabled = !_loc2_.enabled;
         }
      }
      
      private function onModCautionEvent(param1:IMessageEvent) : void
      {
         var _loc3_:GenericNotificationItemData = null;
         var _loc2_:_SafeCls_1893 = (param1 as _SafeCls_857).getParser();
         if(_loc2_ == null || _notifications.singularController.alertDialogManager == null)
         {
            return;
         }
         if(useNotifications())
         {
            _notifications.singularController.alertDialogManager.handleModeratorCaution(_loc2_.message,_loc2_.url);
         }
         if(useNotificationFeed())
         {
            _loc3_ = new GenericNotificationItemData();
            _loc3_.title = _loc2_.message;
            _loc3_.buttonAction = _loc2_.url;
            _loc3_.buttonCaption = _loc2_.url;
            _loc3_.timeStamp = getTimer();
            _notifications.feedController.addFeedItem(3,_loc3_);
         }
      }
      
      private function onModMessageEvent(param1:IMessageEvent) : void
      {
         var _loc3_:GenericNotificationItemData = null;
         var _loc2_:_SafeCls_1612 = (param1 as _SafeCls_452).getParser();
         if(_loc2_ == null || _notifications.singularController.alertDialogManager == null)
         {
            return;
         }
         if(useNotifications())
         {
            _notifications.singularController.alertDialogManager.handleModeratorMessage(_loc2_.message,_loc2_.url);
         }
         if(useNotificationFeed())
         {
            _loc3_ = new GenericNotificationItemData();
            _loc3_.title = _loc2_.message;
            _loc3_.buttonAction = _loc2_.url;
            _loc3_.buttonCaption = _loc2_.url;
            _loc3_.timeStamp = getTimer();
            _notifications.feedController.addFeedItem(3,_loc3_);
         }
      }
      
      private function onUserBannedMessageEvent(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1589 = (param1 as _SafeCls_300).getParser();
         if(_loc2_ == null || _notifications.singularController.alertDialogManager == null)
         {
            return;
         }
         _notifications.singularController.alertDialogManager.handleUserBannedMessage(_loc2_.message);
      }
      
      private function onBanInfoMessageEvent(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1384 = (param1 as _SafeCls_986).getParser();
         if(_loc2_ == null || _notifications.singularController.alertDialogManager == null)
         {
            return;
         }
         _notifications.singularController.alertDialogManager.handleBanInfoMessage(_loc2_.reason,_loc2_.banExpirySeconds,_loc2_.localizedReason);
      }
      
      private function onHotelClosing(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1536 = (param1 as _SafeCls_863).getParser();
         if(_loc2_ == null || _notifications.singularController.alertDialogManager == null)
         {
            return;
         }
         _notifications.singularController.alertDialogManager.handleHotelClosingMessage(_loc2_.minutesUntilClosing);
      }
      
      private function onHotelMaintenance(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1486 = (param1 as _SafeCls_1306).getParser();
         if(_loc2_ == null || _notifications.singularController.alertDialogManager == null)
         {
            return;
         }
         _notifications.singularController.alertDialogManager.handleHotelMaintenanceMessage(_loc2_.minutesUntilMaintenance,_loc2_.duration);
      }
      
      private function onHotelClosed(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1529 = (param1 as _SafeCls_1163).getParser();
         if(_loc2_ == null || _notifications.singularController.alertDialogManager == null)
         {
            return;
         }
         _notifications.singularController.alertDialogManager.handleHotelClosedMessage(_loc2_.openHour,_loc2_.openMinute,_loc2_.userThrownOutAtClose);
      }
      
      private function onLoginFailedHotelClosed(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1840 = (param1 as _SafeCls_1299).getParser();
         if(_loc2_ == null || _notifications.singularController.alertDialogManager == null)
         {
            return;
         }
         _notifications.singularController.alertDialogManager.handleLoginFailedHotelClosedMessage(_loc2_.openHour,_loc2_.openMinute);
      }
      
      private function onRestoreClientMessageEvent(param1:IMessageEvent) : void
      {
         HabboWebTools.closeWebPageAndRestoreClient();
      }
      
      private function onPetLevelNotification(param1:_SafeCls_1053) : void
      {
         var _loc2_:_SafeCls_1976 = null;
         var _loc5_:BitmapData = null;
         if(param1 == null)
         {
            return;
         }
         var _loc4_:_SafeCls_1722 = param1.getParser();
         _notifications.localization.registerParameter("notifications.text.petlevel","pet_name",_loc4_.petName);
         _notifications.localization.registerParameter("notifications.text.petlevel","level",_loc4_.level.toString());
         var _loc3_:ILocalization = _notifications.localization.getLocalizationRaw("notifications.text.petlevel");
         if(_loc3_)
         {
            _loc2_ = _loc4_.figureData;
            _loc5_ = _notifications.petImageUtility.getPetImage(_loc2_.typeId,_loc2_.paletteId,_loc2_.color);
            _notifications.singularController.addItem(_loc3_.value,"petlevel",_loc5_);
         }
      }
      
      private function onPetReceived(param1:_SafeCls_437) : void
      {
         var _loc2_:ILocalization = null;
         var _loc4_:_SafeCls_1999 = null;
         var _loc5_:BitmapData = null;
         if(param1 == null)
         {
            return;
         }
         var _loc3_:_SafeCls_1741 = param1.getParser();
         if(_loc3_.boughtAsGift)
         {
            _loc2_ = _notifications.localization.getLocalizationRaw("notifications.text.petbought");
         }
         else
         {
            _loc2_ = _notifications.localization.getLocalizationRaw("notifications.text.petreceived");
         }
         if(_loc2_)
         {
            _loc4_ = _loc3_.pet;
            _loc5_ = _notifications.petImageUtility.getPetImage(_loc4_.typeId,_loc4_.paletteId,_loc4_.color);
            _notifications.singularController.addItem(_loc2_.value,"petlevel",_loc5_);
         }
      }
      
      private function onRoomEnter(param1:IMessageEvent) : void
      {
         _notifications.singularController.showModerationDisclaimer();
      }
      
      private function onBroadcastMessageEvent(param1:IMessageEvent) : void
      {
         var _loc4_:_SafeCls_1736 = (param1 as _SafeCls_380).getParser();
         var _loc2_:String = _loc4_.messageText;
         var _loc3_:RegExp = /\\r/g;
         _loc2_ = _loc2_.replace(_loc3_,"\r");
         _notifications.windowManager.simpleAlert("${notifications.broadcast.title}","",_loc2_,"","",null,"illumina_alert_illustrations_frank_neutral_png");
      }
      
      private function onNotificationDialogMessageEvent(param1:_SafeCls_690) : void
      {
         var _loc2_:_SafeCls_1815 = param1.getParser();
         if("cfh.created" == _loc2_.type)
         {
            showCallCreatedNotification(_loc2_.parameters["message"],_loc2_.parameters["linkUrl"]);
         }
         else
         {
            _notifications.showNotification(_loc2_.type,_loc2_.parameters);
         }
      }
      
      private function showCallCreatedNotification(param1:String, param2:String) : void
      {
         var _loc3_:String = param1.replace(/\\r/g,"\r");
         if(param2 != null)
         {
            _notifications.windowManager.simpleAlert("${help.cfh.sent.title}","",_loc3_,"${help.main.faq.link.text}",param2,null,"illumina_alert_illustrations_frank_neutral_png");
         }
         else
         {
            _notifications.windowManager.simpleAlert("${help.cfh.sent.title}","",_loc3_,null,null,null,"illumina_alert_illustrations_frank_neutral_png");
         }
      }
      
      private function onPetRespectFailed(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1758 = (param1 as _SafeCls_420).getParser();
         this._notifications.localization.registerParameter("room.error.pets.respectfailed","required_age","" + _loc2_.requiredDays);
         this._notifications.localization.registerParameter("room.error.pets.respectfailed","avatar_age","" + _loc2_.avatarAgeInDays);
         _notifications.windowManager.alert("${error.title}","${room.error.pets.respectfailed}",0,onAlert);
      }
      
      public function onAlert(param1:_SafeCls_5964, param2:_SafeCls_5966) : void
      {
         if(param2.type == "WE_OK" || param2.type == "WE_CANCEL")
         {
            param1.dispose();
         }
      }
      
      private function onClubGiftNotification(param1:_SafeCls_231) : void
      {
         if(!param1)
         {
            return;
         }
         var _loc2_:_SafeCls_1759 = param1.getParser();
         if(!_loc2_)
         {
            return;
         }
         if(_loc2_.numGifts < 1)
         {
            return;
         }
         _notifications.singularController.showClubGiftNotification(_loc2_.numGifts);
      }
      
      private function onUserObject(param1:_SafeCls_723) : void
      {
         var _loc2_:_SafeCls_1548 = param1.getParser();
         if(_loc2_.accountSafetyLocked)
         {
            _notifications.singularController.showSafetyLockedNotification(_loc2_.id);
         }
      }
      
      private function onAccountSafetyLockStatusChanged(param1:_SafeCls_311) : void
      {
         var _loc2_:_SafeCls_1901 = param1.getParser();
         if(_loc2_.status == 1)
         {
            _notifications.singularController.hideSafetyLockedNotification();
         }
      }
      
      private function onClubGiftSelected(param1:_SafeCls_1147) : void
      {
         if(!param1 || !_notifications.localization)
         {
            return;
         }
         var _loc3_:_SafeCls_1854 = param1.getParser();
         if(!_loc3_)
         {
            return;
         }
         var _loc6_:Array = _loc3_.products;
         if(!_loc6_ || _loc6_.length == 0)
         {
            return;
         }
         var _loc2_:_SafeCls_2042 = _loc6_[0] as _SafeCls_2042;
         if(!_loc2_)
         {
            return;
         }
         var _loc5_:String = _notifications.localization.getLocalization("notifications.text.club_gift.received");
         var _loc4_:BitmapData = _notifications.productImageUtility.getProductImage(_loc2_.productType,_loc2_.furniClassId,_loc2_.extraParam);
         _notifications.singularController.addItem(_loc5_,"info",_loc4_);
      }
      
      private function onActivityPointNotification(param1:_SafeCls_627) : void
      {
         if(param1.change <= 0)
         {
            return;
         }
         switch(param1.type - 5)
         {
            case 0:
               var _loc3_:String = _notifications.localization.getLocalizationWithParams("notifications.text.loyalty.received","","amount",param1.change);
               var _loc2_:BitmapData = _notifications.assets.getAssetByName("if_icon_diamond_png").content as BitmapData;
               _notifications.singularController.addItem(null,"info",null.clone());
               return;
            default:
               return;
         }
      }
      
      private function onNftEmeraldConvertResult(param1:IMessageEvent) : void
      {
         var _loc2_:NftEmeraldConvertResultMessageEvent = param1 as NftEmeraldConvertResultMessageEvent;
         var _loc3_:_SafeCls_1692 = _loc2_.getParser();
         if(_loc2_ == null || _loc3_ == null)
         {
            return;
         }
         if(_loc3_.result == 0)
         {
            return;
         }
         if(_loc3_.result == 5)
         {
            _notifications.addItem(_notifications.localization.getLocalization("notification.nft.emerald_convert.not_in_collector","To convert this Emerald furni, it needs to be in your Collector Wallet"),"info");
            return;
         }
         _notifications.addItem(_notifications.localization.getLocalization("notification.nft.emerald_convert_failed"),"info");
      }
      
      private function onChatStyleNotification(param1:_SafeCls_653) : void
      {
         var _loc2_:_SafeCls_1455 = param1.getParser();
         var _loc4_:String = _notifications.localization.getLocalization(_loc2_.added ? "notification.chatstyles.added" : "notification.chatstyles.removed");
         var _loc3_:BitmapData = _notifications.freeFlowChat.chatStyleLibrary.getStyle(_loc2_.styleId).selectorPreview.clone();
         _notifications.addItemWithBitmap(_loc4_,"info",_loc3_);
      }
      
      public function get disposed() : Boolean
      {
         return false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_231 = "_-x1S"
 * @identifier _SafeCls_292 = "_-81A"
 * @identifier _SafeCls_300 = "_-h11"
 * @identifier _SafeCls_311 = "_-F2m"
 * @identifier _SafeCls_380 = "_-WU"
 * @identifier _SafeCls_420 = "_-G1"
 * @identifier _SafeCls_437 = "_-r6"
 * @identifier _SafeCls_452 = "_-d1m"
 * @identifier _SafeCls_517 = "_-IW"
 * @identifier _SafeCls_572 = "_-812"
 * @identifier _SafeCls_627 = "_-O25"
 * @identifier _SafeCls_636 = "_-W1S"
 * @identifier _SafeCls_653 = "_-22I"
 * @identifier _SafeCls_674 = "_-f1e"
 * @identifier _SafeCls_690 = "_-y12"
 * @identifier _SafeCls_723 = "_-51O"
 * @identifier _SafeCls_804 = "_-72Y"
 * @identifier _SafeCls_857 = "_-H26"
 * @identifier _SafeCls_863 = "_-123"
 * @identifier _SafeCls_911 = "_-v1b"
 * @identifier _SafeCls_986 = "_-LT"
 * @identifier _SafeCls_992 = "_-Nq"
 * @identifier _SafeCls_996 = "_-J2F"
 * @identifier _SafeCls_1053 = "_-Xi"
 * @identifier _SafeCls_1147 = "_-Da"
 * @identifier _SafeCls_1162 = "_-R1y"
 * @identifier _SafeCls_1163 = "_-FD"
 * @identifier _SafeCls_1226 = "_-f1"
 * @identifier _SafeCls_1299 = "_-On"
 * @identifier _SafeCls_1306 = "_-sU"
 * @identifier _SafeCls_1318 = "_-11"
 * @identifier _SafeCls_1325 = "_-x1o"
 * @identifier _SafeCls_1371 = "_-B1F"
 * @identifier _SafeCls_1384 = "_-M1f"
 * @identifier _SafeCls_1431 = "_-wG"
 * @identifier _SafeCls_1455 = "_-6Z"
 * @identifier _SafeCls_1475 = "_-ps"
 * @identifier _SafeCls_1486 = "_-Ck"
 * @identifier _SafeCls_1529 = "_-Mc"
 * @identifier _SafeCls_1536 = "_-ZG"
 * @identifier _SafeCls_1548 = "_-K2F"
 * @identifier _SafeCls_1552 = "_-A1"
 * @identifier _SafeCls_1589 = "_-E2n"
 * @identifier _SafeCls_1612 = "_-22c"
 * @identifier _SafeCls_1653 = "_-3P"
 * @identifier _SafeCls_1692 = "_-RU"
 * @identifier _SafeCls_1722 = "_-t1T"
 * @identifier _SafeCls_1736 = "_-PR"
 * @identifier _SafeCls_1737 = "_-b1v"
 * @identifier _SafeCls_1741 = "_-10"
 * @identifier _SafeCls_1758 = "_-42H"
 * @identifier _SafeCls_1759 = "_-M12"
 * @identifier _SafeCls_1815 = "_-P4"
 * @identifier _SafeCls_1837 = "_-DN"
 * @identifier _SafeCls_1840 = "_-A2p"
 * @identifier _SafeCls_1854 = "_-71U"
 * @identifier _SafeCls_1893 = "_-YE"
 * @identifier _SafeCls_1895 = "_-tr"
 * @identifier _SafeCls_1901 = "_-h15"
 * @identifier _SafeCls_1976 = "_-D24"
 * @identifier _SafeCls_1999 = "_-nq"
 * @identifier _SafeCls_2042 = "_-k1E"
 * @identifier _SafeCls_4502 = "_-MO"
 * @identifier _SafeCls_5964 = "_-H1p"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5969 = "_-J1P"
 * @identifier _SafeCls_5991 = "_-Ag"
 * @identifier _SafePkg_162 = "_-529"
 * @identifier _SafePkg_164 = "_-M1b"
 * @identifier _SafePkg_168 = "_-41m"
 * @identifier _SafePkg_172 = "_-l18"
 * @identifier _SafePkg_188 = "_-Zs"
 * @identifier _SafePkg_199 = "_-k1T"
 * @identifier _SafePkg_226 = "_-K21"
 * @identifier _SafePkg_232 = "_-x9"
 * @identifier _SafePkg_270 = "_-H24"
 * @identifier _SafePkg_272 = "_-41t"
 * @identifier _SafePkg_301 = "_-AE"
 * @identifier _SafePkg_345 = "_-I21"
 * @identifier _SafePkg_389 = "_-J3"
 * @identifier _SafePkg_573 = "_-c1J"
 * @identifier _SafePkg_637 = "_-82H"
 * @identifier _SafePkg_689 = "_-S1u"
 * @identifier _SafePkg_1351 = "_-VT"
 * @identifier _SafePkg_1357 = "_-HE"
 * @identifier _SafePkg_1364 = "_-K1A"
 * @identifier _SafePkg_1367 = "_-c1m"
 * @identifier _SafePkg_1372 = "_-N12"
 * @identifier _SafePkg_1374 = "_-PG"
 * @identifier _SafePkg_1391 = "_-mq"
 * @identifier _SafePkg_1398 = "_-Vr"
 * @identifier _SafePkg_1410 = "_-z1F"
 * @identifier _SafePkg_1432 = "_-81"
 * @identifier _SafePkg_1456 = "_-I1i"
 * @identifier _SafePkg_1476 = "_-52Z"
 * @identifier _SafePkg_1487 = "_-c1H"
 * @identifier _SafePkg_1494 = "_-31i"
 */
