package com.sulake.habbo.ui.widget.avatarinfo
{
   import _SafePkg_432._SafeCls_901;
   import _SafePkg_601._SafeCls_1193;
   import _SafePkg_601._SafeCls_600;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_53;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_5964;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.friendlist._SafeCls_4501;
   import com.sulake.habbo.inventory.events.HabboInventoryEffectsEvent;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.room.events.RoomEngineObjectEvent;
   import com.sulake.habbo.roomevents.IHabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.events.WiredUserClickHandledEvent;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.session._SafeCls_6113;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.handler.AvatarInfoWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.ui.widget.avatarinfo.botskills.BotChangeNameConfiguration;
   import com.sulake.habbo.ui.widget.avatarinfo.botskills.BotChatterMarkovConfiguration;
   import com.sulake.habbo.ui.widget.avatarinfo.botskills.BotSkillConfigurationViewBase;
   import com.sulake.habbo.ui.widget.avatarinfo.botskills._SafeCls_6178;
   import com.sulake.habbo.ui.widget.contextmenu.ContextInfoView;
   import com.sulake.habbo.ui.widget.contextmenu._SafeCls_6004;
   import com.sulake.habbo.ui.widget.events.ConfirmPetBreedingPetData;
   import com.sulake.habbo.ui.widget.events.RoomWidgetAvatarInfoEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetConfirmPetBreedingEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetConfirmPetBreedingResultEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetPetBreedingEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetPetBreedingResultEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetPetInfoUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetPetLevelUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetPetStatusUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetRentableBotForceOpenContextMenuEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetRentableBotInfoUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetRentableBotSkillListUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetRoomObjectNameEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetRoomObjectUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUserInfoUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUserLocationUpdateEvent;
   import com.sulake.habbo.ui.widget.events.UseProductItem;
   import com.sulake.habbo.ui.widget.memenu._SafeCls_6146;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetGetObjectLocationMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetRoomObjectMessage;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.object.IRoomObjectModel;
   import com.sulake.room.utils.RoomEnterEffect;
   import flash.events.IEventDispatcher;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   
   public class AvatarInfoWidget extends RoomWidgetBase implements _SafeCls_75, _SafeCls_6004
   {
      
      private static const EFFECT_TYPE_RIDE:int = 77;
      
      private static const EFFECT_TYPE_DEEP_WATER:int = 29;
      
      private static const EFFECT_TYPE_SHALLOW_WATER:int = 30;
      
      private static const _SafeStr_10893:int = 185;
      
      private static const AVATAR_HIGHLIGHT_DURATION_MSEC:int = 5000;
      
      private static const _SafeStr_10317:String = "avatar";
      
      private static const _SafeStr_10261:String = "use_minimized_own_avatar_menu";
      
      private var _SafeStr_6578:_SafeCls_54;
      
      private var _SafeStr_2343:_SafeCls_53;
      
      private var _SafeStr_6543:AvatarContextInfoButtonView;
      
      private var _SafeStr_6777:DecorateModeView;
      
      private var _SafeStr_4000:Boolean = false;
      
      private var _SafeStr_8016:Boolean = false;
      
      private var _SafeStr_7640:Boolean = false;
      
      private var _SafeStr_7973:Timer;
      
      private var _SafeStr_8773:_SafeCls_6259;
      
      private var _SafeStr_6739:_SafeCls_6236;
      
      private var _SafeStr_7036:PetInfoData;
      
      private var _SafeStr_8774:int = -1;
      
      private var _SafeStr_10223:Boolean = true;
      
      private var _SafeStr_7451:AvatarContextInfoButtonView;
      
      private var _cachedOwnAvatarMenu:OwnAvatarMenuView;
      
      private var _SafeStr_7251:AvatarMenuView;
      
      private var _SafeStr_7337:RentableBotMenuView;
      
      private var _SafeStr_8083:OwnPetMenuView;
      
      private var _SafeStr_7262:PetMenuView;
      
      private var _SafeStr_8028:NewUserHelpView;
      
      private var _SafeStr_6911:_SafeCls_58;
      
      private var _SafeStr_7048:_SafeCls_58;
      
      private var _SafeStr_7004:_SafeCls_58;
      
      private var _SafeStr_6820:UseProductConfirmationView;
      
      private var _SafeStr_6827:BreedMonsterPlantsConfirmationView;
      
      private var _SafeStr_7060:ConfirmPetBreedingView;
      
      private var _SafeStr_6794:BreedPetsResultView;
      
      private var _breedingConfirmationAlert:_SafeCls_5964;
      
      private var _SafeStr_8742:int = -1;
      
      private var _SafeStr_8270:int = -1;
      
      private var _SafeStr_9560:Boolean = false;
      
      private var _handlePetInfo:Boolean = true;
      
      private var _catalog:IHabboCatalog;
      
      private var _roomEvents:IHabboUserDefinedRoomEvents;
      
      private var _SafeStr_7193:_SafeCls_58 = new _SafeCls_58();
      
      private var _SafeStr_7709:_SafeCls_58 = new _SafeCls_58();
      
      private var _SafeStr_9329:NestBreedingSuccessView;
      
      private var _SafeStr_7746:int;
      
      private var _buttonsSetup:Function;
      
      public function AvatarInfoWidget(param1:IRoomWidgetHandler, param2:_SafeCls_4295, param3:_SafeCls_55, param4:_SafeCls_53, param5:_SafeCls_52, param6:_SafeCls_54, param7:IHabboCatalog, param8:IHabboUserDefinedRoomEvents)
      {
         super(param1,param2,param3,param5);
         _SafeStr_6578 = param6;
         _catalog = param7;
         _roomEvents = param8;
         _SafeStr_2343 = param4;
         _SafeStr_8773 = new _SafeCls_6259();
         _SafeStr_7036 = new PetInfoData();
         _SafeStr_6739 = null;
         _SafeStr_6911 = new _SafeCls_58();
         _SafeStr_7048 = new _SafeCls_58();
         _SafeStr_7004 = new _SafeCls_58();
         this.handler.roomEngine.events.addEventListener("REOE_ADDED",onRoomObjectAdded);
         this.handler.roomEngine.events.addEventListener("REOE_REMOVED",onRoomObjectRemoved);
         this.handler.container.inventory.events.addEventListener("HIEE_EFFECTS_CHANGED",onEffectsChanged);
         this.handler.container.userDefinedRoomEvents.events.addEventListener("WIRED_USER_CLICK_HANDLED",onUserClickHandledEvent);
         this.handler.widget = this;
      }
      
      public function get component() : _SafeCls_54
      {
         return _SafeStr_6578;
      }
      
      public function get handler() : AvatarInfoWidgetHandler
      {
         return _SafeStr_6562 as AvatarInfoWidgetHandler;
      }
      
      public function get configuration() : _SafeCls_53
      {
         return _SafeStr_2343;
      }
      
      public function get localization() : _SafeCls_52
      {
         return _SafeStr_2157;
      }
      
      public function set handlePetInfo(param1:Boolean) : void
      {
         _handlePetInfo = param1;
      }
      
      private function onRoomObjectAdded(param1:RoomEngineObjectEvent) : void
      {
         var _loc2_:_SafeCls_6113 = null;
         var _loc3_:_SafeCls_4501 = null;
         if(param1.category == 100 && handler != null && handler.roomSession != null)
         {
            _loc2_ = handler.roomSession.userDataManager.getUserDataByIndex(param1.objectId);
            _loc3_ = handler.friendList;
            if(_loc2_ && _loc3_)
            {
               if(handler.friendList.getFriendNames().indexOf(_loc2_.name) > -1)
               {
                  showUserName(_loc2_,param1.objectId);
               }
            }
         }
      }
      
      private function onRoomObjectRemoved(param1:RoomEngineObjectEvent) : void
      {
         var _loc6_:int = 0;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc3_:Array = null;
         if(param1.category == 100)
         {
            for each(var _loc2_ in _SafeStr_6911)
            {
               if(_loc2_.objectId == param1.objectId)
               {
                  removeView(_loc2_,false);
               }
            }
            _loc4_ = [];
            for each(var _loc8_ in _SafeStr_7004)
            {
               _loc6_ = _loc8_.requestRoomObjectId;
               if(_loc6_ == _loc5_)
               {
                  _loc4_.push(_loc8_);
               }
            }
            for each(_loc8_ in _loc4_)
            {
               removeView(_loc8_,false);
            }
            if(_SafeStr_6827 != null)
            {
               if(param1.objectId == _SafeStr_6827.requestRoomObjectId || param1.objectId == _SafeStr_6827.targetRoomObjectId)
               {
                  removeBreedMonsterPlantsConfirmationView();
               }
            }
            if(_SafeStr_7060 != null)
            {
               if(param1.objectId == _SafeStr_7060.requestRoomObjectId || param1.objectId == _SafeStr_7060.targetRoomObjectId)
               {
                  removeConfirmPetBreedingView();
               }
            }
            if(_SafeStr_6820 != null)
            {
               if(param1.objectId == _SafeStr_6820.requestObjectId || param1.objectId == _SafeStr_6820.targetRoomObjectId)
               {
                  removeUseProductConfirmationView();
               }
            }
         }
         if(param1.category == 10)
         {
            _loc5_ = param1.objectId;
            if(_SafeStr_6820 != null)
            {
               if(_SafeStr_6820.requestObjectId == _loc5_)
               {
                  removeUseProductConfirmationView();
               }
            }
            if(_SafeStr_6794 != null)
            {
               _SafeStr_6794.roomObjectRemoved(_loc5_);
            }
            _loc3_ = [];
            for each(var _loc7_ in _SafeStr_7048)
            {
               _loc6_ = _loc7_.requestRoomObjectId;
               if(_loc6_ == _loc5_)
               {
                  _loc3_.push(_loc7_);
               }
            }
            for each(_loc7_ in _loc3_)
            {
               removeView(_loc7_,false);
            }
         }
      }
      
      public function showUseProductMenuForItems(param1:Array) : void
      {
         var _loc3_:_SafeCls_6113 = null;
         removeUseProductViews();
         removeUseProductConfirmationView();
         removeBreedMonsterPlantsConfirmationView();
         for each(var _loc2_ in param1)
         {
            _loc3_ = handler.roomSession.userDataManager.getUserDataByIndex(_loc2_.id);
            showUseProductMenu(_loc3_,_loc2_);
         }
      }
      
      public function showBreedPetMenuForItems(param1:Array) : void
      {
         var _loc3_:_SafeCls_6113 = null;
         removeBreedPetViews();
         removeUseProductConfirmationView();
         removeBreedMonsterPlantsConfirmationView();
         for each(var _loc2_ in param1)
         {
            _loc3_ = handler.roomSession.userDataManager.getUserDataByIndex(_loc2_.id);
            showBreedPetMenu(_loc3_,_loc2_);
         }
      }
      
      private function onEffectsChanged(param1:HabboInventoryEffectsEvent) : void
      {
         if(_SafeStr_6543 is OwnAvatarMenuView)
         {
            (_SafeStr_6543 as OwnAvatarMenuView).updateButtons();
         }
      }
      
      private function getOwnCharacterInfo() : void
      {
         messageListener.processWidgetMessage(new RoomWidgetRoomObjectMessage("RWROM_GET_OWN_CHARACTER_INFO",0,0));
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         removeAvatarHighlightTimer();
         for each(var _loc1_ in _SafeStr_6911)
         {
            _loc1_.dispose();
         }
         _SafeStr_6911 = null;
         for each(var _loc2_ in _SafeStr_7048)
         {
            _loc2_.dispose();
         }
         _SafeStr_7048 = null;
         for each(var _loc4_ in _SafeStr_7004)
         {
            _loc4_.dispose();
         }
         _SafeStr_7004 = null;
         if(_SafeStr_6578)
         {
            _SafeStr_6578.removeUpdateReceiver(this);
            _SafeStr_6578 = null;
         }
         if(_SafeStr_7451)
         {
            _SafeStr_7451.dispose();
            _SafeStr_7451 = null;
         }
         if(_SafeStr_7251)
         {
            _SafeStr_7251.dispose();
            _SafeStr_7251 = null;
         }
         if(_cachedOwnAvatarMenu)
         {
            _cachedOwnAvatarMenu.dispose();
            _cachedOwnAvatarMenu = null;
         }
         if(_SafeStr_7337)
         {
            _SafeStr_7337.dispose();
            _SafeStr_7337 = null;
         }
         if(_SafeStr_7262)
         {
            _SafeStr_7262.dispose();
            _SafeStr_7262 = null;
         }
         if(_SafeStr_6543)
         {
            if(!_SafeStr_6543.disposed)
            {
               _SafeStr_6543.dispose();
               _SafeStr_6543 = null;
            }
         }
         if(_SafeStr_6777)
         {
            _SafeStr_6777.dispose();
            _SafeStr_6777 = null;
         }
         if(_SafeStr_6820)
         {
            _SafeStr_6820.dispose();
            _SafeStr_6820 = null;
         }
         removeBreedMonsterPlantsConfirmationView();
         removeConfirmPetBreedingView();
         if(_SafeStr_6794)
         {
            _SafeStr_6794.dispose();
            _SafeStr_6794 = null;
         }
         if(_breedingConfirmationAlert)
         {
            _breedingConfirmationAlert.dispose();
            _breedingConfirmationAlert = null;
         }
         if(_SafeStr_7193)
         {
            for each(var _loc3_ in _SafeStr_7193.getKeys())
            {
               BotSkillConfigurationViewBase(_SafeStr_7193.getValue(_loc3_)).dispose();
            }
            _SafeStr_7193.dispose();
            _SafeStr_7193 = null;
         }
         if(_SafeStr_7709 && _SafeStr_7709.length > 0)
         {
            _SafeStr_7709.dispose();
            _SafeStr_7709 = null;
         }
         handler.roomEngine.events.removeEventListener("REOE_ADDED",onRoomObjectAdded);
         handler.roomEngine.events.removeEventListener("REOE_REMOVED",onRoomObjectRemoved);
         handler.container.inventory.events.removeEventListener("HIEE_EFFECTS_CHANGED",onEffectsChanged);
         _SafeStr_6543 = null;
         _SafeStr_2343 = null;
         super.dispose();
      }
      
      public function close() : void
      {
         removeView(_SafeStr_6543,false);
      }
      
      override public function registerUpdateEvents(param1:IEventDispatcher) : void
      {
         if(!param1)
         {
            return;
         }
         param1.addEventListener("RWRBFOCME_OPEN",updateEventHandler);
         param1.addEventListener("RWRBSLUE_SKILL_LIST",updateEventHandler);
         param1.addEventListener("RWRBIUE_RENTABLE_BOT",updateEventHandler);
         param1.addEventListener("RWAIE_AVATAR_INFO",updateEventHandler);
         param1.addEventListener("RWUIUE_OWN_USER",updateEventHandler);
         param1.addEventListener("RWUIUE_PEER",updateEventHandler);
         param1.addEventListener("RWROUE_FURNI_ADDED",updateEventHandler);
         param1.addEventListener("RWROUE_OBJECT_SELECTED",updateEventHandler);
         param1.addEventListener("RWROUE_OBJECT_DESELECTED",updateEventHandler);
         param1.addEventListener("RWFIUE_FURNI",updateEventHandler);
         param1.addEventListener("RWUIUE_BOT",updateEventHandler);
         param1.addEventListener("RWPIUE_PET_INFO",updateEventHandler);
         param1.addEventListener("rwudue_user_data_updated",updateEventHandler);
         param1.addEventListener("RWROUE_USER_REMOVED",updateEventHandler);
         param1.addEventListener("RWREUE_NORMAL_MODE",updateEventHandler);
         param1.addEventListener("RWREUE_GAME_MODE",updateEventHandler);
         param1.addEventListener("RWONE_TYPE",updateEventHandler);
         param1.addEventListener("RWROUE_OBJECT_ROLL_OVER",updateEventHandler);
         param1.addEventListener("RWROUE_OBJECT_ROLL_OUT",updateEventHandler);
         param1.addEventListener("RWPIUE_PET_STATUS_UPDATE",updateEventHandler);
         param1.addEventListener("RWPLUE_PET_LEVEL_UPDATE",updateEventHandler);
         param1.addEventListener("RWPBRE_PET_BREEDING_RESULT",updateEventHandler);
         param1.addEventListener("RWPPBE_PET_BREEDING_",updateEventHandler);
         param1.addEventListener("RWIUM_INVENTORY_UPDATED",updateEventHandler);
         param1.addEventListener("RWPPBE_CONFIRM_PET_BREEDING_",updateEventHandler);
         param1.addEventListener("RWPPBE_CONFIRM_PET_BREEDING_RESULT",updateEventHandler);
         super.registerUpdateEvents(param1);
      }
      
      override public function unregisterUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.removeEventListener("RWRBFOCME_OPEN",updateEventHandler);
         param1.removeEventListener("RWRBSLUE_SKILL_LIST",updateEventHandler);
         param1.removeEventListener("RWRBIUE_RENTABLE_BOT",updateEventHandler);
         param1.removeEventListener("RWAIE_AVATAR_INFO",updateEventHandler);
         param1.removeEventListener("RWUIUE_OWN_USER",updateEventHandler);
         param1.removeEventListener("RWUIUE_PEER",updateEventHandler);
         param1.removeEventListener("RWROUE_FURNI_ADDED",updateEventHandler);
         param1.removeEventListener("RWROUE_OBJECT_SELECTED",updateEventHandler);
         param1.removeEventListener("RWROUE_OBJECT_DESELECTED",updateEventHandler);
         param1.removeEventListener("RWFIUE_FURNI",updateEventHandler);
         param1.removeEventListener("RWUIUE_BOT",updateEventHandler);
         param1.removeEventListener("RWPIUE_PET_INFO",updateEventHandler);
         param1.removeEventListener("rwudue_user_data_updated",updateEventHandler);
         param1.removeEventListener("RWROUE_USER_REMOVED",updateEventHandler);
         param1.removeEventListener("RWREUE_NORMAL_MODE",updateEventHandler);
         param1.removeEventListener("RWREUE_GAME_MODE",updateEventHandler);
         param1.removeEventListener("RWONE_TYPE",updateEventHandler);
         param1.removeEventListener("RWROUE_OBJECT_ROLL_OUT",updateEventHandler);
         param1.removeEventListener("RWROUE_OBJECT_ROLL_OUT",updateEventHandler);
         param1.removeEventListener("RWPIUE_PET_STATUS_UPDATE",updateEventHandler);
         param1.removeEventListener("RWPLUE_PET_LEVEL_UPDATE",updateEventHandler);
         param1.removeEventListener("RWPBRE_PET_BREEDING_RESULT",updateEventHandler);
         param1.removeEventListener("RWPPBE_PET_BREEDING_",updateEventHandler);
         param1.removeEventListener("RWIUM_INVENTORY_UPDATED",updateEventHandler);
         param1.removeEventListener("RWPPBE_CONFIRM_PET_BREEDING_",updateEventHandler);
         param1.removeEventListener("RWPPBE_CONFIRM_PET_BREEDING_RESULT",updateEventHandler);
      }
      
      private function updateEventHandler(param1:RoomWidgetUpdateEvent) : void
      {
         var _loc12_:RoomWidgetAvatarInfoEvent = null;
         var _loc8_:RoomWidgetPetStatusUpdateEvent = null;
         var _loc3_:_SafeCls_6113 = null;
         var _loc22_:RoomWidgetPetLevelUpdateEvent = null;
         var _loc27_:_SafeCls_6113 = null;
         var _loc2_:RoomWidgetPetBreedingResultEvent = null;
         var _loc4_:BreedPetsResultData = null;
         var _loc14_:BreedPetsResultData = null;
         var _loc20_:RoomWidgetPetBreedingEvent = null;
         var _loc7_:int = 0;
         var _loc25_:int = 0;
         var _loc16_:RoomWidgetConfirmPetBreedingEvent = null;
         var _loc15_:RoomWidgetConfirmPetBreedingResultEvent = null;
         var _loc9_:RoomWidgetUserInfoUpdateEvent = null;
         var _loc11_:_SafeCls_6259 = null;
         var _loc13_:RoomWidgetRentableBotInfoUpdateEvent = null;
         var _loc5_:IRoomSession = null;
         var _loc26_:_SafeCls_6113 = null;
         var _loc23_:RoomWidgetRentableBotSkillListUpdateEvent = null;
         var _loc18_:RoomWidgetRentableBotForceOpenContextMenuEvent = null;
         var _loc21_:int = 0;
         var _loc17_:_SafeCls_6113 = null;
         var _loc6_:RoomWidgetUserInfoUpdateEvent = null;
         var _loc24_:RoomWidgetPetInfoUpdateEvent = null;
         var _loc19_:RoomWidgetRoomObjectUpdateEvent = null;
         switch(param1.type)
         {
            case "RWAIE_AVATAR_INFO":
               _loc12_ = param1 as RoomWidgetAvatarInfoEvent;
               _SafeStr_7640 = !_SafeStr_4000 && handler.container.roomSession != null && _loc12_.roomIndex == handler.container.roomSession.ownUserRoomId;
               if(_loc12_.allowNameChange)
               {
                  useMinimizedOwnAvatarMenu = true;
                  selectOwnAvatar();
               }
               else
               {
                  updateUserView(_loc12_.userId,_loc12_.userName,_loc12_.userType,_loc12_.roomIndex,_loc12_.allowNameChange,null);
               }
               _SafeStr_4000 = true;
               break;
            case "RWONE_TYPE":
               if(RoomWidgetRoomObjectNameEvent(param1).category == 100)
               {
                  updateUserView(RoomWidgetRoomObjectNameEvent(param1).userId,RoomWidgetRoomObjectNameEvent(param1).userName,RoomWidgetRoomObjectNameEvent(param1).userType,RoomWidgetRoomObjectNameEvent(param1).roomIndex,false,null);
               }
               break;
            case "RWROUE_FURNI_ADDED":
               if(RoomWidgetRoomObjectUpdateEvent(param1).category == 10)
               {
                  if(_SafeStr_6794 != null)
                  {
                     _SafeStr_6794.roomObjectAdded(RoomWidgetRoomObjectUpdateEvent(param1).id);
                  }
               }
               break;
            case "RWROUE_OBJECT_SELECTED":
               if(RoomWidgetRoomObjectUpdateEvent(param1).category == 100)
               {
                  _handlePetInfo = true;
               }
               removeBreedPetViews();
               break;
            case "RWROUE_OBJECT_DESELECTED":
               if(_SafeStr_6543 && !(_SafeStr_6543 is NewUserHelpView))
               {
                  removeView(_SafeStr_6543,false);
               }
               removeUseProductViews();
               removeBreedPetViews();
               break;
            case "RWFIUE_FURNI":
               if(_SafeStr_6543)
               {
                  removeView(_SafeStr_6543,false);
               }
               removeUseProductViews();
               removeBreedPetViews();
               break;
            case "RWROUE_OBJECT_ROLL_OVER":
               if(_SafeStr_7640)
               {
                  return;
               }
               if(!(_SafeStr_6543 is AvatarMenuView || _SafeStr_6543 is OwnAvatarMenuView || _SafeStr_6543 is OwnPetMenuView || _SafeStr_6543 is NewUserHelpView || _SafeStr_6543 is RentableBotMenuView))
               {
                  _SafeStr_8774 = RoomWidgetRoomObjectUpdateEvent(param1).id;
                  messageListener.processWidgetMessage(new RoomWidgetRoomObjectMessage("RWROM_GET_OBJECT_NAME",RoomWidgetRoomObjectUpdateEvent(param1).id,RoomWidgetRoomObjectUpdateEvent(param1).category));
               }
               break;
            case "RWROUE_OBJECT_ROLL_OUT":
               if(_SafeStr_7640)
               {
                  return;
               }
               if(!(_SafeStr_6543 is AvatarMenuView || _SafeStr_6543 is OwnAvatarMenuView || _SafeStr_6543 is OwnPetMenuView || _SafeStr_6543 is NewUserHelpView || _SafeStr_6543 is RentableBotMenuView))
               {
                  if(RoomWidgetRoomObjectUpdateEvent(param1).id == _SafeStr_8774)
                  {
                     if(_SafeStr_6543 && !_SafeStr_6543.allowNameChange)
                     {
                        removeView(_SafeStr_6543,false);
                        _SafeStr_8774 = -1;
                     }
                  }
               }
               break;
            case "RWPIUE_PET_STATUS_UPDATE":
               _loc8_ = param1 as RoomWidgetPetStatusUpdateEvent;
               if(_SafeStr_6543 && _SafeStr_6543 is OwnPetMenuView)
               {
                  if(_loc8_ != null && _SafeStr_7036 != null)
                  {
                     _loc3_ = handler.roomSession.userDataManager.getUserDataByIndex(_loc8_.petId);
                     if(_loc3_ != null && _loc3_.webID == _SafeStr_7036.id)
                     {
                        removeView(_SafeStr_6543,true);
                     }
                  }
               }
               if(_loc8_ != null)
               {
                  removeBreedPetViewsWithId(_loc8_.petId);
               }
               break;
            case "RWPLUE_PET_LEVEL_UPDATE":
               _loc22_ = param1 as RoomWidgetPetLevelUpdateEvent;
               if(_SafeStr_6543 && _SafeStr_6543 is OwnPetMenuView)
               {
                  if(_loc22_ != null && _SafeStr_7036 != null)
                  {
                     _loc27_ = handler.roomSession.userDataManager.getUserDataByIndex(_loc22_.petId);
                     if(_loc27_ != null && _loc27_.webID == _SafeStr_7036.id)
                     {
                        removeView(_SafeStr_6543,true);
                     }
                  }
               }
               if(_loc22_ != null)
               {
                  removeBreedPetViewsWithId(_loc22_.petId);
               }
               break;
            case "RWPBRE_PET_BREEDING_RESULT":
               _loc2_ = param1 as RoomWidgetPetBreedingResultEvent;
               _loc4_ = new BreedPetsResultData();
               _loc4_.stuffId = _loc2_.resultData.stuffId;
               _loc4_.classId = _loc2_.resultData.classId;
               _loc4_.productCode = _loc2_.resultData.productCode;
               _loc4_.userId = _loc2_.resultData.userId;
               _loc4_.userName = _loc2_.resultData.userName;
               _loc4_.rarityLevel = _loc2_.resultData.rarityLevel;
               _loc4_.hasMutation = _loc2_.resultData.hasMutation;
               _loc14_ = new BreedPetsResultData();
               _loc14_.stuffId = _loc2_.resultData2.stuffId;
               _loc14_.classId = _loc2_.resultData2.classId;
               _loc14_.productCode = _loc2_.resultData2.productCode;
               _loc14_.userId = _loc2_.resultData2.userId;
               _loc14_.userName = _loc2_.resultData2.userName;
               _loc14_.rarityLevel = _loc2_.resultData2.rarityLevel;
               _loc14_.hasMutation = _loc2_.resultData2.hasMutation;
               showBreedPetsResultView(_loc4_,_loc14_);
               break;
            case "RWPPBE_PET_BREEDING_":
               _loc20_ = param1 as RoomWidgetPetBreedingEvent;
               _loc7_ = findPetRoomObjectIdByWebId(_loc20_.ownPetId);
               _loc25_ = findPetRoomObjectIdByWebId(_loc20_.otherPetId);
               switch(_loc20_.state)
               {
                  case 0:
                     showBreedMonsterPlantsConfirmationView(_loc7_,_loc25_,false);
                     break;
                  case 1:
                     cancelBreedingPets(_loc7_,_loc25_);
                     break;
                  case 2:
                     acceptBreedingPets(_loc7_,_loc25_);
                     break;
                  case 3:
                     showBreedMonsterPlantsConfirmationView(_loc7_,_loc25_,true);
               }
               break;
            case "RWIUM_INVENTORY_UPDATED":
               if(_SafeStr_6794 != null)
               {
                  _SafeStr_6794.updatePlacingButtons();
               }
               break;
            case "RWPPBE_CONFIRM_PET_BREEDING_":
               _loc16_ = param1 as RoomWidgetConfirmPetBreedingEvent;
               showConfirmPetBreedingView(_loc16_.pet1,_loc16_.pet2,_loc16_.nestId,_loc16_.rarityCategories,_loc16_.resultPetTypeId);
               break;
            case "RWPPBE_CONFIRM_PET_BREEDING_RESULT":
               switch((_loc15_ = param1 as RoomWidgetConfirmPetBreedingResultEvent).result)
               {
                  case 0:
                     removeConfirmPetBreedingView();
                     break;
                  case 1:
                     windowManager.simpleAlert("${breedpets.confirmation.alert.title}","${breedpets.confirmation.alert.nonest.head}","${breedpets.confirmation.alert.nonest.desc}");
                     removeConfirmPetBreedingView();
                     break;
                  case 2:
                     windowManager.simpleAlert("${breedpets.confirmation.alert.title}","${breedpets.confirmation.alert.petsmissing.head}","${breedpets.confirmation.alert.petsmissing.desc}");
                     removeConfirmPetBreedingView();
                     break;
                  case 3:
                     windowManager.simpleAlert("${breedpets.confirmation.alert.title}","${breedpets.confirmation.alert.name.invalid.head}","${breedpets.confirmation.alert.name.invalid.desc}");
                     if(_SafeStr_7060)
                     {
                        _SafeStr_7060.enable();
                     }
               }
               break;
            case "RWUIUE_OWN_USER":
            case "RWUIUE_PEER":
               _loc9_ = param1 as RoomWidgetUserInfoUpdateEvent;
               _SafeStr_8773.populate(_loc9_);
               _loc11_ = _loc9_.isSpectatorMode ? null : _SafeStr_8773;
               updateUserView(_loc9_.webID,_loc9_.name,_loc9_.userType,_loc9_.userRoomId,_SafeStr_8773.allowNameChange,_loc11_);
               break;
            case "RWRBIUE_RENTABLE_BOT":
               _loc13_ = param1 as RoomWidgetRentableBotInfoUpdateEvent;
               if(!_SafeStr_6739)
               {
                  _SafeStr_6739 = new _SafeCls_6236();
               }
               _SafeStr_6739.populate(_loc13_);
               _loc5_ = handler.container.roomSessionManager.getSession(_loc21_);
               if(!_loc5_)
               {
                  return;
               }
               _loc26_ = _loc5_.userDataManager.getRentableBotUserData(_loc13_.webID);
               if(!_loc26_)
               {
                  return;
               }
               _SafeStr_7709[_loc13_.webID.toString()] = _loc26_.botSkillData;
               if(_SafeStr_6739 && _loc26_.botSkillData)
               {
                  _SafeStr_6739.cloneAndSetSkillsWithCommands(_loc26_.botSkillData);
               }
               updateRentableBotView(_loc13_.webID,_loc13_.name,_loc13_.userRoomId,_SafeStr_6739);
               break;
            case "RWRBSLUE_SKILL_LIST":
               _loc23_ = param1 as RoomWidgetRentableBotSkillListUpdateEvent;
               _SafeStr_7709[_loc23_.botId.toString()] = _loc23_.botSkillsWithCommands;
               if(_SafeStr_6739)
               {
                  _SafeStr_6739.cloneAndSetSkillsWithCommands(_loc23_.botSkillsWithCommands);
                  updateRentableBotView(_SafeStr_6739.id,_SafeStr_6739.name,_SafeStr_6739.roomIndex,_SafeStr_6739,true);
               }
               break;
            case "RWRBFOCME_OPEN":
               _loc18_ = param1 as RoomWidgetRentableBotForceOpenContextMenuEvent;
               if(_SafeStr_6739)
               {
                  updateRentableBotView(_SafeStr_6739.id,_SafeStr_6739.name,_SafeStr_6739.roomIndex,_SafeStr_6739,false,true);
                  break;
               }
               _loc21_ = handler.container.roomEngine.activeRoomId;
               _loc17_ = handler.container.roomSessionManager.getSession(_loc21_).userDataManager.getUserDataByType(_loc18_.botId,4);
               messageListener.processWidgetMessage(new RoomWidgetRoomObjectMessage("RWROM_GET_OBJECT_INFO",_loc17_.roomObjectId,100));
               handler.container.roomEngine.selectAvatar(_loc21_,_loc17_.roomObjectId);
               break;
            case "RWUIUE_BOT":
               _loc6_ = param1 as RoomWidgetUserInfoUpdateEvent;
               updateUserView(_loc6_.webID,_loc6_.name,_loc6_.userType,_loc6_.userRoomId,false,null);
               break;
            case "RWPIUE_PET_INFO":
               if(_handlePetInfo)
               {
                  _loc24_ = param1 as RoomWidgetPetInfoUpdateEvent;
                  _SafeStr_7036.populate(_loc24_);
                  updatePetView(_loc24_.id,_loc24_.name,_loc24_.roomIndex,_SafeStr_7036);
               }
               break;
            case "rwudue_user_data_updated":
               if(!_SafeStr_4000)
               {
                  getOwnCharacterInfo();
               }
               break;
            case "RWROUE_USER_REMOVED":
               _loc19_ = param1 as RoomWidgetRoomObjectUpdateEvent;
               if(_SafeStr_6543 && _SafeStr_6543.roomIndex == _loc19_.id)
               {
                  removeView(_SafeStr_6543,false);
               }
               for each(var _loc10_ in _SafeStr_6911)
               {
                  if(_loc10_.objectId == _loc19_.id)
                  {
                     removeView(_loc10_,false);
                     break;
                  }
               }
               removeBreedPetViewsWithId(_loc19_.id);
               break;
            case "RWREUE_NORMAL_MODE":
               _SafeStr_8016 = false;
               break;
            case "RWREUE_GAME_MODE":
               _SafeStr_8016 = true;
         }
         checkUpdateNeed();
      }
      
      private function findPetRoomObjectIdByWebId(param1:int) : int
      {
         var _loc4_:int = 0;
         var _loc2_:IRoomObject = null;
         var _loc6_:_SafeCls_6113 = null;
         var _loc5_:int = handler.container.roomSession.roomId;
         var _loc3_:int = handler.container.roomEngine.getRoomObjectCount(_loc5_,100);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = handler.container.roomEngine.getRoomObjectWithIndex(_loc5_,_loc4_,100);
            _loc6_ = handler.container.roomSession.userDataManager.getUserDataByIndex(_loc2_.getId());
            if(!(_loc6_ == null || _loc6_.type != 2))
            {
               if(_loc6_.webID == param1)
               {
                  return _loc2_.getId();
               }
            }
            _loc4_++;
         }
         return -1;
      }
      
      private function removeBreedPetViewsWithId(param1:int) : void
      {
         var _loc3_:Array = [];
         for each(var _loc2_ in _SafeStr_7004)
         {
            if(_loc2_.objectId == param1 || _loc2_.requestRoomObjectId == param1)
            {
               if(_loc3_.indexOf(_loc2_) == -1)
               {
                  _loc3_.push(_loc2_);
               }
            }
         }
         for each(var _loc4_ in _loc3_)
         {
            removeView(_loc4_,false);
         }
      }
      
      public function selectOwnAvatar() : void
      {
         var _loc2_:RoomWidgetRoomObjectMessage = null;
         if(!handler || !handler.container || !handler.roomSession)
         {
            return;
         }
         var _loc3_:int = handler.container.sessionDataManager.userId;
         var _loc1_:_SafeCls_6113 = handler.roomSession.userDataManager.getUserData(_loc3_);
         if(!_loc1_)
         {
            return;
         }
         _loc2_ = new RoomWidgetRoomObjectMessage("RWROM_SELECT_OBJECT",_loc1_.roomObjectId,100);
         handler.container.processWidgetMessage(_loc2_);
      }
      
      public function get ownAvatarPosture() : String
      {
         var _loc2_:IRoomObjectModel = null;
         var _loc1_:IRoomObject = findCurrentUserRoomObject();
         if(_loc1_ != null)
         {
            _loc2_ = _loc1_.getModel();
            if(_loc2_ != null)
            {
               return _loc2_.getString("figure_posture");
            }
         }
         return "std";
      }
      
      public function get canStandUp() : Boolean
      {
         var _loc2_:IRoomObjectModel = null;
         var _loc1_:IRoomObject = findCurrentUserRoomObject();
         if(_loc1_ != null)
         {
            _loc2_ = _loc1_.getModel();
            if(_loc2_ != null)
            {
               return _loc2_.getNumber("figure_can_stand_up") > 0;
            }
         }
         return false;
      }
      
      public function get isSwimming() : Boolean
      {
         var _loc3_:IRoomObjectModel = null;
         var _loc2_:Number = NaN;
         var _loc1_:IRoomObject = findCurrentUserRoomObject();
         if(_loc1_ != null)
         {
            _loc3_ = _loc1_.getModel();
            if(_loc3_ != null)
            {
               _loc2_ = Number(_loc3_.getNumber("figure_effect"));
               return _loc2_ == 29 || _loc2_ == 30 || _loc2_ == 185;
            }
         }
         return false;
      }
      
      private function updateRentableBotView(param1:int, param2:String, param3:int, param4:_SafeCls_6236, param5:Boolean = false, param6:Boolean = false) : void
      {
         var showBotContextMenu:Boolean;
         var doNotOpen:Boolean;
         var botId:int = param1;
         var name:String = param2;
         var roomIndex:int = param3;
         var data:_SafeCls_6236 = param4;
         var keepClosed:Boolean = param5;
         var forceOpen:Boolean = param6;
         if(!data)
         {
            return;
         }
         showBotContextMenu = Boolean(_SafeStr_2343.getBoolean("menu.bot.enabled"));
         doNotOpen = keepClosed && !_SafeStr_6543;
         if(forceOpen)
         {
            doNotOpen = false;
         }
         if(showBotContextMenu && _SafeStr_6543 && !(_SafeStr_6543 is AvatarMenuView || _SafeStr_6543 is OwnAvatarMenuView || _SafeStr_6543 is PetMenuView || _SafeStr_6543 is OwnPetMenuView || _SafeStr_6543 is RentableBotMenuView))
         {
            removeView(_SafeStr_6543,false);
         }
         removeUseProductViews();
         if(forceOpen || _SafeStr_6543 != null && _SafeStr_6543.userId == botId && !keepClosed || _SafeStr_6543 == null || _SafeStr_6543.userId != botId || _SafeStr_6543.userName != name || _SafeStr_6543.roomIndex != roomIndex || _SafeStr_6543.userType != 4)
         {
            if(_SafeStr_6543)
            {
               removeView(_SafeStr_6543,false);
            }
            if(!_SafeStr_8016)
            {
               if(!_SafeStr_7337)
               {
                  _SafeStr_7337 = new RentableBotMenuView(this);
               }
               if(!doNotOpen)
               {
                  _SafeStr_7746 = roomIndex;
                  _buttonsSetup = function():void
                  {
                     _SafeStr_6543 = _SafeStr_7337;
                     RentableBotMenuView.setup(_SafeStr_7337 as RentableBotMenuView,botId,name,roomIndex,4,data);
                  };
                  maybeSetupMenuView(roomIndex);
               }
            }
         }
         else if(_SafeStr_6543 is RentableBotMenuView)
         {
            if(_SafeStr_6543.userName == name)
            {
               removeView(_SafeStr_6543,false);
            }
         }
      }
      
      private function updatePetView(param1:int, param2:String, param3:int, param4:PetInfoData) : void
      {
         var petId:int = param1;
         var userName:String = param2;
         var roomIndex:int = param3;
         var petData:PetInfoData = param4;
         if(!petData)
         {
            return;
         }
         if(_SafeStr_6543 && !(_SafeStr_6543 is AvatarMenuView || _SafeStr_6543 is OwnAvatarMenuView || _SafeStr_6543 is PetMenuView || _SafeStr_6543 is OwnPetMenuView || _SafeStr_6543 is RentableBotMenuView))
         {
            removeView(_SafeStr_6543,false);
         }
         removeUseProductViews();
         if(_SafeStr_6543 == null || _SafeStr_6543.userId != petId || _SafeStr_6543.userName != userName || _SafeStr_6543.roomIndex != roomIndex || _SafeStr_6543.userType != 2)
         {
            if(_SafeStr_6543)
            {
               removeView(_SafeStr_6543,false);
            }
            if(!_SafeStr_8016)
            {
               _SafeStr_7746 = roomIndex;
               if(petData.isOwnPet)
               {
                  if(!_SafeStr_8083)
                  {
                     _SafeStr_8083 = new OwnPetMenuView(this,_catalog);
                  }
                  _buttonsSetup = function():void
                  {
                     _SafeStr_6543 = _SafeStr_8083;
                     OwnPetMenuView.setup(_SafeStr_8083 as OwnPetMenuView,petId,userName,roomIndex,2,petData);
                  };
               }
               else
               {
                  if(!_SafeStr_7262)
                  {
                     _SafeStr_7262 = new PetMenuView(this);
                  }
                  _buttonsSetup = function():void
                  {
                     _SafeStr_6543 = _SafeStr_7262;
                     PetMenuView.setup(_SafeStr_7262 as PetMenuView,petId,userName,roomIndex,2,petData);
                  };
               }
               maybeSetupMenuView(roomIndex);
            }
         }
         else if(_SafeStr_6543 is AvatarMenuView || _SafeStr_6543 is OwnAvatarMenuView)
         {
            if(_SafeStr_6543.userName == userName)
            {
               removeView(_SafeStr_6543,false);
            }
         }
      }
      
      private function maybeSetupMenuView(param1:int) : void
      {
         if(_roomEvents.hasClickUserWired())
         {
            return;
         }
         setupMenuView(param1);
      }
      
      private function onUserClickHandledEvent(param1:WiredUserClickHandledEvent) : void
      {
         if(param1.openMenu)
         {
            setupMenuView(param1.index);
            checkUpdateNeed();
         }
      }
      
      private function setupMenuView(param1:int) : void
      {
         if(_SafeStr_7746 == param1 && _buttonsSetup != null)
         {
            _buttonsSetup();
            _SafeStr_7746 = -1;
            _buttonsSetup = null;
         }
      }
      
      private function updateUserView(param1:int, param2:String, param3:int, param4:int, param5:Boolean, param6:_SafeCls_6259) : void
      {
         var friendNameView:UserNameView;
         var userId:int = param1;
         var userName:String = param2;
         var userType:int = param3;
         var roomIndex:int = param4;
         var allowNameChange:Boolean = param5;
         var data:_SafeCls_6259 = param6;
         var showAvatarContextMenu:Boolean = data != null;
         if(showAvatarContextMenu && _SafeStr_6543 && !(_SafeStr_6543 is AvatarMenuView || _SafeStr_6543 is OwnAvatarMenuView || _SafeStr_6543 is PetMenuView || _SafeStr_6543 is OwnPetMenuView || _SafeStr_6543 is RentableBotMenuView))
         {
            removeView(_SafeStr_6543,false);
         }
         removeUseProductViews();
         if(_SafeStr_6543 == null || _SafeStr_6543.userId != userId || _SafeStr_6543.userName != userName || _SafeStr_6543.roomIndex != roomIndex || _SafeStr_6543.userType != 1 || allowNameChange)
         {
            if(_SafeStr_6543)
            {
               removeView(_SafeStr_6543,false);
            }
            if(!_SafeStr_8016)
            {
               if(showAvatarContextMenu)
               {
                  _SafeStr_7746 = roomIndex;
                  _buttonsSetup = null;
                  if(data.isOwnUser)
                  {
                     if(isUserDecorating)
                     {
                        return;
                     }
                     if(RoomEnterEffect.isRunning())
                     {
                        if(!_SafeStr_8028)
                        {
                           _SafeStr_8028 = new NewUserHelpView(this);
                        }
                        _buttonsSetup = function():void
                        {
                           _SafeStr_6543 = _SafeStr_8028;
                           NewUserHelpView.setup(_SafeStr_8028 as NewUserHelpView,userId,userName,roomIndex,1);
                        };
                     }
                     else
                     {
                        if(!_cachedOwnAvatarMenu)
                        {
                           _cachedOwnAvatarMenu = new OwnAvatarMenuView(this);
                        }
                        _buttonsSetup = function():void
                        {
                           _SafeStr_6543 = _cachedOwnAvatarMenu;
                           OwnAvatarMenuView.setup(_cachedOwnAvatarMenu as OwnAvatarMenuView,userId,userName,roomIndex,1,data);
                        };
                     }
                  }
                  else
                  {
                     if(!_SafeStr_7251)
                     {
                        _SafeStr_7251 = new AvatarMenuView(this);
                     }
                     _buttonsSetup = function():void
                     {
                        _SafeStr_6543 = _SafeStr_7251;
                        AvatarMenuView.setup(_SafeStr_7251 as AvatarMenuView,userId,userName,roomIndex,userType,data);
                     };
                     for each(friendNameView in _SafeStr_6911)
                     {
                        if(friendNameView.userId == userId)
                        {
                           removeView(friendNameView,false);
                           break;
                        }
                     }
                  }
                  maybeSetupMenuView(roomIndex);
               }
               else if(!handler.roomEngine.isDecorateMode)
               {
                  if(!_SafeStr_7451)
                  {
                     _SafeStr_7451 = new AvatarContextInfoButtonView(this);
                  }
                  _SafeStr_6543 = _SafeStr_7451;
                  if(handler.container.sessionDataManager.userId == userId)
                  {
                     AvatarContextInfoButtonView.setup(_SafeStr_6543,userId,userName,roomIndex,userType,allowNameChange);
                     if(_SafeStr_7640)
                     {
                        _catalog.windowManager.registerHintWindow("avatar",_SafeStr_6543.window);
                        _catalog.windowManager.showHint("avatar");
                        if(!handler.container.sessionDataManager.isNoob)
                        {
                           setAvatarHightlightTimer();
                        }
                     }
                  }
                  else
                  {
                     AvatarContextInfoButtonView.setup(_SafeStr_6543,userId,userName,roomIndex,userType,allowNameChange,true);
                  }
               }
            }
         }
         else if(_SafeStr_6543 is AvatarMenuView || _SafeStr_6543 is OwnAvatarMenuView)
         {
            if(_SafeStr_6543.userName == userName)
            {
               removeView(_SafeStr_6543,false);
            }
         }
      }
      
      public function removeView(param1:ContextInfoView, param2:Boolean) : void
      {
         _SafeStr_7640 = false;
         removeAvatarHighlightTimer();
         if(param1)
         {
            if(_SafeStr_10223)
            {
               param1.hide(param2);
            }
            else
            {
               param1.dispose();
               _SafeStr_7451 = null;
               _SafeStr_7251 = null;
               _cachedOwnAvatarMenu = null;
               _SafeStr_8083 = null;
               _SafeStr_7337 = null;
               _SafeStr_7262 = null;
               _SafeStr_8028 = null;
            }
            if(param1 == _SafeStr_6543)
            {
               _SafeStr_6543 = null;
            }
            if(param1 is UserNameView)
            {
               _SafeStr_6911.remove((param1 as UserNameView).userName);
               param1.dispose();
               checkUpdateNeed();
            }
            if(param1 is UseProductView)
            {
               _SafeStr_7048.remove((param1 as UseProductView).userId);
               param1.dispose();
               checkUpdateNeed();
            }
            if(param1 is BreedPetView)
            {
               _SafeStr_7004.remove((param1 as BreedPetView).userId);
               param1.dispose();
               checkUpdateNeed();
            }
         }
      }
      
      public function removeUseProductViews() : void
      {
         for each(var _loc1_ in _SafeStr_7048)
         {
            _loc1_.dispose();
         }
         _SafeStr_7048.reset();
         checkUpdateNeed();
      }
      
      public function removeBreedPetViews() : void
      {
         for each(var _loc1_ in _SafeStr_7004)
         {
            _loc1_.dispose();
         }
         _SafeStr_7004.reset();
         checkUpdateNeed();
      }
      
      public function showUserName(param1:_SafeCls_6113, param2:int) : void
      {
         var _loc3_:UserNameView = null;
         if(_SafeStr_6911[param1.name] == null)
         {
            _loc3_ = new UserNameView(this);
            UserNameView.setup(_loc3_,param1.webID,param1.name,-1,1,param2);
            _SafeStr_6911[param1.name] = _loc3_;
            checkUpdateNeed();
         }
      }
      
      public function showGamePlayerName(param1:int, param2:String, param3:uint, param4:int) : void
      {
         var _loc5_:UserNameView = null;
         if(_SafeStr_6911[param2] == null)
         {
            _loc5_ = new UserNameView(this,true);
            UserNameView.setup(_loc5_,param1,param2,param1,1,param1,param3,param4);
            _SafeStr_6911[param2] = _loc5_;
            checkUpdateNeed();
         }
      }
      
      private function showUseProductMenu(param1:_SafeCls_6113, param2:UseProductItem) : void
      {
         var _loc3_:UseProductView = null;
         if(_SafeStr_7048[param1.webID.toString()] == null)
         {
            _loc3_ = new UseProductView(this);
            UseProductView.setup(_loc3_,param1.webID,param1.name,-1,2,param2);
            _SafeStr_7048[param1.webID.toString()] = _loc3_;
            checkUpdateNeed();
         }
      }
      
      private function showBreedPetMenu(param1:_SafeCls_6113, param2:UseProductItem) : void
      {
         var _loc3_:BreedPetView = null;
         if(_SafeStr_7004[param1.webID.toString()] == null)
         {
            _loc3_ = new BreedPetView(this);
            BreedPetView.setup(_loc3_,param1.webID,param1.name,-1,2,param2,param1.canBreed);
            _SafeStr_7004[param1.webID.toString()] = _loc3_;
            checkUpdateNeed();
         }
      }
      
      private function setAvatarHightlightTimer() : void
      {
         _SafeStr_7973 = new Timer(5000);
         _SafeStr_7973.addEventListener("timer",onAvatarHighlightTimerEvent);
         _SafeStr_7973.start();
      }
      
      private function removeAvatarHighlightTimer() : void
      {
         _SafeStr_7640 = false;
         _catalog.windowManager.unregisterHintWindow("avatar");
         if(!_SafeStr_7973)
         {
            return;
         }
         _SafeStr_7973.stop();
         _SafeStr_7973 = null;
      }
      
      private function onAvatarHighlightTimerEvent(param1:TimerEvent) : void
      {
         removeAvatarHighlightTimer();
      }
      
      public function checkUpdateNeed() : void
      {
         if(!_SafeStr_6578)
         {
            return;
         }
         if(_SafeStr_6543 || _SafeStr_6911.length > 0 || _SafeStr_7048.length > 0 || _SafeStr_7004.length > 0 || _SafeStr_6777 && _SafeStr_6777.isVisible)
         {
            _SafeStr_6578.registerUpdateReceiver(this,10);
         }
         else
         {
            _SafeStr_6578.removeUpdateReceiver(this);
         }
      }
      
      public function update(param1:uint) : void
      {
         var _loc3_:RoomWidgetUserLocationUpdateEvent = null;
         if(_SafeStr_6543)
         {
            _loc3_ = messageListener.processWidgetMessage(new RoomWidgetGetObjectLocationMessage("RWGOI_MESSAGE_GET_OBJECT_LOCATION",_SafeStr_6543.userId,_SafeStr_6543.userType)) as RoomWidgetUserLocationUpdateEvent;
            if(!_loc3_)
            {
               return;
            }
            _SafeStr_6543.update(_loc3_.rectangle,_loc3_.screenLocation,param1);
         }
         if(_SafeStr_6777 && _SafeStr_6777.isVisible())
         {
            _loc3_ = messageListener.processWidgetMessage(new RoomWidgetGetObjectLocationMessage("RWGOI_MESSAGE_GET_OBJECT_LOCATION",_SafeStr_6777.userId,_SafeStr_6777.userType)) as RoomWidgetUserLocationUpdateEvent;
            if(!_loc3_)
            {
               return;
            }
            _SafeStr_6777.update(_loc3_.rectangle,_loc3_.screenLocation,param1);
         }
         for each(var _loc2_ in _SafeStr_6911)
         {
            if(_loc2_.isGameRoomMode)
            {
               _loc3_ = messageListener.processWidgetMessage(new RoomWidgetGetObjectLocationMessage("RWGOI_MESSAGE_GET_GAME_OBJECT_LOCATION",_loc2_.userId,_loc2_.userType)) as RoomWidgetUserLocationUpdateEvent;
            }
            else
            {
               _loc3_ = messageListener.processWidgetMessage(new RoomWidgetGetObjectLocationMessage("RWGOI_MESSAGE_GET_OBJECT_LOCATION",_loc2_.userId,_loc2_.userType)) as RoomWidgetUserLocationUpdateEvent;
            }
            if(_loc3_)
            {
               _loc2_.update(_loc3_.rectangle,_loc3_.screenLocation,param1);
            }
         }
         for each(var _loc4_ in _SafeStr_7048)
         {
            _loc3_ = messageListener.processWidgetMessage(new RoomWidgetGetObjectLocationMessage("RWGOI_MESSAGE_GET_OBJECT_LOCATION",_loc4_.userId,_loc4_.userType)) as RoomWidgetUserLocationUpdateEvent;
            if(_loc3_)
            {
               _loc4_.update(_loc3_.rectangle,_loc3_.screenLocation,param1);
            }
         }
         for each(var _loc5_ in _SafeStr_7004)
         {
            _loc3_ = messageListener.processWidgetMessage(new RoomWidgetGetObjectLocationMessage("RWGOI_MESSAGE_GET_OBJECT_LOCATION",_loc5_.userId,_loc5_.userType)) as RoomWidgetUserLocationUpdateEvent;
            if(_loc3_)
            {
               _loc5_.update(_loc3_.rectangle,_loc3_.screenLocation,param1);
            }
         }
      }
      
      public function openAvatarEditor() : void
      {
         handler.container.avatarEditor.openEditor(0,null,null,true);
         handler.container.avatarEditor.loadOwnAvatarInEditor(0);
      }
      
      public function get hasClub() : Boolean
      {
         return handler.container.sessionDataManager.hasClub;
      }
      
      public function get hasVip() : Boolean
      {
         return handler.container.sessionDataManager.hasVip;
      }
      
      public function get hasEffectOn() : Boolean
      {
         var _loc1_:Array = handler.container.inventory.getActivatedAvatarEffects();
         for each(var _loc2_ in _loc1_)
         {
            if(_loc2_.isInUse)
            {
               return true;
            }
         }
         return false;
      }
      
      public function set isDancing(param1:Boolean) : void
      {
         _SafeStr_9560 = param1;
      }
      
      public function get isDancing() : Boolean
      {
         return _SafeStr_9560;
      }
      
      public function get hasFreeSaddle() : Boolean
      {
         if(_SafeStr_7036 != null)
         {
            return _SafeStr_7036.hasFreeSaddle;
         }
         return false;
      }
      
      public function get isRiding() : Boolean
      {
         if(_SafeStr_7036 != null)
         {
            return _SafeStr_7036.isRiding;
         }
         return false;
      }
      
      public function get isCurrentUserRiding() : Boolean
      {
         var _loc3_:IRoomObjectModel = null;
         var _loc2_:Number = NaN;
         var _loc1_:IRoomObject = findCurrentUserRoomObject();
         if(_loc1_ != null)
         {
            _loc3_ = _loc1_.getModel();
            if(_loc3_ != null)
            {
               _loc2_ = Number(_loc3_.getNumber("figure_effect"));
               if(_loc2_ == 77)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      public function openTrainingView() : void
      {
         handler.container.events.dispatchEvent(new RoomWidgetUpdateEvent("RWPCUE_OPEN_PET_TRAINING"));
      }
      
      public function closeTrainingView() : void
      {
         handler.container.events.dispatchEvent(new RoomWidgetUpdateEvent("RWPCUE_CLOSE_PET_TRAINING"));
      }
      
      public function get useMinimizedOwnAvatarMenu() : Boolean
      {
         return handler.container.config.getBoolean("use_minimized_own_avatar_menu");
      }
      
      public function set useMinimizedOwnAvatarMenu(param1:Boolean) : void
      {
         handler.container.config.setProperty("use_minimized_own_avatar_menu",param1 ? "1" : "0");
      }
      
      public function sendSignRequest(param1:int) : void
      {
         handler.container.roomSession.sendSignMessage(param1);
      }
      
      public function showUseProductConfirmation(param1:int, param2:int, param3:int) : void
      {
         if(!_SafeStr_6820)
         {
            _SafeStr_6820 = new UseProductConfirmationView(this);
         }
         _SafeStr_6820.open(param1,param2,param3);
      }
      
      private function removeUseProductConfirmationView() : void
      {
         if(_SafeStr_6820)
         {
            _SafeStr_6820.dispose();
            _SafeStr_6820 = null;
         }
      }
      
      public function showBreedingPetsWaitingConfirmationAlert(param1:int, param2:int) : void
      {
         removeBreedingPetsWaitingConfirmationAlert();
         _breedingConfirmationAlert = windowManager.confirm("${breedpets.confirmation.notification.title}","${breedpets.confirmation.notification.text}",0,onWaitingConfirmationAlert);
         _SafeStr_8742 = param1;
         _SafeStr_8270 = param2;
      }
      
      public function onWaitingConfirmationAlert(param1:_SafeCls_5964, param2:_SafeCls_5966) : void
      {
         if(param2.type == "WE_OK")
         {
         }
         if(param2.type == "WE_CANCEL")
         {
            if(_SafeStr_8270 != -1 && _SafeStr_8270 != -1)
            {
               cancelBreedPets(_SafeStr_8742,_SafeStr_8270);
            }
         }
         removeBreedingPetsWaitingConfirmationAlert();
      }
      
      private function removeBreedingPetsWaitingConfirmationAlert() : void
      {
         if(_breedingConfirmationAlert != null)
         {
            _breedingConfirmationAlert.dispose();
            _breedingConfirmationAlert = null;
            _SafeStr_8742 = -1;
            _SafeStr_8270 = -1;
         }
      }
      
      public function acceptBreedingPets(param1:int, param2:int) : void
      {
         if(_SafeStr_6827 != null)
         {
            if(_SafeStr_6827.requestRoomObjectId == param1 && _SafeStr_6827.targetRoomObjectId == param2)
            {
               removeBreedMonsterPlantsConfirmationView();
            }
         }
         if(_breedingConfirmationAlert != null)
         {
            _breedingConfirmationAlert.dispose();
         }
      }
      
      public function cancelBreedingPets(param1:int, param2:int) : void
      {
         if(_SafeStr_6827 != null)
         {
            if(_SafeStr_6827.requestRoomObjectId == param1 && _SafeStr_6827.targetRoomObjectId == param2)
            {
               removeBreedMonsterPlantsConfirmationView();
            }
         }
         removeBreedingPetsWaitingConfirmationAlert();
         windowManager.alert("${breedpets.cancel.notification.title}","${breedpets.cancel.notification.text}",0,onBreedingAlert);
      }
      
      public function onBreedingAlert(param1:_SafeCls_5964, param2:_SafeCls_5966) : void
      {
         if(param2.type == "WE_OK" || param2.type == "WE_CANCEL")
         {
            param1.dispose();
         }
      }
      
      public function showBreedMonsterPlantsConfirmationView(param1:int, param2:int, param3:Boolean) : void
      {
         if(!_SafeStr_6827)
         {
            _SafeStr_6827 = new BreedMonsterPlantsConfirmationView(this);
         }
         _SafeStr_6827.open(param1,param2,param3);
      }
      
      public function showConfirmPetBreedingView(param1:ConfirmPetBreedingPetData, param2:ConfirmPetBreedingPetData, param3:int, param4:Array, param5:int) : void
      {
         if(!_SafeStr_7060)
         {
            _SafeStr_7060 = new ConfirmPetBreedingView(this);
         }
         var _loc6_:int = findPetRoomObjectIdByWebId(param1.webId);
         var _loc7_:int = findPetRoomObjectIdByWebId(param2.webId);
         _SafeStr_7060.open(_loc6_,_loc7_,param3,param4,param5,param1.level,param2.level);
      }
      
      private function removeBreedMonsterPlantsConfirmationView() : void
      {
         if(_SafeStr_6827)
         {
            _SafeStr_6827.dispose();
            _SafeStr_6827 = null;
         }
      }
      
      private function removeConfirmPetBreedingView() : void
      {
         if(_SafeStr_7060)
         {
            _SafeStr_7060.dispose();
            _SafeStr_7060 = null;
         }
      }
      
      public function showBreedPetsResultView(param1:BreedPetsResultData, param2:BreedPetsResultData) : void
      {
         if(!_SafeStr_6794)
         {
            _SafeStr_6794 = new BreedPetsResultView(this);
         }
         _SafeStr_6794.open(param1,param2);
      }
      
      public function removeBreedPetsResultView(param1:BreedPetsResultView) : void
      {
         if(param1 != null)
         {
            if(param1 == _SafeStr_6794)
            {
               _SafeStr_6794.dispose();
               _SafeStr_6794 = null;
            }
            else
            {
               param1.dispose();
            }
         }
      }
      
      private function findCurrentUserRoomObject() : IRoomObject
      {
         var _loc4_:int = 0;
         var _loc2_:IRoomObject = null;
         var _loc5_:int = handler.container.sessionDataManager.userId;
         var _loc6_:int = handler.roomEngine.activeRoomId;
         var _loc3_:int = handler.roomEngine.getRoomObjectCount(_loc6_,100);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = handler.roomEngine.getRoomObjectWithIndex(_loc6_,_loc4_,100);
            if(_loc2_ != null)
            {
               var _loc1_:_SafeCls_6113 = handler.roomSession.userDataManager.getUserDataByIndex(_loc2_.getId());
            }
            _loc4_++;
         }
         return null;
      }
      
      internal function get isUserDecorating() : Boolean
      {
         return handler.roomSession.isUserDecorating;
      }
      
      internal function set isUserDecorating(param1:Boolean) : void
      {
         var _loc5_:int = 0;
         var _loc4_:String = null;
         var _loc2_:int = 0;
         var _loc3_:RoomWidgetUserLocationUpdateEvent = null;
         handler.roomSession.isUserDecorating = param1;
         if(param1)
         {
            _loc5_ = handler.container.sessionDataManager.userId;
            if(!_SafeStr_6777)
            {
               _loc4_ = handler.container.sessionDataManager.userName;
               _loc2_ = handler.container.roomSession.ownUserRoomId;
               _SafeStr_6777 = new DecorateModeView(this,_loc5_,_loc4_,_loc2_);
            }
            _SafeStr_6777.show();
            _loc3_ = messageListener.processWidgetMessage(new RoomWidgetGetObjectLocationMessage("RWGOI_MESSAGE_GET_OBJECT_LOCATION",_loc5_,1)) as RoomWidgetUserLocationUpdateEvent;
            if(_loc3_)
            {
               _SafeStr_6777.update(_loc3_.rectangle,_loc3_.screenLocation,0);
            }
         }
         else if(_SafeStr_6777)
         {
            _SafeStr_6777.hide(false);
         }
      }
      
      public function get catalog() : IHabboCatalog
      {
         return _catalog;
      }
      
      public function isMonsterPlant() : Boolean
      {
         if(_SafeStr_7036 != null)
         {
            return _SafeStr_7036.petType == 16;
         }
         return false;
      }
      
      public function cancelBreedPets(param1:int, param2:int) : void
      {
         var _loc3_:_SafeCls_6113 = handler.container.roomSession.userDataManager.getUserDataByIndex(param1);
         var _loc4_:_SafeCls_6113 = handler.container.roomSession.userDataManager.getUserDataByIndex(param2);
         if(_loc3_ && _loc4_)
         {
            handler.container.connection.send(new _SafeCls_901(1,_loc3_.webID,_loc4_.webID));
         }
      }
      
      public function acceptBreedPets(param1:int, param2:int) : void
      {
         var _loc3_:_SafeCls_6113 = handler.container.roomSession.userDataManager.getUserDataByIndex(param1);
         var _loc4_:_SafeCls_6113 = handler.container.roomSession.userDataManager.getUserDataByIndex(param2);
         if(_loc3_ && _loc4_)
         {
            handler.container.connection.send(new _SafeCls_901(2,_loc3_.webID,_loc4_.webID));
         }
      }
      
      public function breedPets(param1:int, param2:int) : void
      {
         var _loc3_:_SafeCls_6113 = handler.container.roomSession.userDataManager.getUserDataByIndex(param1);
         var _loc4_:_SafeCls_6113 = handler.container.roomSession.userDataManager.getUserDataByIndex(param2);
         if(_loc3_ && _loc4_)
         {
            handler.container.connection.send(new _SafeCls_901(0,_loc3_.webID,_loc4_.webID));
         }
      }
      
      public function openBotSkillConfigurationView(param1:int, param2:int, param3:Point = null) : void
      {
         if(!_SafeStr_7193.hasKey(param2))
         {
            switch(param2 - 2)
            {
               case 0:
                  _SafeStr_7193.add(2,new BotChatterMarkovConfiguration(this));
                  break;
               case 3:
                  _SafeStr_7193.add(5,new BotChangeNameConfiguration(this));
                  break;
               default:
                  return;
            }
         }
         var _loc4_:_SafeCls_6178 = _SafeStr_7193.getValue(param2);
         _loc4_.open(param1,param3);
      }
      
      public function cancelPetBreeding(param1:int) : void
      {
         handler.container.connection.send(new _SafeCls_1193(param1));
      }
      
      public function confirmPetBreeding(param1:int, param2:String, param3:int, param4:int) : void
      {
         handler.container.connection.send(new _SafeCls_600(param1,param2,param3,param4));
      }
      
      public function showNestBreedingSuccess(param1:int, param2:int) : void
      {
         if(_SafeStr_9329 == null)
         {
            _SafeStr_9329 = new NestBreedingSuccessView(this);
         }
         var _loc3_:int = findPetRoomObjectIdByWebId(param1);
         _SafeStr_9329.open(_loc3_,param2);
      }
      
      public function get friendList() : _SafeCls_4501
      {
         return handler.friendList;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_53 = "_-pa"
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_600 = "_-gs"
 * @identifier _SafeCls_901 = "_-4J"
 * @identifier _SafeCls_1193 = "_-G1W"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4501 = "_-b1J"
 * @identifier _SafeCls_5964 = "_-H1p"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_6004 = "_-xS"
 * @identifier _SafeCls_6113 = "_-62m"
 * @identifier _SafeCls_6146 = "_-iB"
 * @identifier _SafeCls_6178 = "_-711"
 * @identifier _SafeCls_6236 = "_-72z"
 * @identifier _SafeCls_6259 = "_-82S"
 * @identifier _SafePkg_432 = "_-318"
 * @identifier _SafePkg_601 = "_-Zj"
 * @identifier _SafeStr_2157 = "_-01s"
 * @identifier _SafeStr_2343 = "_-Z18"
 * @identifier _SafeStr_4000 = "_-31B"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_6562 = "_-61m"
 * @identifier _SafeStr_6578 = "_-w1v"
 * @identifier _SafeStr_6739 = "_-E2b"
 * @identifier _SafeStr_6777 = "_-h1A"
 * @identifier _SafeStr_6794 = "_-V1f"
 * @identifier _SafeStr_6820 = "_-Js"
 * @identifier _SafeStr_6827 = "_-qZ"
 * @identifier _SafeStr_6911 = "_-76"
 * @identifier _SafeStr_7004 = "_-p1E"
 * @identifier _SafeStr_7036 = "_-L2q"
 * @identifier _SafeStr_7048 = "_-U12"
 * @identifier _SafeStr_7060 = "_-120"
 * @identifier _SafeStr_7193 = "_-72K"
 * @identifier _SafeStr_7251 = "_-J2n"
 * @identifier _SafeStr_7262 = "_-IH"
 * @identifier _SafeStr_7337 = "_-6v"
 * @identifier _SafeStr_7451 = "_-a12"
 * @identifier _SafeStr_7640 = "_-yi"
 * @identifier _SafeStr_7709 = "_-SN"
 * @identifier _SafeStr_7746 = "_-bE"
 * @identifier _SafeStr_7973 = "_-bA"
 * @identifier _SafeStr_8016 = "_-3X"
 * @identifier _SafeStr_8028 = "_-G15"
 * @identifier _SafeStr_8083 = "_-21H"
 * @identifier _SafeStr_8270 = "_-KR"
 * @identifier _SafeStr_8742 = "_-a"
 * @identifier _SafeStr_8773 = "_-9i"
 * @identifier _SafeStr_8774 = "_-av"
 * @identifier _SafeStr_9329 = "_-Sw"
 * @identifier _SafeStr_9560 = "_-v2"
 * @identifier _SafeStr_10223 = "_-B1y"
 * @identifier _SafeStr_10261 = "_-p1f"
 * @identifier _SafeStr_10317 = "_-c1j"
 * @identifier _SafeStr_10893 = "_-zn"
 */
