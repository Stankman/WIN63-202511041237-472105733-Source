package com.sulake.habbo.inventory
{
   import _SafePkg_1256._SafeCls_1255;
   import _SafePkg_166._SafeCls_923;
   import _SafePkg_512._SafeCls_511;
   import _SafePkg_433.GetNftCreditsMessageComposer;
   import _SafePkg_433.GetSilverMessageComposer;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.avatar._SafeCls_4301;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.catalog.recycler.IRecycler;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.configuration.enum.HabboComponentFlags;
   import com.sulake.habbo.inventory.badges.Badge;
   import com.sulake.habbo.inventory.badges.BadgesModel;
   import com.sulake.habbo.inventory.bots.BotsModel;
   import com.sulake.habbo.inventory.collectibles.CollectiblesModel;
   import com.sulake.habbo.inventory.effects.EffectsModel;
   import com.sulake.habbo.inventory.events.HabboInventoryEffectsEvent;
   import com.sulake.habbo.inventory.furni.FurniModel;
   import com.sulake.habbo.inventory.items.FurnitureItem;
   import com.sulake.habbo.inventory.items.GroupItem;
   import com.sulake.habbo.inventory.items._SafeCls_6011;
   import com.sulake.habbo.inventory.marketplace.MarketplaceModel;
   import com.sulake.habbo.inventory.pets.PetsModel;
   import com.sulake.habbo.inventory.purse.Purse;
   import com.sulake.habbo.inventory.recycler.RecyclerModel;
   import com.sulake.habbo.inventory.trading.TradingModel;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.notifications._SafeCls_4763;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.session.events.RoomSessionEvent;
   import com.sulake.habbo.session.furniture._SafeCls_5982;
   import com.sulake.habbo.sound._SafeCls_4770;
   import com.sulake.habbo.toolbar.events.HabboToolbarEvent;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.iid.*;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class HabboInventory extends _SafeCls_54 implements _SafeCls_4308, ILinkEventTracker
   {
      
      private var _communication:_SafeCls_59;
      
      private var _SafeStr_7793:_SafeCls_5969;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _sessionDataManager:ISessionDataManager;
      
      private var _localization:_SafeCls_52;
      
      private var _soundManager:_SafeCls_4770;
      
      private var _SafeStr_6543:InventoryMainView;
      
      private var _SafeStr_6613:_SafeCls_58;
      
      private var _roomEngine:IRoomEngine;
      
      private var _SafeStr_7276:IRoomSession;
      
      private var _SafeStr_8272:Array;
      
      private var _SafeStr_6641:Purse;
      
      private var _avatarRenderer:_SafeCls_4301;
      
      private var _catalog:IHabboCatalog;
      
      private var _SafeStr_4000:Boolean;
      
      private var _SafeStr_7194:UnseenItemTracker;
      
      private var _SafeStr_9578:Boolean = false;
      
      private var _notifications:_SafeCls_4763;
      
      private var _SafeStr_6637:String;
      
      private var _SafeStr_2884:Vector.<int>;
      
      private var _SafeStr_2919:Vector.<String>;
      
      private var _SafeStr_6870:Timer;
      
      public function HabboInventory(param1:_SafeCls_65, param2:uint = 0, param3:_SafeCls_55 = null)
      {
         super(param1,param2,param3);
         _SafeStr_6641 = new Purse();
         _SafeStr_8272 = [];
         _SafeStr_2884 = new Vector.<int>(0);
      }
      
      public function get isVisible() : Boolean
      {
         return _SafeStr_6543.isVisible;
      }
      
      public function get isMainViewActive() : Boolean
      {
         return _SafeStr_6543.isActive;
      }
      
      public function get isInitialized() : Boolean
      {
         return _SafeStr_4000;
      }
      
      public function get unseenItemTracker() : _SafeCls_6045
      {
         return _SafeStr_7194;
      }
      
      public function get view() : InventoryMainView
      {
         return _SafeStr_6543;
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_59):void
         {
            _communication = param1;
         }),new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_4295):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_52):void
         {
            _localization = param1;
         }),new ComponentDependency(new IIDRoomEngine(),function(param1:IRoomEngine):void
         {
            _roomEngine = param1;
         }),new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionDataManager = param1;
         }),new ComponentDependency(new IIDHabboCatalog(),function(param1:IHabboCatalog):void
         {
            _catalog = param1;
         }),new ComponentDependency(new IIDAvatarRenderManager(),function(param1:_SafeCls_4301):void
         {
            _avatarRenderer = param1;
         }),new ComponentDependency(new IIDHabboNotifications(),function(param1:_SafeCls_4763):void
         {
            _notifications = param1;
         }),new ComponentDependency(new IIDHabboRoomSessionManager(),null,false,[{
            "type":"RSE_STARTED",
            "callback":roomSessionEventHandler
         },{
            "type":"RSE_ENDED",
            "callback":roomSessionEventHandler
         },{
            "type":"RSDUE_ALLOW_PETS",
            "callback":roomSessionEventHandler
         }]),new ComponentDependency(new IIDHabboToolbar(),null,false,[{
            "type":"HTE_TOOLBAR_CLICK",
            "callback":habboToolbarEventHandler
         }]),new ComponentDependency(new IIDHabboSoundManager(),function(param1:_SafeCls_4770):void
         {
            _soundManager = param1;
         })]);
      }
      
      private function habboToolbarEventHandler(param1:HabboToolbarEvent) : void
      {
         if(_SafeStr_6543 != null)
         {
            _SafeStr_6543.onHabboToolbarEvent(param1);
         }
      }
      
      override protected function initComponent() : void
      {
         if(HabboComponentFlags.isRoomViewerMode(flags))
         {
            return;
         }
         _SafeStr_7793 = new _SafeCls_5969(this);
         context.addLinkEventTracker(this);
         _SafeStr_7194 = new UnseenItemTracker(_communication,events,this);
         _SafeStr_6543 = new InventoryMainView(this,_windowManager,assets);
         _communication.connection.send(new _SafeCls_1255());
         _communication.connection.send(new GetNftCreditsMessageComposer());
         _communication.connection.send(new GetSilverMessageComposer());
         _communication.connection.send(new _SafeCls_923("habbo_club"));
         _communication.connection.send(new _SafeCls_511());
      }
      
      override public function dispose() : void
      {
         var _loc4_:Array = null;
         var _loc1_:int = 0;
         var _loc3_:String = null;
         var _loc2_:IInventoryModel = null;
         if(disposed)
         {
            return;
         }
         if(_SafeStr_6870 != null)
         {
            _SafeStr_6870.stop();
            _SafeStr_6870.removeEventListener("timer",onPurseTimer);
            _SafeStr_6870 = null;
         }
         if(_SafeStr_6613)
         {
            _loc4_ = _SafeStr_6613.getKeys();
            _loc1_ = 0;
            while(_loc1_ < _loc4_.length)
            {
               _loc3_ = _loc4_[_loc1_];
               _loc2_ = _SafeStr_6613.getValue(_loc3_) as IInventoryModel;
               if(_loc2_ != null)
               {
                  _loc2_.dispose();
               }
               _loc1_++;
            }
            _SafeStr_6613.dispose();
            _SafeStr_6613 = null;
         }
         if(_SafeStr_6543 != null)
         {
            _SafeStr_6543.dispose();
            _SafeStr_6543 = null;
         }
         _SafeStr_7276 = null;
         if(_SafeStr_7194 != null)
         {
            _SafeStr_7194.dispose();
            _SafeStr_7194 = null;
         }
         if(_SafeStr_7793 != null)
         {
            _SafeStr_7793.dispose();
            _SafeStr_7793 = null;
         }
         super.dispose();
      }
      
      public function get communication() : _SafeCls_59
      {
         return _communication;
      }
      
      public function getModel(param1:String) : IInventoryModel
      {
         if(!_SafeStr_4000)
         {
            init();
         }
         return _SafeStr_6613.getValue(param1);
      }
      
      public function get furniModel() : FurniModel
      {
         return disposed ? null : FurniModel(getModel("furni"));
      }
      
      public function get tradingModel() : TradingModel
      {
         return disposed ? null : TradingModel(getModel("trading"));
      }
      
      public function get effectsModel() : EffectsModel
      {
         return disposed ? null : EffectsModel(getModel("effects"));
      }
      
      public function get badgesModel() : BadgesModel
      {
         return disposed ? null : BadgesModel(getModel("badges"));
      }
      
      public function get recyclerModel() : RecyclerModel
      {
         return disposed ? null : RecyclerModel(getModel("recycler"));
      }
      
      public function get petsModel() : PetsModel
      {
         return disposed ? null : PetsModel(getModel("pets"));
      }
      
      public function get botsModel() : BotsModel
      {
         return disposed ? null : BotsModel(getModel("bots"));
      }
      
      public function get collectiblesModel() : CollectiblesModel
      {
         return disposed ? null : CollectiblesModel(getModel("collectibles"));
      }
      
      public function get marketplaceModel() : MarketplaceModel
      {
         return disposed ? null : MarketplaceModel(getModel("marketplace"));
      }
      
      public function get sessionData() : ISessionDataManager
      {
         return _sessionDataManager;
      }
      
      public function get roomSession() : IRoomSession
      {
         return _SafeStr_7276;
      }
      
      public function get windowManager() : _SafeCls_4295
      {
         return _windowManager;
      }
      
      public function get clubDays() : int
      {
         return _SafeStr_6641.clubDays;
      }
      
      public function get clubPeriods() : int
      {
         return _SafeStr_6641.clubPeriods;
      }
      
      public function get clubPastPeriods() : int
      {
         return _SafeStr_6641.clubPastPeriods;
      }
      
      public function get clubHasEverBeenMember() : Boolean
      {
         return _SafeStr_6641.clubHasEverBeenMember;
      }
      
      public function get clubIsExpiring() : Boolean
      {
         return _SafeStr_6641.clubIsExpiring;
      }
      
      public function get citizenshipVipIsExpiring() : Boolean
      {
         return _SafeStr_6641.citizenshipVipIsExpiring;
      }
      
      public function get clubMinutesUntilExpiration() : int
      {
         return _SafeStr_6641.minutesUntilExpiration;
      }
      
      public function get clubLevel() : int
      {
         if(clubDays == 0 && clubPeriods == 0)
         {
            return 0;
         }
         if(_SafeStr_6641.isVIP)
         {
            return 2;
         }
         return 1;
      }
      
      public function get hasRoomSession() : Boolean
      {
         return _SafeStr_7276 != null;
      }
      
      public function getSubCategoryViewId() : String
      {
         return _SafeStr_6543.getSubCategoryViewId();
      }
      
      public function setClubStatus(param1:int, param2:int, param3:Boolean, param4:Boolean, param5:Boolean, param6:Boolean, param7:int, param8:int) : void
      {
         _SafeStr_6641.clubPeriods = param1;
         _SafeStr_6641.clubDays = param2;
         _SafeStr_6641.clubHasEverBeenMember = param3;
         _SafeStr_6641.isVIP = param4;
         _SafeStr_6641.clubIsExpiring = param5;
         _SafeStr_6641.citizenshipVipIsExpiring = param6;
         _SafeStr_6641.minutesUntilExpiration = param7;
         _SafeStr_6641.minutesSinceLastModified = param8;
         if(param7 > 0 && param7 < 86400000)
         {
            if(_SafeStr_6870 == null)
            {
               _SafeStr_6870 = new Timer(60000,0);
               _SafeStr_6870.addEventListener("timer",onPurseTimer);
            }
            if(!_SafeStr_6870.running)
            {
               _SafeStr_6870.start();
            }
         }
         else if(_SafeStr_6870 != null)
         {
            _SafeStr_6870.stop();
            _SafeStr_6870.removeEventListener("timer",onPurseTimer);
            _SafeStr_6870 = null;
         }
      }
      
      private function onPurseTimer(param1:TimerEvent) : void
      {
         _communication.connection.send(new _SafeCls_923("habbo_club"));
      }
      
      private function roomSessionEventHandler(param1:RoomSessionEvent) : void
      {
         switch(param1.type)
         {
            case "RSE_STARTED":
               _SafeStr_7276 = param1.session;
               if(_SafeStr_4000)
               {
                  if(petsModel != null)
                  {
                     petsModel.updatePetsAllowed();
                  }
                  if(furniModel != null)
                  {
                     furniModel.updateView();
                  }
               }
               break;
            case "RSE_ENDED":
               _SafeStr_7276 = null;
               if(_SafeStr_4000)
               {
                  deselectAllEffects();
               }
               break;
            case "RSDUE_ALLOW_PETS":
               if(_SafeStr_4000)
               {
                  if(petsModel != null)
                  {
                     petsModel.updatePetsAllowed();
                  }
               }
         }
      }
      
      private function init() : void
      {
         if(!allRequiredDependenciesInjected)
         {
            return;
         }
         _SafeStr_6613 = new _SafeCls_58();
         var _loc7_:MarketplaceModel = new MarketplaceModel(this,_windowManager,_communication,assets,_roomEngine,_localization);
         _SafeStr_6613.add("marketplace",_loc7_);
         var _loc1_:FurniModel = new FurniModel(this,_loc7_,_windowManager,_communication,assets,_roomEngine,_catalog,_soundManager,_localization);
         _SafeStr_6613.add("furni",_loc1_);
         if(!mergeRentFurni)
         {
            _SafeStr_6613.add("rentables",_loc1_);
         }
         var _loc9_:CollectiblesModel = new CollectiblesModel(this,_windowManager,_communication,assets,_roomEngine,_catalog,_avatarRenderer);
         _SafeStr_6613.add("collectibles",_loc9_);
         var _loc2_:BadgesModel = new BadgesModel(this,_windowManager,_communication,assets);
         _SafeStr_6613.add("badges",_loc2_);
         var _loc4_:EffectsModel = new EffectsModel(this,_windowManager,_communication,assets,_localization);
         _SafeStr_6613.add("effects",_loc4_);
         var _loc5_:TradingModel = new TradingModel(this,_windowManager,_communication,assets,_roomEngine,_localization,_soundManager,_notifications);
         _SafeStr_6613.add("trading",_loc5_);
         var _loc3_:RecyclerModel = new RecyclerModel(this,_windowManager,_communication,assets,_roomEngine,_localization);
         _SafeStr_6613.add("recycler",_loc3_);
         var _loc8_:PetsModel = new PetsModel(this,_windowManager,_communication,assets,_roomEngine,_catalog);
         _SafeStr_6613.add("pets",_loc8_);
         var _loc6_:BotsModel = new BotsModel(this,_windowManager,_communication,assets,_roomEngine,_catalog,_avatarRenderer);
         _SafeStr_6613.add("bots",_loc6_);
         _SafeStr_4000 = true;
      }
      
      public function getCategoryWindowContainer(param1:String) : _SafeCls_5986
      {
         var _loc2_:IInventoryModel = IInventoryModel(_SafeStr_6613.getValue(param1));
         if(_loc2_ == null)
         {
            return null;
         }
         return _loc2_.getWindowContainer();
      }
      
      public function updateView(param1:String) : void
      {
         var _loc2_:IInventoryModel = IInventoryModel(_SafeStr_6613.getValue(param1));
         if(_loc2_ == null)
         {
            return;
         }
         return _loc2_.updateView();
      }
      
      public function getCategorySubWindowContainer(param1:String) : _SafeCls_5986
      {
         var _loc2_:IInventoryModel = IInventoryModel(_SafeStr_6613.getValue(param1));
         return _loc2_ == null ? null : _loc2_.getWindowContainer();
      }
      
      public function getActivatedAvatarEffects() : Array
      {
         return effectsModel == null ? [] : effectsModel.getEffects(1);
      }
      
      public function getAvatarEffects() : Array
      {
         return effectsModel == null ? [] : effectsModel.getEffects();
      }
      
      public function setEffectSelected(param1:int) : void
      {
         var _loc2_:EffectsModel = effectsModel;
         if(_loc2_ == null)
         {
            return;
         }
         _loc2_.useEffect(param1);
         notifyChangedEffects();
      }
      
      public function setEffectDeselected(param1:int) : void
      {
         var _loc2_:EffectsModel = effectsModel;
         if(_loc2_ == null)
         {
            return;
         }
         _loc2_.stopUsingEffect(param1,true);
         notifyChangedEffects();
      }
      
      public function deselectAllEffects(param1:Boolean = false) : void
      {
         var _loc2_:EffectsModel = effectsModel;
         if(_loc2_ == null)
         {
            return;
         }
         _loc2_.stopUsingAllEffects(true,true,param1);
         notifyChangedEffects();
      }
      
      public function getAvatarEffect(param1:int) : _SafeCls_5974
      {
         return effectsModel == null ? null : effectsModel.getEffectInterface(param1);
      }
      
      public function closeView() : void
      {
         if(_SafeStr_6543 && _SafeStr_6543.isVisible)
         {
            _SafeStr_6543.hideInventory();
         }
      }
      
      public function showView() : void
      {
         if(_SafeStr_6543)
         {
            _SafeStr_6543.showInventory();
         }
      }
      
      public function get isMainViewInitialized() : Boolean
      {
         return _SafeStr_6543.mainContainer != null;
      }
      
      public function initializeFurniturePage() : void
      {
         if(_SafeStr_6543)
         {
            toggleInventoryPage("furni");
            _SafeStr_6543.hideInventory();
         }
      }
      
      public function toggleInventoryPage(param1:String, param2:String = null, param3:Boolean = false) : void
      {
         _SafeStr_6637 = param1;
         var _loc4_:Boolean = _SafeStr_6543.toggleCategoryView(param1,false,param3);
         if(_loc4_)
         {
            inventoryViewOpened(param1);
            if(param2 != null)
            {
               IInventoryModel(_SafeStr_6613.getValue(_SafeStr_6637)).selectItemById(param2);
            }
         }
         if(!_loc4_)
         {
            events.dispatchEvent(new Event("HABBO_INVENTORY_TRACKING_EVENT_CLOSED"));
         }
      }
      
      public function toggleInventorySubPage(param1:String) : void
      {
         var _loc2_:int = 0;
         var _loc3_:IInventoryModel = null;
         _SafeStr_6543.toggleSubCategoryView(param1,false);
         _loc2_ = 0;
         while(_loc2_ < _SafeStr_6613.length)
         {
            _loc3_ = _SafeStr_6613.getWithIndex(_loc2_) as IInventoryModel;
            _loc3_.subCategorySwitch(param1);
            _loc2_++;
         }
         var _loc4_:* = param1;
         if("trading" === _loc4_)
         {
            _SafeStr_6543.toggleCategoryView("furni",false);
         }
      }
      
      public function updateSubView() : void
      {
         _SafeStr_6543.updateSubCategoryView();
      }
      
      public function closingInventoryView() : void
      {
         var _loc1_:int = 0;
         var _loc2_:IInventoryModel = null;
         if(_SafeStr_6613)
         {
            _loc1_ = 0;
            while(_loc1_ < _SafeStr_6613.length)
            {
               _loc2_ = _SafeStr_6613.getWithIndex(_loc1_) as IInventoryModel;
               _loc2_.closingInventoryView();
               _loc1_++;
            }
         }
         events.dispatchEvent(new Event("HABBO_INVENTORY_TRACKING_EVENT_CLOSED"));
      }
      
      public function preparingInventoryView() : void
      {
         if(!_SafeStr_4000)
         {
            init();
         }
      }
      
      public function inventoryViewOpened(param1:String) : void
      {
         var _loc2_:int = 0;
         var _loc3_:IInventoryModel = null;
         _loc2_ = 0;
         while(_loc2_ < _SafeStr_6613.length)
         {
            _loc3_ = _SafeStr_6613.getWithIndex(_loc2_) as IInventoryModel;
            _loc3_.categorySwitch(param1);
            _loc2_++;
         }
      }
      
      public function setupTrading(param1:int, param2:String) : void
      {
         if(!_SafeStr_4000)
         {
            init();
         }
         var _loc3_:TradingModel = tradingModel;
         if(_loc3_ == null)
         {
            return;
         }
         _loc3_.requestOpenTrading(param1);
      }
      
      public function get tradingActive() : Boolean
      {
         return tradingModel?.running;
      }
      
      public function onTradeActiveChanged(param1:Boolean = false) : void
      {
         if(web3tradeEnabled)
         {
            view.disableNonTradingTabs(tradingActive);
            view.showCollectiblesTab(tradingActive);
            if(param1)
            {
               collectiblesModel.onTradeComplete();
            }
         }
      }
      
      public function get web3tradeEnabled() : Boolean
      {
         return getBoolean("web3trade.enabled");
      }
      
      public function setupRecycler(param1:Boolean) : void
      {
         if(recyclerModel != null)
         {
            if(param1)
            {
               recyclerModel.startRecycler();
            }
            else
            {
               recyclerModel.stopRecycler();
            }
         }
      }
      
      public function requestSelectedFurniToRecycler() : int
      {
         return recyclerModel != null ? recyclerModel.lockSelectedFurni() : 0;
      }
      
      public function returnInventoryFurniFromRecycler(param1:int) : Boolean
      {
         return recyclerModel != null ? recyclerModel.releaseFurni(param1) : false;
      }
      
      public function canUserOfferToTrade() : Boolean
      {
         var _loc1_:TradingModel = tradingModel;
         return _loc1_ != null ? _loc1_.ownUserCanTrade : false;
      }
      
      public function setInventoryCategoryInit(param1:String, param2:Boolean = true) : Boolean
      {
         var _loc3_:int = 0;
         if(param2)
         {
            if(_SafeStr_8272.indexOf(param1) == -1)
            {
               _SafeStr_8272.push(param1);
               return true;
            }
         }
         else
         {
            _loc3_ = int(_SafeStr_8272.indexOf(param1));
            if(_loc3_ >= 0)
            {
               _SafeStr_8272.splice(_loc3_,1);
            }
            if(_SafeStr_6543 != null && _SafeStr_6543.isVisible)
            {
               if(param1 != "rentables")
               {
                  requestInventoryCategoryInit(param1);
               }
            }
         }
         return false;
      }
      
      public function isInventoryCategoryInit(param1:String) : Boolean
      {
         return _SafeStr_8272.indexOf(param1) >= 0;
      }
      
      public function checkCategoryInitilization(param1:String) : Boolean
      {
         if(isInventoryCategoryInit(param1))
         {
            return true;
         }
         requestInventoryCategoryInit(param1);
         return false;
      }
      
      public function requestInventoryCategoryInit(param1:String) : void
      {
         var _loc2_:IInventoryModel = _SafeStr_6613.getValue(param1) as IInventoryModel;
         if(_loc2_ != null)
         {
            _loc2_.requestInitialization();
         }
      }
      
      public function notifyChangedEffects() : void
      {
         events.dispatchEvent(new HabboInventoryEffectsEvent("HIEE_EFFECTS_CHANGED"));
      }
      
      public function get localization() : _SafeCls_52
      {
         return _localization;
      }
      
      public function requestSelectedFurniToMover(param1:_SafeCls_6011) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:Boolean = false;
         if(param1.isWallItem)
         {
            _loc3_ = 20;
         }
         else
         {
            _loc3_ = 10;
         }
         if(param1.category == 6)
         {
            _loc2_ = _roomEngine.initializeRoomObjectInsert("inventory",param1.id,_loc3_,param1.type,param1.stuffData.getLegacyString());
         }
         else
         {
            _loc2_ = _roomEngine.initializeRoomObjectInsert("inventory",param1.id,_loc3_,param1.type,param1.extra.toString(),param1.stuffData);
         }
         return _loc2_;
      }
      
      public function getFloorItemById(param1:int) : _SafeCls_6011
      {
         var _loc2_:_SafeCls_6011 = null;
         for each(var _loc3_ in furniModel.furniData)
         {
            _loc2_ = _loc3_.getItem(param1);
            if(_loc2_ != null && !_loc2_.isWallItem)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getWallItemById(param1:int) : _SafeCls_6011
      {
         var _loc2_:_SafeCls_6011 = null;
         for each(var _loc3_ in furniModel.furniData)
         {
            _loc2_ = _loc3_.getItem(param1);
            if(_loc2_ != null && _loc2_.isWallItem)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getNonRentedInventoryIds(param1:String, param2:int, param3:Boolean) : Array
      {
         var _loc5_:FurniModel = _SafeStr_6613.getValue(param1);
         if(!_loc5_)
         {
            return null;
         }
         var _loc4_:GroupItem = furniModel.getGroupItemByItemTypeId(param2,param3);
         if(!_loc4_)
         {
            return null;
         }
         return _loc4_.getNonRentedFurnitureIds();
      }
      
      public function placePetToRoom(param1:int, param2:Boolean = false) : Boolean
      {
         return petsModel.placePetToRoom(param1,param2);
      }
      
      public function get mergeRentFurni() : Boolean
      {
         return true;
      }
      
      public function updateUnseenItemCounts() : void
      {
         var _loc4_:int = 0;
         _loc4_ = _SafeStr_7194.getCount(1);
         _SafeStr_6543.updateUnseenFurniCount(_loc4_);
         _loc4_ = _SafeStr_7194.getCount(2);
         _SafeStr_6543.updateUnseenRentedFurniCount(_loc4_);
         var _loc1_:int = _SafeStr_7194.getCount(3);
         _SafeStr_6543.updateUnseenPetsCount(_loc1_);
         var _loc3_:int = _SafeStr_7194.getCount(4);
         _SafeStr_6543.updateUnseenBadgeCount(_loc3_);
         var _loc2_:int = _SafeStr_7194.getCount(5);
         _SafeStr_6543.updateUnseenBotCount(_loc2_);
      }
      
      public function removeUnseenFurniCounter(param1:int) : Boolean
      {
         var _loc2_:Boolean = furniModel.removeUnseenFurniCounter(param1);
         if(_loc2_)
         {
            updateUnseenItemCounts();
         }
         return _loc2_;
      }
      
      public function removeUnseenPetCounter(param1:int) : Boolean
      {
         var _loc2_:Boolean = petsModel.removeUnseenFurniCounter(param1);
         if(_loc2_)
         {
            updateUnseenItemCounts();
         }
         return _loc2_;
      }
      
      public function get botsMax() : int
      {
         return getInteger("inventory.bots.max",150);
      }
      
      public function get catalog() : IHabboCatalog
      {
         return _catalog;
      }
      
      public function get currentCategoryId() : String
      {
         return _SafeStr_6637;
      }
      
      public function getFurnitureData(param1:int, param2:String) : _SafeCls_5982
      {
         if(_sessionDataManager == null)
         {
            return null;
         }
         if(param2 == "s")
         {
            var _loc3_:_SafeCls_5982 = _sessionDataManager.getFloorItemData(param1);
         }
         if(param2 == "i")
         {
            _loc3_ = _sessionDataManager.getWallItemData(param1);
         }
         return null;
      }
      
      public function getFurnitureDataByName(param1:String, param2:String, param3:int = 0) : _SafeCls_5982
      {
         if(_sessionDataManager == null)
         {
            return null;
         }
         if(param2 == "s")
         {
            var _loc4_:_SafeCls_5982 = _sessionDataManager.getFloorItemDataByName(param1);
         }
         if(param2 == "i")
         {
            _loc4_ = _sessionDataManager.getWallItemDataByName(param1);
         }
         return null;
      }
      
      public function get linkPattern() : String
      {
         return "inventory/";
      }
      
      public function linkReceived(param1:String) : void
      {
         var _loc2_:Array = param1.split("/");
         if(_loc2_.length < 2)
         {
            return;
         }
         var _loc3_:* = _loc2_[1];
         if("open" !== _loc3_)
         {
            _SafeCls_48.log("Inventory unknown link-type received: " + _loc2_[1]);
         }
         else if(_loc2_.length == 2)
         {
            toggleInventoryPage("furni");
         }
         else if(_loc2_.length == 3)
         {
            toggleInventoryPage(_loc2_[2]);
         }
         else if(_loc2_.length == 4)
         {
            toggleInventoryPage(_loc2_[2],_loc2_[3]);
         }
      }
      
      public function getAllMyBadgeIds(param1:Array) : Array
      {
         var _loc2_:BadgesModel = _SafeStr_6613.getValue("badges");
         var _loc4_:Array = [];
         if(_loc2_.getBadges().length == 0 && !_SafeStr_9578)
         {
            badgesModel.requestInitialization();
            _SafeStr_9578 = true;
         }
         for each(var _loc3_ in _loc2_.getBadges())
         {
            if(param1 == null || param1.indexOf(_loc3_.badgeId) == -1)
            {
               _loc4_.push(_loc3_.badgeId);
            }
         }
         return _loc4_;
      }
      
      public function hasFigureSetIdInInventory(param1:int) : Boolean
      {
         return _SafeStr_2884.indexOf(param1) > -1;
      }
      
      public function hasBoundFigureSetFurniture(param1:String) : Boolean
      {
         return _SafeStr_2919.indexOf(param1) > -1;
      }
      
      public function updatePurchasedFigureSetIds(param1:Vector.<int>, param2:Vector.<String>) : void
      {
         _SafeStr_2884 = param1;
         _SafeStr_2919 = param2;
      }
      
      public function getLastActivatedEffect() : int
      {
         return effectsModel.lastActivatedEffect;
      }
      
      public function get avatarRenderer() : _SafeCls_4301
      {
         return _avatarRenderer;
      }
      
      public function recycleSelectedFurni() : void
      {
         var _loc2_:GroupItem = null;
         var _loc1_:FurnitureItem = null;
         var _loc3_:int = 0;
         var _loc4_:IRecycler = catalog.getRecycler();
         if(_loc4_ != null)
         {
            _loc2_ = furniModel.getSelectedItem();
            if(_loc2_ == null)
            {
               return;
            }
            _loc1_ = _loc2_.peek();
            if(_loc1_ == null)
            {
               return;
            }
            _loc3_ = _loc1_.isWallItem ? 20 : 10;
            _loc4_.placeObjectAtSlot(-1,_loc1_.id,_loc3_,_loc1_.type,String(_loc1_.extra),true);
         }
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
 * @identifier _SafeCls_511 = "_-hf"
 * @identifier _SafeCls_923 = "_-WD"
 * @identifier _SafeCls_1255 = "_-H23"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4301 = "_-82z"
 * @identifier _SafeCls_4308 = "_-l1r"
 * @identifier _SafeCls_4763 = "_-N21"
 * @identifier _SafeCls_4770 = "_-51W"
 * @identifier _SafeCls_5969 = "_-J1P"
 * @identifier _SafeCls_5974 = "_-yz"
 * @identifier _SafeCls_5982 = "_-111"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6011 = "_-zr"
 * @identifier _SafeCls_6045 = "_-41e"
 * @identifier _SafePkg_166 = "_-71J"
 * @identifier _SafePkg_433 = "_-qy"
 * @identifier _SafePkg_512 = "_-A2Z"
 * @identifier _SafePkg_1256 = "_-22X"
 * @identifier _SafeStr_2884 = "_-a1O"
 * @identifier _SafeStr_2919 = "_-O1p"
 * @identifier _SafeStr_4000 = "_-31B"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_6613 = "_-sg"
 * @identifier _SafeStr_6637 = "_-B13"
 * @identifier _SafeStr_6641 = "_-XP"
 * @identifier _SafeStr_6870 = "_-625"
 * @identifier _SafeStr_7194 = "_-fw"
 * @identifier _SafeStr_7276 = "_-cC"
 * @identifier _SafeStr_7793 = "_-N2Q"
 * @identifier _SafeStr_8272 = "_-31X"
 * @identifier _SafeStr_9578 = "_-N1T"
 */
