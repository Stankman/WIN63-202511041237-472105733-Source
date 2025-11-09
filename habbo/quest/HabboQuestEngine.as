package com.sulake.habbo.quest
{
   import _SafePkg_477._SafeCls_2039;
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime.IID;
   import com.sulake.core.runtime.IUnknown;
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_53;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.catalog.purse._SafeCls_6093;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.communication.messages.outgoing.quest._SafeCls_582;
   import com.sulake.habbo.communication.messages.outgoing.quest._SafeCls_746;
   import com.sulake.habbo.communication.messages.outgoing.quest._SafeCls_640;
   import com.sulake.habbo.help.IHabboHelp;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.navigator.IHabboNewNavigator;
   import com.sulake.habbo.notifications._SafeCls_4763;
   import com.sulake.habbo.quest.dailytasks.DailyTasksController;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.toolbar.IHabboToolbar;
   import com.sulake.habbo.toolbar.events.HabboToolbarEvent;
   import com.sulake.habbo.tracking._SafeCls_4304;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.iid.IIDDailyTasks;
   import com.sulake.iid.IIDHabboCatalog;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboConfigurationManager;
   import com.sulake.iid.IIDHabboHelp;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboNewNavigator;
   import com.sulake.iid.IIDHabboNotifications;
   import com.sulake.iid.IIDHabboToolbar;
   import com.sulake.iid.IIDHabboTracking;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDRoomEngine;
   import com.sulake.iid.IIDSessionDataManager;
   
   public class HabboQuestEngine extends _SafeCls_54 implements _SafeCls_4726, _SafeCls_75, ILinkEventTracker
   {
      
      private static const _SafeStr_10313:int = 5;
      
      private static const TWINKLE_ANIMATION_START_TIME:int = 800;
      
      private static const TWINKLE_ANIMATION_OBJECT_COUNT:int = 15;
      
      private static const DELAY_BETWEEN_TWINKLE_STARTS:int = 300;
      
      private static const _SafeStr_9934:Array = ["MOVEITEM","ENTEROTHERSROOM","CHANGEFIGURE","FINDLIFEGUARDTOWER","SCRATCHAPET"];
      
      private var _windowManager:_SafeCls_4295;
      
      private var _communication:_SafeCls_59;
      
      private var _localization:_SafeCls_52;
      
      private var _SafeStr_2343:_SafeCls_53;
      
      private var _SafeStr_7793:_SafeCls_5969;
      
      private var _SafeStr_7621:QuestController;
      
      private var _SafeStr_6906:AchievementController;
      
      private var _SafeStr_9171:RoomCompetitionController;
      
      private var _toolbar:IHabboToolbar;
      
      private var _catalog:IHabboCatalog;
      
      private var _navigator:IHabboNewNavigator;
      
      private var _notifications:_SafeCls_4763;
      
      private var _sessionDataManager:ISessionDataManager;
      
      private var _habboHelp:IHabboHelp;
      
      private var _tracking:_SafeCls_4304;
      
      private var _SafeStr_7762:TwinkleImages;
      
      private var _currentlyInRoom:Boolean = false;
      
      private var _roomEngine:IRoomEngine;
      
      private var _SafeStr_3782:Boolean = false;
      
      private var _SafeStr_9230:DailyTasksController;
      
      private var _SafeStr_8027:AchievementsResolutionController;
      
      public function HabboQuestEngine(param1:_SafeCls_65, param2:uint = 0, param3:_SafeCls_55 = null)
      {
         super(param1,param2,param3);
         _SafeStr_7621 = new QuestController(this);
         _SafeStr_6906 = new AchievementController(this);
         _SafeStr_8027 = new AchievementsResolutionController(this);
         _SafeStr_9171 = new RoomCompetitionController(this);
         queueInterface(new IIDHabboCommunicationManager(),onCommunicationComponentInit);
         queueInterface(new IIDHabboWindowManager(),onWindowManagerReady);
         queueInterface(new IIDHabboLocalizationManager(),onLocalizationReady);
         queueInterface(new IIDHabboConfigurationManager(),onConfigurationReady);
         queueInterface(new IIDHabboToolbar(),onToolbarReady);
         queueInterface(new IIDHabboCatalog(),onCatalogReady);
         queueInterface(new IIDHabboNotifications(),onNotificationsReady);
         queueInterface(new IIDHabboHelp(),onHabboHelpReady);
         queueInterface(new IIDHabboNewNavigator(),onHabboNavigatorReady);
         queueInterface(new IIDSessionDataManager(),onSessionDataManagerReady);
         queueInterface(new IIDRoomEngine(),onRoomEngineReady);
         queueInterface(new IIDHabboTracking(),onTrackingReady);
         param1.addLinkEventTracker(this);
         _SafeStr_9230 = new DailyTasksController(this,param1,0,param3);
         param1.attachComponent(_SafeStr_9230,[new IIDDailyTasks()]);
         registerUpdateReceiver(this,5);
      }
      
      public static function moveChildrenToRow(param1:_SafeCls_5986, param2:Array, param3:int, param4:int) : void
      {
         var _loc6_:_SafeCls_5959 = null;
         for each(var _loc5_ in param2)
         {
            _loc6_ = param1.getChildByName(_loc5_);
            if(_loc6_ != null && _loc6_.visible)
            {
               _loc6_.x = param3;
               param3 += _loc6_.width + param4;
            }
         }
      }
      
      override public function dispose() : void
      {
         removeUpdateReceiver(this);
         context.removeLinkEventTracker(this);
         if(_toolbar)
         {
            _toolbar.release(new IIDHabboToolbar());
            _toolbar = null;
         }
         if(_catalog != null)
         {
            _catalog.release(new IIDHabboCatalog());
            _catalog = null;
         }
         if(_notifications != null)
         {
            _notifications.release(new IIDHabboNotifications());
            _notifications = null;
         }
         if(_windowManager != null)
         {
            _windowManager.release(new IIDHabboWindowManager());
            _windowManager = null;
         }
         if(_localization != null)
         {
            _localization.release(new IIDHabboLocalizationManager());
            _localization = null;
         }
         if(_SafeStr_2343 != null)
         {
            _SafeStr_2343.release(new IIDHabboConfigurationManager());
            _SafeStr_2343 = null;
         }
         if(_communication != null)
         {
            _communication.release(new IIDHabboCommunicationManager());
            _communication = null;
         }
         if(_sessionDataManager != null)
         {
            _sessionDataManager.events.removeEventListener("BIRE_BADGE_IMAGE_READY",_SafeStr_6906.onBadgeImageReady);
            _sessionDataManager.release(new IIDSessionDataManager());
            _sessionDataManager = null;
         }
         if(_SafeStr_7793)
         {
            _SafeStr_7793.dispose();
         }
         if(_habboHelp != null)
         {
            _habboHelp.release(new IIDHabboHelp());
            _habboHelp = null;
         }
         if(_navigator != null)
         {
            _navigator.release(new IIDHabboNewNavigator());
            _navigator = null;
         }
         if(_tracking != null)
         {
            _tracking.release(new IIDHabboTracking());
            _tracking = null;
         }
         if(_SafeStr_7762)
         {
            _SafeStr_7762.dispose();
            _SafeStr_7762 = null;
         }
         if(_roomEngine)
         {
            _roomEngine.release(new IIDRoomEngine());
            _roomEngine = null;
         }
         if(_SafeStr_8027)
         {
            _SafeStr_8027.dispose();
            _SafeStr_8027 = null;
         }
         super.dispose();
      }
      
      public function getXmlWindow(param1:String, param2:int = 1) : _SafeCls_5959
      {
         var _loc5_:IAsset = null;
         var _loc3_:XmlAsset = null;
         var _loc4_:_SafeCls_5959 = null;
         try
         {
            _loc5_ = assets.getAssetByName(param1);
            _loc3_ = XmlAsset(_loc5_);
            _loc4_ = _windowManager.buildFromXML(XML(_loc3_.content),param2);
         }
         catch(e:Error)
         {
         }
         return _loc4_;
      }
      
      private function onCommunicationComponentInit(param1:IID = null, param2:IUnknown = null) : void
      {
         _communication = _SafeCls_59(param2);
         _SafeStr_7793 = new _SafeCls_5969(this);
      }
      
      private function onWindowManagerReady(param1:IID = null, param2:IUnknown = null) : void
      {
         _windowManager = _SafeCls_4295(param2);
      }
      
      private function onLocalizationReady(param1:IID = null, param2:IUnknown = null) : void
      {
         _localization = _SafeCls_52(param2);
      }
      
      private function onConfigurationReady(param1:IID, param2:IUnknown) : void
      {
         if(param2 == null)
         {
            return;
         }
         _SafeStr_2343 = param2 as _SafeCls_53;
      }
      
      private function onCatalogReady(param1:IID = null, param2:IUnknown = null) : void
      {
         if(disposed)
         {
            return;
         }
         _catalog = param2 as IHabboCatalog;
      }
      
      private function onNotificationsReady(param1:IID = null, param2:IUnknown = null) : void
      {
         if(disposed)
         {
            return;
         }
         _notifications = param2 as _SafeCls_4763;
      }
      
      private function onSessionDataManagerReady(param1:IID = null, param2:IUnknown = null) : void
      {
         if(disposed)
         {
            return;
         }
         _sessionDataManager = param2 as ISessionDataManager;
         _sessionDataManager.events.addEventListener("BIRE_BADGE_IMAGE_READY",_SafeStr_6906.onBadgeImageReady);
      }
      
      private function onHabboHelpReady(param1:IID = null, param2:IUnknown = null) : void
      {
         if(disposed)
         {
            return;
         }
         _habboHelp = param2 as IHabboHelp;
      }
      
      private function onHabboNavigatorReady(param1:IID = null, param2:IUnknown = null) : void
      {
         if(disposed)
         {
            return;
         }
         _navigator = param2 as IHabboNewNavigator;
      }
      
      private function onRoomEngineReady(param1:IID = null, param2:IUnknown = null) : void
      {
         if(disposed)
         {
            return;
         }
         _roomEngine = param2 as IRoomEngine;
      }
      
      private function onTrackingReady(param1:IID = null, param2:IUnknown = null) : void
      {
         if(disposed)
         {
            return;
         }
         _tracking = param2 as _SafeCls_4304;
      }
      
      public function get communication() : _SafeCls_59
      {
         return _communication;
      }
      
      public function get habboHelp() : IHabboHelp
      {
         return _habboHelp;
      }
      
      public function get windowManager() : _SafeCls_4295
      {
         return _windowManager;
      }
      
      public function get localization() : _SafeCls_52
      {
         return _localization;
      }
      
      public function get questController() : QuestController
      {
         return _SafeStr_7621;
      }
      
      public function get roomCompetitionController() : RoomCompetitionController
      {
         return _SafeStr_9171;
      }
      
      public function get achievementController() : AchievementController
      {
         return _SafeStr_6906;
      }
      
      public function get achievementsResolutionController() : AchievementsResolutionController
      {
         return _SafeStr_8027;
      }
      
      public function get toolbar() : IHabboToolbar
      {
         return _toolbar;
      }
      
      public function get roomEngine() : IRoomEngine
      {
         return _roomEngine;
      }
      
      public function get catalog() : IHabboCatalog
      {
         return _catalog;
      }
      
      public function get tracking() : _SafeCls_4304
      {
         return _tracking;
      }
      
      public function openCatalog(param1:_SafeCls_2039) : void
      {
         var _loc2_:String = param1.catalogPageName;
         if(_loc2_ != "")
         {
            _SafeCls_48.log("Questing->Open Catalog: " + _loc2_);
            _catalog.openCatalogPage(_loc2_);
         }
         else
         {
            _SafeCls_48.log("Questing->Open Catalog: Quest Catalog page name not defined");
            _catalog.openCatalog();
         }
      }
      
      public function openNavigator(param1:_SafeCls_2039) : void
      {
         var _loc3_:String = null;
         var _loc2_:Boolean = hasLocalizedValue(param1.getQuestLocalizationKey() + ".searchtag");
         if(_loc2_)
         {
            _loc3_ = param1.getQuestLocalizationKey() + ".searchtag";
         }
         else
         {
            _loc3_ = param1.getCampaignLocalizationKey() + ".searchtag";
         }
         var _loc4_:String = _localization.getLocalization(_loc3_);
         _SafeCls_48.log("Questing->Open Navigator: " + _loc4_);
         _navigator.performTagSearch(_loc4_);
      }
      
      public function hasQuestRoomsIds() : Boolean
      {
         var _loc1_:String = getQuestRoomIds();
         return _loc1_ != null && _loc1_ != "";
      }
      
      private function getQuestRoomIds() : String
      {
         return _localization.getLocalization("quests." + getSeasonalCampaignCodePrefix() + ".roomids");
      }
      
      public function goToQuestRooms() : void
      {
         if(!hasQuestRoomsIds())
         {
            return;
         }
         var _loc4_:String = getQuestRoomIds();
         var _loc2_:Array = _loc4_.split(",");
         if(_loc2_.length == 0)
         {
            return;
         }
         var _loc3_:int = Math.max(0,Math.min(_loc2_.length - 1,Math.floor(Math.random() * _loc2_.length)));
         var _loc1_:String = _loc2_[_loc3_];
         var _loc5_:int = int(_loc1_);
         _SafeCls_48.log("Forwarding to a guest room: " + _loc5_);
         _navigator.goToRoom(_loc5_);
      }
      
      private function onToolbarReady(param1:IID = null, param2:IUnknown = null) : void
      {
         _toolbar = IHabboToolbar(param2) as IHabboToolbar;
         _toolbar.events.addEventListener("HTE_TOOLBAR_CLICK",onHabboToolbarEvent);
      }
      
      private function onHabboToolbarEvent(param1:HabboToolbarEvent) : void
      {
         if(param1.type == "HTE_TOOLBAR_CLICK")
         {
            if(param1.iconId == "HTIE_ICON_ACHIEVEMENTS")
            {
               _SafeStr_6906.onToolbarClick();
            }
         }
      }
      
      public function ensureAchievementsInitialized() : void
      {
         if(_SafeStr_6906 != null)
         {
            _SafeStr_6906.ensureAchievementsInitialized();
         }
      }
      
      public function showAchievements() : void
      {
         if(_SafeStr_6906 != null)
         {
            _SafeStr_6906.show();
         }
      }
      
      public function showQuests() : void
      {
         if(_SafeStr_7621 != null && !_SafeStr_7621.questsList.isVisible())
         {
            _SafeStr_7621.onToolbarClick();
         }
      }
      
      public function getAchievementLevel(param1:String, param2:String) : int
      {
         if(_SafeStr_6906 != null)
         {
            return _SafeStr_6906.getAchievementLevel(param1,param2);
         }
         return 0;
      }
      
      public function reenableRoomCompetitionWindow() : void
      {
         _SafeStr_9171.dontShowAgain = false;
      }
      
      public function get notifications() : _SafeCls_4763
      {
         return _notifications;
      }
      
      public function get sessionDataManager() : ISessionDataManager
      {
         return _sessionDataManager;
      }
      
      public function send(param1:IMessageComposer) : void
      {
         communication.connection.send(param1);
      }
      
      public function getQuestRowTitle(param1:_SafeCls_2039) : String
      {
         var _loc2_:String = param1.waitPeriodSeconds < 1 ? param1.getQuestLocalizationKey() + ".name" : "quests.list.questdelayed";
         return _localization.getLocalization(_loc2_,_loc2_);
      }
      
      public function getQuestName(param1:_SafeCls_2039) : String
      {
         var _loc2_:String = param1.getQuestLocalizationKey() + ".name";
         return _localization.getLocalization(_loc2_,_loc2_);
      }
      
      public function getQuestDesc(param1:_SafeCls_2039) : String
      {
         var _loc2_:String = param1.getQuestLocalizationKey() + ".desc";
         return _localization.getLocalization(_loc2_,_loc2_);
      }
      
      public function getQuestHint(param1:_SafeCls_2039) : String
      {
         var _loc2_:String = param1.getQuestLocalizationKey() + ".hint";
         return _localization.getLocalization(_loc2_,_loc2_);
      }
      
      public function getCampaignNameByCode(param1:String) : String
      {
         var _loc2_:String = param1 + ".name";
         return _localization.getLocalization(_loc2_,_loc2_);
      }
      
      public function getCampaignName(param1:_SafeCls_2039) : String
      {
         return getCampaignNameByCode(param1.getCampaignLocalizationKey());
      }
      
      public function getAchievementCategoryName(param1:String) : String
      {
         var _loc2_:String = "quests." + param1 + ".name";
         return _localization.getLocalization(_loc2_,_loc2_);
      }
      
      public function setupQuestImage(param1:_SafeCls_5986, param2:_SafeCls_2039) : void
      {
         var _loc3_:IStaticBitmapWrapperWindow = param1.findChildByName("quest_pic_bitmap") as IStaticBitmapWrapperWindow;
         var _loc4_:String = param2.waitPeriodSeconds > 0 ? "quest_timer_questionmark" : (param2.campaignCode + "_" + param2.localizationCode + param2.imageVersion + (isQuestWithPrompts(param2) ? "_a" : "")).toLowerCase();
         _loc3_.assetUri = "${image.library.questing.url}" + _loc4_ + ".png";
      }
      
      public function setupPromptFrameImage(param1:_SafeCls_5986, param2:_SafeCls_2039, param3:String) : void
      {
         var _loc4_:IStaticBitmapWrapperWindow = param1.findChildByName("prompt_pic_" + param3) as IStaticBitmapWrapperWindow;
         _loc4_.assetUri = "${image.library.questing.url}" + (param2.campaignCode + "_" + param2.localizationCode + param2.imageVersion + "_" + param3).toLowerCase() + ".png";
      }
      
      public function setupRewardImage(param1:_SafeCls_5986, param2:int) : void
      {
         var _loc3_:_SafeCls_5959 = param1.findChildByName("currency_icon");
         _loc3_.style = _SafeCls_6093.getIconStyleFor(param2,this,true);
      }
      
      public function setupCampaignImage(param1:_SafeCls_5986, param2:_SafeCls_2039, param3:Boolean) : void
      {
         var _loc4_:IStaticBitmapWrapperWindow = param1.findChildByName("campaign_pic_bitmap") as IStaticBitmapWrapperWindow;
         if(!param3)
         {
            _loc4_.visible = false;
            return;
         }
         _loc4_.visible = true;
         var _loc5_:String = param2.campaignCode;
         if(isSeasonalQuest(param2))
         {
            _loc5_ = getSeasonalCampaignCodePrefix() + "_campaign_icon";
         }
         _loc4_.assetUri = "${image.library.questing.url}" + _loc5_ + ".png";
      }
      
      public function setupAchievementCategoryImage(param1:_SafeCls_5986, param2:AchievementCategory, param3:Boolean) : void
      {
         var _loc4_:IStaticBitmapWrapperWindow = param1.findChildByName("category_pic_bitmap") as IStaticBitmapWrapperWindow;
         _loc4_.assetUri = "${image.library.questing.url}" + (param3 ? "ach_category_" + param2.code : "achicon_" + param2.code) + ".png";
      }
      
      public function isQuestWithPrompts(param1:_SafeCls_2039) : Boolean
      {
         return _SafeStr_9934.indexOf(param1.localizationCode) > -1;
      }
      
      public function refreshReward(param1:Boolean, param2:_SafeCls_5986, param3:int, param4:int) : void
      {
         param1 = param3 < 0 || param4 < 1 ? false : param1;
         var _loc5_:_SafeCls_5959 = param2.findChildByName("reward_caption_txt");
         var _loc6_:_SafeCls_5959 = param2.findChildByName("reward_amount_txt");
         var _loc7_:_SafeCls_5959 = param2.findChildByName("currency_icon");
         _loc6_.visible = param1;
         _loc5_.visible = param1;
         _loc7_.visible = param1;
         if(!param1)
         {
            return;
         }
         _loc6_.caption = "" + param4;
         moveChildrenToRow(param2,["reward_caption_txt","reward_amount_txt","currency_icon"],_loc5_.x,3);
         this.setupRewardImage(param2,param3);
      }
      
      public function update(param1:uint) : void
      {
         _SafeStr_7621.update(param1);
         _SafeStr_6906.update(param1);
         _SafeStr_9230.update(param1);
      }
      
      public function getTwinkleAnimation(param1:_SafeCls_5986) : Animation
      {
         var _loc3_:int = 0;
         if(_SafeStr_7762 == null)
         {
            _SafeStr_7762 = new TwinkleImages(this);
         }
         var _loc4_:int = 800;
         var _loc2_:Animation = new Animation(_SafeCls_6139(param1.findChildByName("twinkle_bitmap")));
         _loc3_ = 0;
         while(_loc3_ < 15)
         {
            _loc2_.addObject(new Twinkle(_SafeStr_7762,_loc4_));
            _loc4_ += 300;
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function get currentlyInRoom() : Boolean
      {
         return _currentlyInRoom;
      }
      
      public function set currentlyInRoom(param1:Boolean) : void
      {
         _currentlyInRoom = param1;
      }
      
      public function isSeasonalCalendarEnabled() : Boolean
      {
         return _SafeStr_2343.getBoolean("seasonalQuestCalendar.enabled");
      }
      
      public function isSeasonalQuest(param1:_SafeCls_2039) : Boolean
      {
         var _loc2_:String = getSeasonalCampaignCodePrefix();
         return _loc2_ != "" && param1.campaignCode.indexOf(_loc2_) == 0;
      }
      
      public function getSeasonalCampaignCodePrefix() : String
      {
         return getProperty("seasonalQuestCalendar.campaignPrefix");
      }
      
      public function setIsFirstLoginOfDay(param1:Boolean) : void
      {
         this._SafeStr_3782 = param1;
      }
      
      public function get isFirstLoginOfDay() : Boolean
      {
         return this._SafeStr_3782;
      }
      
      public function get configuration() : _SafeCls_53
      {
         return _SafeStr_2343;
      }
      
      public function hasLocalizedValue(param1:String) : Boolean
      {
         return _localization.getLocalization(param1,"") != "";
      }
      
      public function get navigator() : IHabboNewNavigator
      {
         return _navigator;
      }
      
      public function requestSeasonalQuests() : void
      {
         send(new _SafeCls_640());
      }
      
      public function requestQuests() : void
      {
         send(new _SafeCls_746());
      }
      
      public function activateQuest(param1:int) : void
      {
         send(new _SafeCls_582(param1));
      }
      
      public function get linkPattern() : String
      {
         return "questengine/";
      }
      
      public function linkReceived(param1:String) : void
      {
         var _loc2_:Array = param1.split("/");
         if(_loc2_.length < 2)
         {
            return;
         }
         switch(_loc2_[1])
         {
            case "gotorooms":
               goToQuestRooms();
               break;
            case "achievements":
               if(_loc2_.length == 3)
               {
                  _SafeStr_6906.show();
                  _SafeStr_6906.selectCategoryInternalLink(_loc2_[2]);
                  break;
               }
               showAchievements();
               break;
            case "calendar":
               _SafeStr_7621.seasonalCalendarWindow.onToolbarClick();
               break;
            case "quests":
               _SafeStr_7621.onToolbarClick();
               break;
            default:
               _SafeCls_48.log("QuestEngine unknown link-type received: " + _loc2_[1]);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_53 = "_-pa"
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_65 = "_-g1t"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_582 = "_-81L"
 * @identifier _SafeCls_640 = "_-t18"
 * @identifier _SafeCls_746 = "_-S1E"
 * @identifier _SafeCls_2039 = "_-A2l"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4304 = "_-SA"
 * @identifier _SafeCls_4726 = "_-sv"
 * @identifier _SafeCls_4763 = "_-N21"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5969 = "_-J1P"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6093 = "_-z11"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafePkg_477 = "_-U1I"
 * @identifier _SafeStr_2343 = "_-Z18"
 * @identifier _SafeStr_3782 = "_-j15"
 * @identifier _SafeStr_6906 = "_-12L"
 * @identifier _SafeStr_7621 = "_-e6"
 * @identifier _SafeStr_7762 = "_-MS"
 * @identifier _SafeStr_7793 = "_-N2Q"
 * @identifier _SafeStr_8027 = "_-91f"
 * @identifier _SafeStr_9171 = "_-42i"
 * @identifier _SafeStr_9230 = "_-2z"
 * @identifier _SafeStr_9934 = "_-W1G"
 * @identifier _SafeStr_10313 = "_-Ok"
 */
