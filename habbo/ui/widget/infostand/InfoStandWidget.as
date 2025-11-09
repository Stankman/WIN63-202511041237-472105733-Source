package com.sulake.habbo.ui.widget.infostand
{
   import _SafePkg_215._SafeCls_1047;
   import _SafePkg_215._SafeCls_383;
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime._SafeCls_53;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.handler.InfoStandWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.ui.widget.events.RoomWidgetFurniInfoUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetPetCommandsUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetPetFigureUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetPetInfoUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetRentableBotInfoUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetRoomObjectPlaceEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetRoomObjectUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetSongUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUserInfoUpdateEvent;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetRoomObjectMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetUserActionMessage;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.events.IEventDispatcher;
   import flash.events.TimerEvent;
   import flash.geom.Rectangle;
   import flash.utils.Timer;
   
   public class InfoStandWidget extends RoomWidgetBase
   {
      
      private static const PLACEMENT_PAGE_ID:int = -1;
      
      private const USER_VIEW:String = "infostand_user_view";
      
      private const _SafeStr_10802:String = "infostand_furni_view";
      
      private const PET_VIEW:String = "infostand_pet_view";
      
      private const BOT_VIEW:String = "infostand_bot_view";
      
      private const RENTABLE_BOT_VIEW:String = "infostand_rentable_bot_view";
      
      private const _SafeStr_10475:String = "infostand_jukebox_view";
      
      private const CRACKABLE_FURNI_VIEW:String = "infostand_crackable_furni_view";
      
      private const SONGDISK_VIEW:String = "infostand_songdisk_view";
      
      private var _SafeStr_7805:InfoStandFurniView;
      
      private var _SafeStr_6759:InfoStandUserView;
      
      private var _SafeStr_6865:InfoStandPetView;
      
      private var _SafeStr_7071:InfoStandBotView;
      
      private var _SafeStr_7418:InfoStandRentableBotView;
      
      private var _SafeStr_7940:InfoStandJukeboxView;
      
      private var _SafeStr_8109:InfoStandCrackableFurniView;
      
      private var _SafeStr_7959:InfoStandSongDiskView;
      
      private var _SafeStr_10951:Array;
      
      private var _SafeStr_8648:InfoStandUserData;
      
      private var _SafeStr_6596:InfoStandFurniData;
      
      private var _SafeStr_2444:InfoStandPetData;
      
      private var _SafeStr_9390:InfoStandRentableBotData;
      
      private var _SafeStr_6560:_SafeCls_5986;
      
      private var _SafeStr_6717:Timer;
      
      private var _config:_SafeCls_53;
      
      private const UPDATE_INTERVAL_MS:int = 3000;
      
      public function InfoStandWidget(param1:IRoomWidgetHandler, param2:_SafeCls_4295, param3:_SafeCls_55, param4:_SafeCls_52, param5:_SafeCls_53, param6:IHabboCatalog)
      {
         super(param1,param2,param3,param4);
         _config = param5;
         _SafeStr_7805 = new InfoStandFurniView(this,"infostand_furni_view",param6);
         _SafeStr_6759 = new InfoStandUserView(this,"infostand_user_view");
         _SafeStr_6865 = new InfoStandPetView(this,"infostand_pet_view",param6);
         _SafeStr_7071 = new InfoStandBotView(this,"infostand_bot_view");
         _SafeStr_7418 = new InfoStandRentableBotView(this,"infostand_rentable_bot_view",param6);
         _SafeStr_7940 = new InfoStandJukeboxView(this,"infostand_jukebox_view",param6);
         _SafeStr_8109 = new InfoStandCrackableFurniView(this,"infostand_crackable_furni_view",param6);
         _SafeStr_7959 = new InfoStandSongDiskView(this,"infostand_songdisk_view",param6);
         _SafeStr_8648 = new InfoStandUserData();
         _SafeStr_6596 = new InfoStandFurniData();
         _SafeStr_2444 = new InfoStandPetData();
         _SafeStr_9390 = new InfoStandRentableBotData();
         _SafeStr_6717 = new Timer(3000);
         _SafeStr_6717.addEventListener("timer",onUpdateTimer);
         mainContainer.visible = false;
         this.handler.widget = this;
      }
      
      public function get handler() : InfoStandWidgetHandler
      {
         return _SafeStr_6562 as InfoStandWidgetHandler;
      }
      
      public function get furniView() : InfoStandFurniView
      {
         return _SafeStr_7805;
      }
      
      override public function get mainWindow() : _SafeCls_5959
      {
         return mainContainer;
      }
      
      public function get config() : _SafeCls_53
      {
         return _config;
      }
      
      public function get mainContainer() : _SafeCls_5986
      {
         if(_SafeStr_6560 == null)
         {
            _SafeStr_6560 = windowManager.createWindow("infostand_main_container","",4,0,0,new Rectangle(0,0,50,100)) as _SafeCls_5986;
            _SafeStr_6560.tags.push("room_widget_infostand");
            _SafeStr_6560.background = true;
            _SafeStr_6560.color = 0;
         }
         return _SafeStr_6560;
      }
      
      public function favouriteGroupUpdated(param1:int, param2:int, param3:int, param4:String) : void
      {
         if(!userData || userData.userRoomId != param1)
         {
            return;
         }
         if(!mainContainer)
         {
            return;
         }
         var _loc5_:_SafeCls_5959 = mainContainer.findChildByName("infostand_user_view");
         if(!_loc5_ || !_loc5_.visible)
         {
            return;
         }
         _SafeStr_6759.clearGroupBadge();
         if(param2 != -1)
         {
            var _loc6_:String = handler.container.sessionDataManager.getGroupBadgeId(param2);
            userData.groupId = param2;
            userData.groupBadgeId = null;
            userData.groupName = param4;
            _SafeStr_6759.setGroupBadge(null);
         }
      }
      
      public function getXmlWindow(param1:String) : _SafeCls_5959
      {
         var _loc4_:IAsset = null;
         var _loc2_:XmlAsset = null;
         var _loc3_:_SafeCls_5959 = null;
         try
         {
            _loc4_ = assets.getAssetByName(param1);
            _loc2_ = XmlAsset(_loc4_);
            _loc3_ = windowManager.buildFromXML(XML(_loc2_.content));
         }
         catch(e:Error)
         {
            _SafeCls_48.log("[InfoStandWidget] Missing window XML: " + param1);
         }
         return _loc3_;
      }
      
      public function setRelationshipStatus(param1:int, param2:_SafeCls_58) : void
      {
         if(_SafeStr_8648.userId == param1)
         {
            _SafeStr_6759.setRelationshipStatuses(param2);
         }
      }
      
      override public function dispose() : void
      {
         if(_SafeStr_6717)
         {
            _SafeStr_6717.stop();
         }
         _SafeStr_6717 = null;
         if(_SafeStr_6759)
         {
            _SafeStr_6759.dispose();
         }
         _SafeStr_6759 = null;
         if(_SafeStr_7805)
         {
            _SafeStr_7805.dispose();
         }
         _SafeStr_7805 = null;
         if(_SafeStr_7071)
         {
            _SafeStr_7071.dispose();
         }
         _SafeStr_7071 = null;
         if(_SafeStr_7418)
         {
            _SafeStr_7418.dispose();
         }
         _SafeStr_7418 = null;
         if(_SafeStr_6865)
         {
            _SafeStr_6865.dispose();
         }
         _SafeStr_6865 = null;
         if(_SafeStr_7940)
         {
            _SafeStr_7940.dispose();
         }
         _SafeStr_7940 = null;
         if(_SafeStr_8109)
         {
            _SafeStr_8109.dispose();
         }
         _SafeStr_8109 = null;
         if(_SafeStr_7959)
         {
            _SafeStr_7959.dispose();
         }
         _SafeStr_7959 = null;
         super.dispose();
      }
      
      override public function registerUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.addEventListener("RWROUE_OBJECT_SELECTED",onRoomObjectSelected);
         param1.addEventListener("RWROUE_OBJECT_DESELECTED",onClose);
         param1.addEventListener("RWROUE_USER_REMOVED",onRoomObjectRemoved);
         param1.addEventListener("RWROUE_FURNI_REMOVED",onRoomObjectRemoved);
         param1.addEventListener("RWROUE_OBJECT_PLACED",onRoomObjectPlaced);
         param1.addEventListener("RWUIUE_OWN_USER",onUserInfo);
         param1.addEventListener("RWUIUE_PEER",onUserInfo);
         param1.addEventListener("RWUIUE_BOT",onBotInfo);
         param1.addEventListener("RWFIUE_FURNI",onFurniInfo);
         param1.addEventListener("RWRBIUE_RENTABLE_BOT",onRentableBotInfo);
         param1.addEventListener("RWPIUE_PET_INFO",onPetInfo);
         param1.addEventListener("RWPCUE_PET_COMMANDS",onPetCommands);
         param1.addEventListener("RWPCUE_OPEN_PET_TRAINING",onOpenPetTraining);
         param1.addEventListener("RWPCUE_CLOSE_PET_TRAINING",onClosePetTraining);
         param1.addEventListener("RWSUE_PLAYING_CHANGED",onSongUpdate);
         param1.addEventListener("RWSUE_DATA_RECEIVED",onSongUpdate);
         param1.addEventListener("RWPIUE_PET_FIGURE_UPDATE",onPetFigureUpdate);
         super.registerUpdateEvents(param1);
      }
      
      override public function unregisterUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.removeEventListener("RWROUE_OBJECT_SELECTED",onRoomObjectSelected);
         param1.removeEventListener("RWROUE_OBJECT_DESELECTED",onClose);
         param1.removeEventListener("RWROUE_USER_REMOVED",onRoomObjectRemoved);
         param1.removeEventListener("RWROUE_FURNI_REMOVED",onRoomObjectRemoved);
         param1.removeEventListener("RWROUE_OBJECT_PLACED",onRoomObjectPlaced);
         param1.removeEventListener("RWUIUE_OWN_USER",onUserInfo);
         param1.removeEventListener("RWUIUE_PEER",onUserInfo);
         param1.removeEventListener("RWUIUE_BOT",onBotInfo);
         param1.removeEventListener("RWFIUE_FURNI",onFurniInfo);
         param1.removeEventListener("RWPIUE_PET_INFO",onPetInfo);
         param1.removeEventListener("RWPCUE_PET_COMMANDS",onPetCommands);
         param1.removeEventListener("RWPCUE_OPEN_PET_TRAINING",onOpenPetTraining);
         param1.removeEventListener("RWPCUE_CLOSE_PET_TRAINING",onClosePetTraining);
         param1.removeEventListener("RWSUE_PLAYING_CHANGED",onSongUpdate);
         param1.removeEventListener("RWSUE_DATA_RECEIVED",onSongUpdate);
         param1.removeEventListener("RWPIUE_PET_FIGURE_UPDATE",onPetFigureUpdate);
      }
      
      public function get rentableBotData() : InfoStandRentableBotData
      {
         return _SafeStr_9390;
      }
      
      public function get userData() : InfoStandUserData
      {
         return _SafeStr_8648;
      }
      
      public function get furniData() : InfoStandFurniData
      {
         return _SafeStr_6596;
      }
      
      public function get petData() : InfoStandPetData
      {
         return _SafeStr_2444;
      }
      
      private function onUpdateTimer(param1:TimerEvent) : void
      {
         if(_SafeStr_6865 == null)
         {
            return;
         }
         messageListener.processWidgetMessage(new RoomWidgetUserActionMessage("RWUAM_REQUEST_PET_UPDATE",_SafeStr_6865.getCurrentPetId()));
      }
      
      private function onUserInfo(param1:RoomWidgetUserInfoUpdateEvent) : void
      {
         userData.setData(param1);
         _SafeStr_6759.update(param1);
         selectView("infostand_user_view");
         if(_SafeStr_6717)
         {
            _SafeStr_6717.stop();
         }
      }
      
      private function onBotInfo(param1:RoomWidgetUserInfoUpdateEvent) : void
      {
         userData.setData(param1);
         _SafeStr_7071.update(param1);
         selectView("infostand_bot_view");
         if(_SafeStr_6717)
         {
            _SafeStr_6717.stop();
         }
      }
      
      private function onRentableBotInfo(param1:RoomWidgetRentableBotInfoUpdateEvent) : void
      {
         rentableBotData.setData(param1);
         _SafeStr_7418.update(param1);
         selectView("infostand_rentable_bot_view");
         if(_SafeStr_6717)
         {
            _SafeStr_6717.stop();
         }
      }
      
      private function onFurniInfo(param1:RoomWidgetFurniInfoUpdateEvent) : void
      {
         furniData.setData(param1);
         if(param1.extraParam == "RWEIEP_JUKEBOX")
         {
            _SafeStr_7940.update(param1);
            selectView("infostand_jukebox_view");
         }
         else if(param1.extraParam.indexOf("RWEIEP_SONGDISK") != -1)
         {
            _SafeStr_7959.update(param1);
            selectView("infostand_songdisk_view");
         }
         else if(param1.extraParam.indexOf("RWEIEP_CRACKABLE_FURNI") != -1)
         {
            _SafeStr_8109.update(param1);
            selectView("infostand_crackable_furni_view");
         }
         else
         {
            _SafeStr_7805.update(param1);
            selectView("infostand_furni_view");
         }
         if(_SafeStr_6717)
         {
            _SafeStr_6717.stop();
         }
      }
      
      private function onPetInfo(param1:RoomWidgetPetInfoUpdateEvent) : void
      {
         petData.setData(param1);
         userData.petRespectLeft = param1.petRespectLeft;
         _SafeStr_6865.update(petData);
         selectView("infostand_pet_view");
         if(_SafeStr_6717)
         {
            _SafeStr_6717.start();
         }
      }
      
      private function onPetFigureUpdate(param1:RoomWidgetPetFigureUpdateEvent) : void
      {
         _SafeStr_6865.updateImage(param1.petId,param1.image);
      }
      
      private function onPetCommands(param1:RoomWidgetPetCommandsUpdateEvent) : void
      {
         var _loc2_:Array = param1.allCommands;
         var _loc3_:Array = param1.enabledCommands;
         if(petData.type == 0 && !_config.getBoolean("nest.breeding.dog.enabled") || petData.type == 1 && !_config.getBoolean("nest.breeding.cat.enabled") || petData.type == 5 && !_config.getBoolean("nest.breeding.pig.enabled"))
         {
            if(_loc2_.indexOf(46) != -1)
            {
               _loc2_.splice(_loc2_.indexOf(46),1);
            }
            if(_loc3_.indexOf(46) != -1)
            {
               _loc3_.splice(_loc3_.indexOf(46),1);
            }
         }
         _SafeStr_6865.updateEnabledTrainingCommands(param1.id,new CommandConfiguration(param1.allCommands,param1.enabledCommands));
      }
      
      private function onOpenPetTraining(param1:RoomWidgetUpdateEvent) : void
      {
         _SafeStr_6865.openTrainView();
      }
      
      private function onClosePetTraining(param1:RoomWidgetUpdateEvent) : void
      {
         _SafeStr_6865.closeTrainView();
      }
      
      public function updateUserData(param1:int, param2:String, param3:int, param4:String, param5:Boolean) : void
      {
         if(param1 != userData.userId)
         {
            return;
         }
         if(userData.isBot())
         {
            _SafeStr_7071.setFigure(param2);
         }
         else
         {
            _SafeStr_6759.setFigure(param2);
            _SafeStr_6759.setMotto(param4,param5);
            if(handler.isActivityDisplayEnabled)
            {
               _SafeStr_6759.achievementScore = param3;
            }
         }
      }
      
      public function refreshBadges(param1:int, param2:Array) : void
      {
         if(param1 != userData.userId)
         {
            return;
         }
         userData.badges = param2;
         if(userData.isBot())
         {
            _SafeStr_7071.clearBadges();
         }
         else
         {
            _SafeStr_6759.clearBadges();
         }
         for each(var _loc3_ in param2)
         {
            refreshBadge(_loc3_);
         }
      }
      
      public function refreshBadge(param1:String) : void
      {
         var _loc2_:int = int(userData.badges.indexOf(param1));
         if(_loc2_ >= 0)
         {
            if(userData.isBot())
            {
               _SafeStr_7071.setBadge(_loc2_,param1);
            }
            else
            {
               _SafeStr_6759.setBadge(_loc2_,param1);
            }
            return;
         }
         if(param1 == userData.groupBadgeId)
         {
            _SafeStr_6759.setGroupBadge(param1);
         }
      }
      
      private function onRoomObjectPlaced(param1:RoomWidgetRoomObjectPlaceEvent) : void
      {
         if(param1.placementSource == "info_stand")
         {
            if(!param1.placedInRoom)
            {
               return;
            }
            switch(param1.category - 10)
            {
               case 0:
                  if(!param1.placedOnFloor)
                  {
                     return;
                  }
                  handler.container.connection.send(new _SafeCls_383(-1,furniData.bcOfferId,furniData.extraParam,param1.x,param1.y,param1.direction));
                  break;
               case 10:
                  if(!param1.placedOnWall)
                  {
                     return;
                  }
                  handler.container.connection.send(new _SafeCls_1047(-1,furniData.bcOfferId,furniData.extraParam,param1.wallLocation));
            }
            requestItemToMover();
         }
      }
      
      public function requestItemToMover() : void
      {
         var _loc1_:IRoomEngine = handler.container.roomEngine;
         _loc1_.initializeRoomObjectInsert("info_stand",-furniData.bcOfferId,furniData.category,furniData.classId,furniData.extraParam,null,-1,-1,null,true);
      }
      
      private function onRoomObjectSelected(param1:RoomWidgetRoomObjectUpdateEvent) : void
      {
         var _loc2_:RoomWidgetRoomObjectMessage = new RoomWidgetRoomObjectMessage("RWROM_GET_OBJECT_INFO",param1.id,param1.category);
         messageListener.processWidgetMessage(_loc2_);
      }
      
      private function onRoomObjectRemoved(param1:RoomWidgetRoomObjectUpdateEvent) : void
      {
         var _loc2_:* = false;
         switch(param1.type)
         {
            case "RWROUE_FURNI_REMOVED":
               _loc2_ = param1.id == _SafeStr_6596.id;
               break;
            case "RWROUE_USER_REMOVED":
               if(_SafeStr_6759 != null && _SafeStr_6759.window != null && Boolean(_SafeStr_6759.window.visible))
               {
                  _loc2_ = param1.id == _SafeStr_8648.userRoomId;
                  break;
               }
               if(_SafeStr_6865 != null && _SafeStr_6865.window != null && Boolean(_SafeStr_6865.window.visible))
               {
                  _loc2_ = param1.id == _SafeStr_2444.roomIndex;
                  break;
               }
               if(_SafeStr_7071 != null && _SafeStr_7071.window != null && Boolean(_SafeStr_7071.window.visible))
               {
                  _loc2_ = param1.id == _SafeStr_8648.userRoomId;
                  break;
               }
               if(_SafeStr_7418 != null && _SafeStr_7418.window != null && Boolean(_SafeStr_7418.window.visible))
               {
                  _loc2_ = param1.id == _SafeStr_9390.userRoomId;
               }
         }
         if(_loc2_)
         {
            close();
         }
      }
      
      private function onSongUpdate(param1:RoomWidgetSongUpdateEvent) : void
      {
         _SafeStr_7940.updateSongInfo(param1);
         _SafeStr_7959.updateSongInfo(param1);
      }
      
      public function close() : void
      {
         hideChildren();
         if(_SafeStr_6717)
         {
            _SafeStr_6717.stop();
         }
      }
      
      private function onClose(param1:RoomWidgetRoomObjectUpdateEvent) : void
      {
         close();
         if(_SafeStr_6717)
         {
            _SafeStr_6717.stop();
         }
      }
      
      private function hideChildren() : void
      {
         var _loc1_:int = 0;
         if(_SafeStr_6560 != null)
         {
            _loc1_ = 0;
            while(_loc1_ < _SafeStr_6560.numChildren)
            {
               _SafeStr_6560.getChildAt(_loc1_).visible = false;
               _loc1_++;
            }
         }
      }
      
      public function isFurniViewVisible() : Boolean
      {
         var _loc1_:_SafeCls_5959 = null;
         if(_SafeStr_6560 != null)
         {
            _loc1_ = _SafeStr_6560.getChildByName("infostand_furni_view") as _SafeCls_5959;
            if(_loc1_ != null)
            {
               return _loc1_.visible;
            }
         }
         return false;
      }
      
      private function selectView(param1:String) : void
      {
         hideChildren();
         var _loc2_:_SafeCls_5959 = mainContainer.getChildByName(param1) as _SafeCls_5959;
         if(_loc2_ == null)
         {
            return;
         }
         _loc2_.visible = true;
         mainContainer.visible = true;
         mainContainer.width = _loc2_.width;
         mainContainer.height = _loc2_.height;
      }
      
      public function refreshContainer() : void
      {
         var _loc2_:_SafeCls_5959 = null;
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < mainContainer.numChildren)
         {
            _loc2_ = mainContainer.getChildAt(_loc1_);
            if(_loc2_.visible)
            {
               mainContainer.width = _loc2_.width;
               mainContainer.height = _loc2_.height;
            }
            _loc1_++;
         }
      }
      
      override public function release() : void
      {
         close();
         super.release();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_53 = "_-pa"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_383 = "_-X9"
 * @identifier _SafeCls_1047 = "_-Lb"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafePkg_215 = "_-2u"
 * @identifier _SafeStr_2444 = "_-S1P"
 * @identifier _SafeStr_6560 = "_-J2f"
 * @identifier _SafeStr_6562 = "_-61m"
 * @identifier _SafeStr_6596 = "_-v1B"
 * @identifier _SafeStr_6717 = "_-X11"
 * @identifier _SafeStr_6759 = "_-72f"
 * @identifier _SafeStr_6865 = "_-91n"
 * @identifier _SafeStr_7071 = "_-j16"
 * @identifier _SafeStr_7418 = "_-41u"
 * @identifier _SafeStr_7805 = "_-B4"
 * @identifier _SafeStr_7940 = "_-91X"
 * @identifier _SafeStr_7959 = "_-H7"
 * @identifier _SafeStr_8109 = "_-fi"
 * @identifier _SafeStr_8648 = "_-A1s"
 * @identifier _SafeStr_9390 = "_-a1S"
 * @identifier _SafeStr_10475 = "_-o1p"
 * @identifier _SafeStr_10802 = "_-71n"
 * @identifier _SafeStr_10951 = "_-B1C"
 */
