package com.sulake.habbo.toolbar
{
   import _SafePkg_164._SafeCls_192;
   import _SafePkg_296._SafeCls_1158;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.localization._SafeCls_51;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime._SafeCls_1044;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.motion.Motion;
   import com.sulake.habbo.avatar._SafeCls_4301;
   import com.sulake.habbo.campaign.HabboCampaigns;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.catalog.event.CatalogEvent;
   import com.sulake.habbo.catalog.purse.PurseEvent;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.freeflowchat._SafeCls_4303;
   import com.sulake.habbo.friendbar.groupforums.UnseenForumsCountUpdatedEvent;
   import com.sulake.habbo.help.IHabboHelp;
   import com.sulake.habbo.inventory._SafeCls_4308;
   import com.sulake.habbo.inventory.events.HabboInventoryHabboClubEvent;
   import com.sulake.habbo.inventory.events.HabboUnseenItemsUpdatedEvent;
   import com.sulake.habbo.messenger._SafeCls_4300;
   import com.sulake.habbo.messenger.events.MiniMailMessageEvent;
   import com.sulake.habbo.navigator.IHabboNewNavigator;
   import com.sulake.habbo.navigator._SafeCls_4296;
   import com.sulake.habbo.nux.HabboNuxDialogs;
   import com.sulake.habbo.phonenumber.HabboPhoneNumber;
   import com.sulake.habbo.quest._SafeCls_4726;
   import com.sulake.habbo.quest.events.UnseenAchievementsCountUpdateEvent;
   import com.sulake.habbo.quest.events.UnseenDailyTasksCountUpdateEvent;
   import com.sulake.habbo.roomevents.IHabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.events.WiredMenuEvent;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.session.events.PerksUpdatedEvent;
   import com.sulake.habbo.sound._SafeCls_4770;
   import com.sulake.habbo.toolbar.events.HabboToolbarEvent;
   import com.sulake.habbo.toolbar.extensions.CitizenshipVipDiscountPromoExtension;
   import com.sulake.habbo.toolbar.extensions.CitizenshipVipQuestsPromoExtension;
   import com.sulake.habbo.toolbar.extensions.ClubDiscountPromoExtension;
   import com.sulake.habbo.toolbar.extensions.PurseAreaExtension;
   import com.sulake.habbo.toolbar.extensions.SettingsExtension;
   import com.sulake.habbo.toolbar.extensions.VideoOfferExtension;
   import com.sulake.habbo.toolbar.extensions.purse.indicators.SeasonalCurrencyIndicator;
   import com.sulake.habbo.toolbar.offers.OfferExtension;
   import com.sulake.habbo.ui.IRoomUI;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.iid.IIDAvatarRenderManager;
   import com.sulake.iid.IIDCoreLocalizationManager;
   import com.sulake.iid.IIDHabboCampaigns;
   import com.sulake.iid.IIDHabboCatalog;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboConfigurationManager;
   import com.sulake.iid.IIDHabboFreeFlowChat;
   import com.sulake.iid.IIDHabboGroupForumController;
   import com.sulake.iid.IIDHabboHelp;
   import com.sulake.iid.IIDHabboInventory;
   import com.sulake.iid.IIDHabboMessenger;
   import com.sulake.iid.IIDHabboNavigator;
   import com.sulake.iid.IIDHabboNewNavigator;
   import com.sulake.iid.IIDHabboNuxDialogs;
   import com.sulake.iid.IIDHabboPhoneNumber;
   import com.sulake.iid.IIDHabboQuestEngine;
   import com.sulake.iid.IIDHabboRoomUI;
   import com.sulake.iid.IIDHabboSoundManager;
   import com.sulake.iid.IIDHabboUserDefinedRoomEvents;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDSessionDataManager;
   import com.sulake.room.utils.RoomEnterEffect;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.geom.Rectangle;
   import flash.utils.Timer;
   
   public class HabboToolbar extends _SafeCls_54 implements IHabboToolbar
   {
      
      private var _windowManager:_SafeCls_4295;
      
      private var _communicationManager:_SafeCls_59;
      
      private var _SafeStr_6543:BottomBarLeft;
      
      private var _SafeStr_10155:BottomBackgroundBorder;
      
      private var _SafeStr_4000:Boolean;
      
      private var _SafeStr_7029:PurseAreaExtension;
      
      private var _SafeStr_7550:SettingsExtension;
      
      private var _SafeStr_2139:IConnection;
      
      private var _catalog:IHabboCatalog;
      
      private var _messenger:_SafeCls_4300;
      
      private var _navigator:_SafeCls_4296;
      
      private var _newNavigator:IHabboNewNavigator;
      
      private var _roomEvents:IHabboUserDefinedRoomEvents;
      
      private var _SafeStr_9123:SeasonalCurrencyIndicator;
      
      private var _SafeStr_7846:ClubDiscountPromoExtension;
      
      private var _SafeStr_8643:CitizenshipVipQuestsPromoExtension;
      
      private var _SafeStr_7955:CitizenshipVipDiscountPromoExtension;
      
      private var _SafeStr_7738:VideoOfferExtension;
      
      private var _localization:_SafeCls_51;
      
      private var _inventory:_SafeCls_4308;
      
      private var _SafeStr_6876:ExtensionView;
      
      private var _soundManager:_SafeCls_4770;
      
      private var _sessionDataManager:ISessionDataManager;
      
      private var _habboHelp:IHabboHelp;
      
      private var _avatarRenderManager:_SafeCls_4301;
      
      private var _questEngine:_SafeCls_4726;
      
      private var _freeFlowChat:_SafeCls_4303;
      
      private var _roomUI:IRoomUI;
      
      private var _offerExtension:OfferExtension;
      
      private var _SafeStr_7069:Timer;
      
      private var _SafeStr_7519:Timer;
      
      private var _SafeStr_7450:Timer;
      
      public function HabboToolbar(param1:_SafeCls_65, param2:uint = 0, param3:_SafeCls_55 = null)
      {
         super(param1,param2,param3);
         param1.attachComponent(new HabboPhoneNumber(param1,0,param3),[new IIDHabboPhoneNumber()]);
         param1.attachComponent(new HabboNuxDialogs(param1,0,param3),[new IIDHabboNuxDialogs()]);
         param1.attachComponent(new HabboCampaigns(param1,0,param3),[new IIDHabboCampaigns()]);
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboConfigurationManager(),null,true,[{
            "type":"complete",
            "callback":onConfigurationComplete
         }]),new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_59):void
         {
            _communicationManager = param1;
         }),new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_4295):void
         {
            _windowManager = param1;
         },true),new ComponentDependency(new IIDHabboCatalog(),function(param1:IHabboCatalog):void
         {
            _catalog = param1;
         },true,[{
            "type":"CATALOG_INITIALIZED",
            "callback":onCatalogEvent
         },{
            "type":"CATALOG_NOT_READY",
            "callback":onCatalogEvent
         },{
            "type":"CATALOG_NEW_ITEMS_SHOW",
            "callback":onCatalogEvent
         },{
            "type":"CATALOG_NEW_ITEMS_HIDE",
            "callback":onCatalogEvent
         }]),new ComponentDependency(new IIDCoreLocalizationManager(),function(param1:_SafeCls_51):void
         {
            _localization = param1;
         }),new ComponentDependency(new IIDHabboInventory(),function(param1:_SafeCls_4308):void
         {
            _inventory = param1;
         },false,[{
            "type":"HUIUE_UNSEEN_ITEMS_CHANGED",
            "callback":onUnseenItemsUpdate
         },{
            "type":"HIHCE_HABBO_CLUB_CHANGED",
            "callback":onClubChanged
         }]),new ComponentDependency(new IIDHabboSoundManager(),function(param1:_SafeCls_4770):void
         {
            _soundManager = param1;
         }),new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionDataManager = param1;
         },true,[{
            "type":"PUE_perks_updated",
            "callback":onPerksUpdated
         }]),new ComponentDependency(new IIDHabboHelp(),function(param1:IHabboHelp):void
         {
            _habboHelp = param1;
         },false),new ComponentDependency(new IIDHabboFreeFlowChat(),function(param1:_SafeCls_4303):void
         {
            _freeFlowChat = param1;
         },false),new ComponentDependency(new IIDHabboRoomUI(),function(param1:IRoomUI):void
         {
            _roomUI = param1;
         },false),new ComponentDependency(new IIDAvatarRenderManager(),function(param1:_SafeCls_4301):void
         {
            _avatarRenderManager = param1;
         },false),new ComponentDependency(new IIDHabboQuestEngine(),function(param1:_SafeCls_4726):void
         {
            _questEngine = param1;
         },false,[{
            "type":"qe_uacue",
            "callback":onUnseenAchievementsCountUpdate
         },{
            "type":"qe_udtcue",
            "callback":onUnseenDailyTasksCountUpdate
         }]),new ComponentDependency(new IIDHabboMessenger(),function(param1:_SafeCls_4300):void
         {
            _messenger = param1;
         },false,[{
            "type":"MMME_new",
            "callback":onMiniMailUpdate
         },{
            "type":"MMME_unread",
            "callback":onMiniMailUpdate
         },{
            "type":"HUIUE_UNSEEN_ITEMS_CHANGED",
            "callback":onUnseenItemsUpdate
         }]),new ComponentDependency(new IIDHabboGroupForumController(),null,false,[{
            "type":"UNSEEN_FORUMS_COUNT",
            "callback":onUnseenForumsCountUpdate
         }]),new ComponentDependency(new IIDHabboNavigator(),function(param1:_SafeCls_4296):void
         {
            _navigator = param1;
         },false),new ComponentDependency(new IIDHabboNewNavigator(),function(param1:IHabboNewNavigator):void
         {
            _newNavigator = param1;
         },false),new ComponentDependency(new IIDHabboUserDefinedRoomEvents(),function(param1:IHabboUserDefinedRoomEvents):void
         {
            _roomEvents = param1;
         },false,[{
            "type":"WIRED_MENU_BUTTON_PREFERENCE_CHANGED",
            "callback":onWiredMenuEvent
         }])]);
      }
      
      override public function dispose() : void
      {
         _SafeStr_4000 = false;
         _SafeStr_2139 = null;
         destroyClientPromoTimer();
         destroyDimmerTimer();
         destroyOwnRoomPromoTimer();
         if(_SafeStr_6876)
         {
            _SafeStr_6876.dispose();
            _SafeStr_6876 = null;
         }
         if(_SafeStr_7029)
         {
            _SafeStr_7029.dispose();
            _SafeStr_7029 = null;
         }
         if(_SafeStr_7550)
         {
            _SafeStr_7550.dispose();
            _SafeStr_7550 = null;
         }
         if(_offerExtension != null)
         {
            _offerExtension.dispose();
            _offerExtension = null;
         }
         if(_SafeStr_7846)
         {
            _SafeStr_7846.dispose();
            _SafeStr_7846 = null;
         }
         if(_SafeStr_8643)
         {
            _SafeStr_8643.dispose();
            _SafeStr_8643 = null;
         }
         if(_SafeStr_7955)
         {
            _SafeStr_7955.dispose();
            _SafeStr_7955 = null;
         }
         if(_SafeStr_7738)
         {
            _SafeStr_7738.dispose();
            _SafeStr_7738 = null;
         }
         if(_messenger != null)
         {
            if(_messenger.events)
            {
               _messenger.events.removeEventListener("MMME_new",onMiniMailUpdate);
               _messenger.events.removeEventListener("MMME_unread",onMiniMailUpdate);
            }
            _messenger = null;
         }
         if(_SafeStr_6543 != null)
         {
            _SafeStr_6543.dispose();
            _SafeStr_6543 = null;
         }
         super.dispose();
      }
      
      private function onConfigurationComplete(param1:Event) : void
      {
      }
      
      override protected function initComponent() : void
      {
         _SafeStr_2139 = _communicationManager.connection;
         _communicationManager.addHabboConnectionMessageEvent(new _SafeCls_192(onUserRights));
         _SafeStr_10155 = new BottomBackgroundBorder(this);
         _SafeStr_6543 = new BottomBarLeft(this,_windowManager,assets,events);
         _SafeStr_6543.window.visible = false;
         initRoomEnterEffect();
         _SafeStr_6876 = new ExtensionView(_windowManager,assets,this);
         if(_SafeStr_6543 == null)
         {
            _SafeCls_48.log("Error, toolbar view was not available");
            return;
         }
         var _loc3_:String = getProperty("new.user.wing");
         if(_loc3_ != "")
         {
            var _loc1_:int = getInteger("new.user.promo.delay",10) * 1000;
            if(_loc3_ == "social" || _loc3_ == "quest" || _loc3_ == "group" || _loc3_ == "game")
            {
               var _loc2_:int = getInteger("new.user.promo.room.delay",180) * 1000;
            }
         }
      }
      
      private function onPerksUpdated(param1:PerksUpdatedEvent) : void
      {
         if(_SafeStr_6876 && !_SafeStr_4000)
         {
            initPurseAreaExtension();
            initSeasonalCurrencyExtension();
            initVipExtendExtension();
            initCitizenshipVipExtendExtension();
            initCitizenshipVipQuestsExtension();
            initVideoOfferExtension();
            initOfferExtension();
            initSettingsExtension();
            _SafeStr_4000 = true;
         }
      }
      
      private function onCatalogEvent(param1:CatalogEvent) : void
      {
         if(_SafeStr_6543)
         {
            _SafeStr_6543.onCatalogEvent(param1);
         }
      }
      
      private function onWiredMenuEvent(param1:WiredMenuEvent) : void
      {
         if(_SafeStr_6543)
         {
            _SafeStr_6543.onWiredMenuEvent(param1);
         }
      }
      
      private function onUserRights(param1:IMessageEvent) : void
      {
         if(!_SafeStr_7738)
         {
            initVideoOfferExtension();
         }
      }
      
      private function onShowClientPromo(param1:TimerEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:String = null;
         destroyClientPromoTimer();
         var _loc5_:String = getProperty("new.user.wing");
         var _loc6_:String = null;
         switch(_loc5_)
         {
            case "social":
               _loc3_ = "new.user.promo.social";
               _loc2_ = "HTIE_ICON_NAVIGATOR";
               _loc6_ = "NAVIGATOR";
               break;
            case "group":
               _loc3_ = "new.user.promo.group";
               _loc2_ = "HTIE_EXT_GROUP";
               var _loc4_:int = 1;
               break;
            case "quest":
               _loc3_ = "new.user.promo.quest";
               _loc2_ = "HTIE_ICON_PROGRESSION";
               _loc6_ = "QUESTS";
               break;
            case "game":
               _loc3_ = "new.user.promo.game";
               _loc2_ = "HTIE_ICON_GAMES";
               _loc6_ = "GAMES";
               break;
            default:
               return;
         }
         if(getIconLocation(_loc2_) != null)
         {
            _habboHelp.showWelcomeScreen(_loc2_,_loc3_,0,_loc6_);
         }
      }
      
      private function onShowOwnRoomPromo(param1:TimerEvent) : void
      {
         destroyOwnRoomPromoTimer();
         _habboHelp.showWelcomeScreen("HTIE_ICON_NAVIGATOR","new.user.promo.room",0,"NAVIGATOR_ME_TAB");
      }
      
      private function initRoomEnterEffect() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(!isNewIdentity())
         {
            return;
         }
         if(getBoolean("room.enter.effect.enabled"))
         {
            _loc1_ = getInteger("room.enter.effect.delay",4000);
            _loc2_ = getInteger("room.enter.effect.duration",2000);
            RoomEnterEffect.init(_loc1_,_loc2_);
            createAndAttachDimmerWindow(_SafeCls_5986(_SafeStr_6543.window));
            if(_SafeStr_7069 == null)
            {
               _SafeStr_7069 = new Timer(_loc1_ + _loc2_,1);
               _SafeStr_7069.addEventListener("timerComplete",onRemoveDimmer);
               _SafeStr_7069.start();
            }
         }
      }
      
      private function initPurseAreaExtension() : void
      {
         _SafeStr_7029 = new PurseAreaExtension(this,_catalog);
         _SafeStr_7029.getClubArea().onClubChanged();
      }
      
      private function initSettingsExtension() : void
      {
         _SafeStr_7550 = new SettingsExtension(this);
      }
      
      private function initSeasonalCurrencyExtension() : void
      {
         if(getBoolean("seasonalcurrencyindicator.enabled"))
         {
            _SafeStr_9123 = new SeasonalCurrencyIndicator(this,_windowManager,assets,_catalog,_localization);
            var _loc1_:int = _SafeStr_9123.displayedActivityPointType;
            var _loc2_:PurseEvent = new PurseEvent("catalog_purse_activity_point_balance",_catalog.getPurse().getActivityPointsForType(0),0);
            _SafeStr_9123.onBalance(null);
         }
      }
      
      private function initVipExtendExtension() : void
      {
         if(getBoolean("club.membership.extend.vip.promotion.enabled"))
         {
            _SafeStr_7846 = new ClubDiscountPromoExtension(this);
         }
      }
      
      private function initCitizenshipVipQuestsExtension() : void
      {
         if(getBoolean("citizenship.vip.quest.promotion.enabled"))
         {
            _SafeStr_8643 = new CitizenshipVipQuestsPromoExtension(this,_windowManager,assets,events,_localization,_SafeStr_2139);
         }
      }
      
      private function initCitizenshipVipExtendExtension() : void
      {
         if(getBoolean("club.membership.extend.vip.promotion.enabled"))
         {
            _SafeStr_7955 = new CitizenshipVipDiscountPromoExtension(this);
         }
      }
      
      private function initVideoOfferExtension() : void
      {
         var _loc1_:Boolean = !isNewIdentity() || !getBoolean("new.identity.hide.ui");
         if(_catalog.videoOffers.enabled && getBoolean("toolbar.extension.video.promo.enabled") && _loc1_)
         {
            _SafeStr_7738 = new VideoOfferExtension(this);
         }
      }
      
      private function initOfferExtension() : void
      {
         var _loc1_:Boolean = !isNewIdentity() || !getBoolean("new.identity.hide.ui");
         if(getBoolean("offers.enabled") && _loc1_ && !getBoolean("offers.habboclub.enabled"))
         {
            _offerExtension = new OfferExtension(this,_windowManager,assets,_catalog);
         }
      }
      
      public function toggleSettingVisibility() : void
      {
         if(_SafeStr_7550 && _SafeStr_7550.window)
         {
            _SafeStr_7550.window.visible = !_SafeStr_7550.window.visible;
         }
         extensionView.refreshItemWindow();
      }
      
      private function onRemoveDimmer(param1:TimerEvent) : void
      {
         destroyDimmerTimer();
         if(_SafeStr_6543)
         {
            removeDimmer(_SafeStr_6543.window as _SafeCls_5986);
         }
         if(_SafeStr_6876)
         {
            _SafeStr_6876.removeDimmers();
         }
      }
      
      public function createAndAttachDimmerWindow(param1:_SafeCls_5986) : void
      {
         if(RoomEnterEffect.isRunning())
         {
            if(param1 == null)
            {
               return;
            }
            var _loc2_:_SafeCls_5959 = _windowManager.createWindow("toolbar_dimmer","",30,1,0x80 | 0x0800 | 1,new Rectangle(0,0,param1.width,param1.height),null,0);
            null.color = 0;
            null.blend = 0.3;
            param1.addChild(null);
            param1.invalidate();
         }
      }
      
      public function removeDimmer(param1:_SafeCls_5986) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc2_:_SafeCls_5959 = param1.findChildByName("toolbar_dimmer");
         if(_loc2_ != null)
         {
            param1.removeChild(_loc2_);
            param1.invalidate();
            _windowManager.destroy(_loc2_);
         }
      }
      
      public function toggleWindowVisibility(param1:String) : void
      {
         var _loc4_:HabboToolbarEvent = null;
         var _loc5_:HabboToolbarEvent = null;
         var _loc2_:String = HabboToolbarIconEnum[param1];
         if(_loc2_ == "HTIE_ICON_CAMERA")
         {
            _loc4_ = new HabboToolbarEvent("HTE_ICON_CAMERA");
            _loc4_.iconName = "toolBarCameraIcon";
            events.dispatchEvent(_loc4_);
         }
         else
         {
            _loc5_ = new HabboToolbarEvent("HTE_TOOLBAR_CLICK");
            _loc5_.iconId = _loc2_;
            _loc5_.iconName = param1;
            events.dispatchEvent(_loc5_);
         }
         var _loc3_:_SafeCls_1158 = new _SafeCls_1158("Toolbar",param1,"client.toolbar.clicked");
         if(_SafeStr_2139)
         {
            _SafeStr_2139.send(_loc3_);
         }
      }
      
      public function getIconLocation(param1:String) : Rectangle
      {
         if(param1 == "HTIE_EXT_GROUP")
         {
            var _loc2_:Rectangle = _SafeStr_6876.getIconLocation(param1);
         }
         else if(_SafeStr_6543)
         {
            _loc2_ = _SafeStr_6543.getIconLocation(param1);
         }
         if(_SafeStr_7029)
         {
            _loc2_ = _SafeStr_7029.getIconLocation(param1);
         }
         return null;
      }
      
      public function getIcon(param1:String) : _SafeCls_5959
      {
         if(param1 == "HTIE_EXT_GROUP")
         {
            var _loc2_:_SafeCls_5959 = _SafeStr_6876.getIcon(param1);
         }
         else if(_SafeStr_6543)
         {
            _loc2_ = _SafeStr_6543.geIcon(param1);
            if(null as IStaticBitmapWrapperWindow)
            {
               _loc2_ = null.parent;
            }
         }
         if(_SafeStr_7029)
         {
            _loc2_ = _SafeStr_7029.getIcon(param1);
         }
         return null;
      }
      
      public function setUnseenItemCount(param1:String, param2:int) : void
      {
         if(_SafeStr_6543)
         {
            _SafeStr_6543.setUnseenItemCount(param1,param2);
         }
      }
      
      public function setToolbarState(param1:String) : void
      {
         switch(param1)
         {
            case "HTE_STATE_HOTEL_VIEW":
            case "HTE_STATE_GAME_CENTER_VIEW":
               showExtensions(true);
               break;
            case "HTE_STATE_ROOM_VIEW":
               showExtensions(true);
               break;
            case "HTE_STATE_HIDDEN":
               showExtensions(false);
         }
         if(_SafeStr_6876 != null)
         {
            _SafeStr_6876.landingView = param1 == "HTE_STATE_HOTEL_VIEW";
         }
         if(_SafeStr_6543)
         {
            _SafeStr_6543.setToolbarState(param1);
            _SafeStr_6543.window.visible = true;
         }
         if(_habboHelp != null)
         {
            _habboHelp.outsideRoom = param1 != "HTE_STATE_ROOM_VIEW";
         }
         var _loc2_:HabboToolbarEvent = new HabboToolbarEvent("HTE_RESIZED");
         events.dispatchEvent(_loc2_);
      }
      
      private function showExtensions(param1:Boolean) : void
      {
         if(_SafeStr_6876)
         {
            _SafeStr_6876.visible = param1;
         }
      }
      
      public function setIconBitmap(param1:String, param2:BitmapData) : void
      {
         var _loc3_:BitmapData = null;
         if(param2 != null)
         {
            _loc3_ = param2.clone();
         }
         if(_SafeStr_6543)
         {
            _SafeStr_6543.setIconBitmap(param1,param2);
         }
      }
      
      public function getRect() : Rectangle
      {
         if(_SafeStr_6543)
         {
            return _SafeStr_6543.window.rectangle;
         }
         return new Rectangle();
      }
      
      public function get extensionView() : IExtensionView
      {
         return _SafeStr_6876;
      }
      
      public function get soundManager() : _SafeCls_4770
      {
         return _soundManager;
      }
      
      public function createTransitionToIcon(param1:String, param2:BitmapData, param3:int, param4:int) : Motion
      {
         if(_SafeStr_6543 && !_SafeStr_6543.disposed)
         {
            return _SafeStr_6543.animateToIcon(param1,param2,param3,param4);
         }
         param2.dispose();
         return null;
      }
      
      public function isXmasEnabled() : Boolean
      {
         return getBoolean("xmas11.enabled");
      }
      
      public function isValentinesEnabled() : Boolean
      {
         return getBoolean("valentines.enabled");
      }
      
      public function isNewIdentity() : Boolean
      {
         return getInteger("new.identity",0) > 0;
      }
      
      public function setIconVisibility(param1:String, param2:Boolean) : void
      {
         if(_SafeStr_6543)
         {
            _SafeStr_6543.iconVisibility(param1,param2);
         }
      }
      
      private function destroyDimmerTimer() : void
      {
         if(_SafeStr_7069)
         {
            _SafeStr_7069.removeEventListener("timerComplete",onRemoveDimmer);
            _SafeStr_7069.stop();
            _SafeStr_7069 = null;
         }
      }
      
      private function destroyClientPromoTimer() : void
      {
         if(_SafeStr_7519)
         {
            _SafeStr_7519.removeEventListener("timerComplete",onShowClientPromo);
            _SafeStr_7519.stop();
            _SafeStr_7519 = null;
         }
      }
      
      private function destroyOwnRoomPromoTimer() : void
      {
         if(_SafeStr_7450)
         {
            _SafeStr_7450.removeEventListener("timerComplete",onShowOwnRoomPromo);
            _SafeStr_7450.stop();
            _SafeStr_7450 = null;
         }
      }
      
      private function onMiniMailUpdate(param1:MiniMailMessageEvent) : void
      {
         if(!_messenger || !_SafeStr_6543)
         {
            return;
         }
         if(_SafeStr_6543 != null)
         {
            _SafeStr_6543.unseenMiniMailMessageCount = _messenger.getUnseenMiniMailMessageCount();
            _SafeStr_6543.memenu.unseenMinimailsCount = _messenger.getUnseenMiniMailMessageCount();
            setUnseenItemCount("HTIE_ICON_MEMENU",_SafeStr_6543.unseenMeMenuCount);
         }
      }
      
      private function onUnseenAchievementsCountUpdate(param1:UnseenAchievementsCountUpdateEvent) : void
      {
         if(_SafeStr_6543 != null)
         {
            _SafeStr_6543.unseenAchievementCount = param1.count;
            _SafeStr_6543.progmenu.unseenAchievementsCount = param1.count;
            setUnseenItemCount("HTIE_ICON_PROGRESSION",_SafeStr_6543.unseenProgMenuCount);
         }
      }
      
      private function onUnseenDailyTasksCountUpdate(param1:UnseenDailyTasksCountUpdateEvent) : void
      {
         if(_SafeStr_6543 != null)
         {
            _SafeStr_6543.unseenDailyTasksCount = param1.count;
            _SafeStr_6543.progmenu.unseenDailyTaskCount = param1.count;
            setUnseenItemCount("HTIE_ICON_PROGRESSION",_SafeStr_6543.unseenProgMenuCount);
         }
      }
      
      private function onUnseenForumsCountUpdate(param1:UnseenForumsCountUpdatedEvent) : void
      {
         if(_SafeStr_6543 != null)
         {
            _SafeStr_6543.unseenForumsCount = param1.unseenForumsCount;
            _SafeStr_6543.memenu.unseenForumsCount = param1.unseenForumsCount;
            setUnseenItemCount("HTIE_ICON_MEMENU",_SafeStr_6543.unseenMeMenuCount);
         }
      }
      
      public function set onDuty(param1:Boolean) : void
      {
         if(_SafeStr_6543 != null)
         {
            _SafeStr_6543.onDuty = param1;
         }
      }
      
      private function onUnseenItemsUpdate(param1:HabboUnseenItemsUpdatedEvent) : void
      {
         setUnseenItemCount("HTIE_ICON_INVENTORY",param1.inventoryCount);
         setUnseenItemCount("HTIE_ICON_GAMES",param1.getCategoryCount(6));
      }
      
      public function onClubChanged(param1:HabboInventoryHabboClubEvent) : void
      {
         if(_SafeStr_7029 != null)
         {
            _SafeStr_7029.getClubArea().onClubChanged(param1);
         }
         if(_SafeStr_7955 != null)
         {
            _SafeStr_7955.onClubChanged(param1);
         }
         if(_SafeStr_7738 != null)
         {
            _SafeStr_7738.onClubChanged(param1);
         }
         if(_SafeStr_7846 != null)
         {
            _SafeStr_7846.onClubChanged(param1);
         }
      }
      
      public function refreshPurseAreaIndicators() : void
      {
         _SafeStr_7029.refreshIndicators();
      }
      
      public function get toolBarAreaWidth() : int
      {
         if(_SafeStr_6543)
         {
            return _SafeStr_6543.getToolbarAreaWidth();
         }
         return 0;
      }
      
      public function get windowManager() : _SafeCls_4295
      {
         return _windowManager;
      }
      
      public function get avatarRenderManager() : _SafeCls_4301
      {
         return _avatarRenderManager;
      }
      
      public function get sessionDataManager() : ISessionDataManager
      {
         return _sessionDataManager;
      }
      
      public function get communicationManager() : _SafeCls_59
      {
         return _communicationManager;
      }
      
      public function get connection() : IConnection
      {
         return _SafeStr_2139;
      }
      
      public function get navigator() : _SafeCls_4296
      {
         if(_newNavigator != null)
         {
            return _newNavigator.legacyNavigator;
         }
         return null;
      }
      
      public function get questEngine() : _SafeCls_4726
      {
         return _questEngine;
      }
      
      public function get freeFlowChat() : _SafeCls_4303
      {
         return _freeFlowChat;
      }
      
      public function get roomUI() : IRoomUI
      {
         return _roomUI;
      }
      
      public function get inventory() : _SafeCls_4308
      {
         return _inventory;
      }
      
      public function get localization() : _SafeCls_51
      {
         return _localization;
      }
      
      public function get catalog() : IHabboCatalog
      {
         return _catalog;
      }
      
      public function get messenger() : _SafeCls_4300
      {
         return _messenger;
      }
      
      public function get roomEvents() : IHabboUserDefinedRoomEvents
      {
         return _roomEvents;
      }
      
      public function reboot() : void
      {
         (context as _SafeCls_1044).reboot();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_51 = "_-12t"
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_65 = "_-g1t"
 * @identifier _SafeCls_192 = "_-b16"
 * @identifier _SafeCls_1044 = "_-i1J"
 * @identifier _SafeCls_1158 = "_-q1Q"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4296 = "_-I2g"
 * @identifier _SafeCls_4300 = "_-d1Z"
 * @identifier _SafeCls_4301 = "_-82z"
 * @identifier _SafeCls_4303 = "_-K2G"
 * @identifier _SafeCls_4308 = "_-l1r"
 * @identifier _SafeCls_4726 = "_-sv"
 * @identifier _SafeCls_4770 = "_-51W"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafePkg_164 = "_-M1b"
 * @identifier _SafePkg_296 = "_-x1E"
 * @identifier _SafeStr_2139 = "_-2R"
 * @identifier _SafeStr_4000 = "_-31B"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_6876 = "_-an"
 * @identifier _SafeStr_7029 = "_-q1V"
 * @identifier _SafeStr_7069 = "_-lQ"
 * @identifier _SafeStr_7450 = "_-R1F"
 * @identifier _SafeStr_7519 = "_-ji"
 * @identifier _SafeStr_7550 = "_-bn"
 * @identifier _SafeStr_7738 = "_-I2u"
 * @identifier _SafeStr_7846 = "_-fU"
 * @identifier _SafeStr_7955 = "_-5p"
 * @identifier _SafeStr_8643 = "_-F2Y"
 * @identifier _SafeStr_9123 = "_-ep"
 * @identifier _SafeStr_10155 = "_-2X"
 */
