package com.sulake.habbo.session
{
   import _SafePkg_314._SafeCls_313;
   import _SafePkg_773._SafeCls_795;
   import _SafePkg_432._SafeCls_1045;
   import _SafePkg_272._SafeCls_271;
   import _SafePkg_162._SafeCls_311;
   import _SafePkg_162._SafeCls_299;
   import _SafePkg_162._SafeCls_714;
   import _SafePkg_162._SafeCls_1152;
   import _SafePkg_166._SafeCls_778;
   import _SafePkg_166._SafeCls_1224;
   import _SafePkg_166._SafeCls_1270;
   import _SafePkg_1713._SafeCls_1712;
   import _SafePkg_283._SafeCls_471;
   import _SafePkg_283._SafeCls_282;
   import _SafePkg_1567._SafeCls_1777;
   import _SafePkg_207._SafeCls_587;
   import _SafePkg_270._SafeCls_420;
   import _SafePkg_1357._SafeCls_1356;
   import _SafePkg_1357._SafeCls_1583;
   import _SafePkg_1357._SafeCls_1901;
   import _SafePkg_389._SafeCls_653;
   import _SafePkg_389._SafeCls_388;
   import _SafePkg_389._SafeCls_439;
   import _SafePkg_1364._SafeCls_1548;
   import _SafePkg_1416._SafeCls_1415;
   import _SafePkg_266._SafeCls_1185;
   import _SafePkg_266._SafeCls_954;
   import _SafePkg_266._SafeCls_265;
   import _SafePkg_266._SafeCls_943;
   import _SafePkg_164._SafeCls_723;
   import _SafePkg_164._SafeCls_163;
   import _SafePkg_164._SafeCls_192;
   import _SafePkg_1407._SafeCls_1479;
   import _SafePkg_1487._SafeCls_1894;
   import _SafePkg_199._SafeCls_467;
   import _SafePkg_172._SafeCls_1097;
   import _SafePkg_928._SafeCls_1265;
   import _SafePkg_877._SafeCls_876;
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_6061;
   import com.sulake.core.window.utils._SafeCls_5964;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.session.events.MysteryBoxKeysUpdateEvent;
   import com.sulake.habbo.session.events.SessionDataPreferencesEvent;
   import com.sulake.habbo.session.events.SessionDataToWidgetEvent;
   import com.sulake.habbo.session.events.UserNameUpdateEvent;
   import com.sulake.habbo.session.furniture.FurnitureDataParser;
   import com.sulake.habbo.session.furniture._SafeCls_5982;
   import com.sulake.habbo.session.furniture._SafeCls_4307;
   import com.sulake.habbo.session.product.ProductDataParser;
   import com.sulake.habbo.session.product._SafeCls_6043;
   import com.sulake.habbo.session.product._SafeCls_4306;
   import com.sulake.habbo.utils.HabboWebTools;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.iid.*;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.utils.Dictionary;
   
   public class SessionDataManager extends _SafeCls_54 implements ISessionDataManager
   {
      
      public static const _SafeStr_9784:uint = 1;
      
      private var _communication:_SafeCls_59;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _roomSessionManager:IRoomSessionManager;
      
      private var _SafeStr_7480:PerkManager;
      
      private var _SafeStr_2485:int;
      
      private var _name:String;
      
      private var _SafeStr_2519:String;
      
      private var _SafeStr_2253:String;
      
      private var _realName:String;
      
      private var _SafeStr_3516:int = 0;
      
      private var _SafeStr_3760:int = 0;
      
      private var _SafeStr_3338:int = 0;
      
      private var _SafeStr_3321:int = 0;
      
      private var _SafeStr_3748:int = 0;
      
      private var _SafeStr_3810:Boolean = true;
      
      private var _SafeStr_9323:Vector.<int>;
      
      private var _SafeStr_7495:Vector.<int>;
      
      private var _systemOpen:Boolean;
      
      private var _SafeStr_9999:Boolean;
      
      private var _SafeStr_2487:Dictionary;
      
      private var _SafeStr_7110:ProductDataParser;
      
      private var _floorItems:_SafeCls_58;
      
      private var _wallItems:_SafeCls_58;
      
      private var _SafeStr_7301:_SafeCls_58;
      
      private var _SafeStr_7356:_SafeCls_58;
      
      private var _SafeStr_7455:FurnitureDataParser;
      
      private var _SafeStr_6786:FurnitureDataParser;
      
      private var _SafeStr_7058:BadgeImageManager;
      
      private var _SafeStr_9728:HabboGroupInfoManager;
      
      private var _SafeStr_8449:IgnoredUsersManager;
      
      private var _localization:_SafeCls_52;
      
      private var _SafeStr_8731:Boolean = false;
      
      private var _productDataListeners:Array;
      
      private var _furniDataListeners:Array;
      
      private var _SafeStr_3333:int;
      
      private var _SafeStr_3504:int;
      
      private var _SafeStr_9140:int = 0;
      
      private var _SafeStr_3041:int = -1;
      
      private var _isAmbassador:Boolean;
      
      private var _SafeStr_9576:Boolean;
      
      private var _SafeStr_9101:Boolean;
      
      private var _SafeStr_2681:int;
      
      private var _SafeStr_3781:Boolean = false;
      
      private var _mysteryBoxColor:String;
      
      private var _mysteryKeyColor:String;
      
      private var _SafeStr_9916:Boolean = false;
      
      private var _SafeStr_8603:Boolean = false;
      
      private var _newFurniDataHash:String = null;
      
      public function SessionDataManager(param1:_SafeCls_65, param2:uint = 0, param3:_SafeCls_55 = null)
      {
         super(param1,param2,param3);
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_4295):void
         {
            _windowManager = param1;
         },false),new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_59):void
         {
            _communication = param1;
         },(flags & 1) == 0),new ComponentDependency(new IIDHabboConfigurationManager(),null,true,[{
            "type":"complete",
            "callback":onConfigurationComplete
         }]),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_52):void
         {
            _localization = param1;
         }),new ComponentDependency(new IIDHabboRoomSessionManager(),function(param1:IRoomSessionManager):void
         {
            _roomSessionManager = param1;
         },false)]);
      }
      
      private function onConfigurationComplete(param1:Event) : void
      {
         _SafeStr_2487 = new Dictionary();
         _floorItems = new _SafeCls_58();
         _wallItems = new _SafeCls_58();
         _SafeStr_7301 = new _SafeCls_58();
         _SafeStr_7356 = new _SafeCls_58();
         initFurnitureData();
         initProductData();
         initBadgeImageManager();
      }
      
      override protected function initComponent() : void
      {
         if(_communication)
         {
            _communication.addHabboConnectionMessageEvent(new _SafeCls_1097(onRoomReady) as IMessageEvent);
            _communication.addHabboConnectionMessageEvent(new _SafeCls_714(onEmailStatus));
            _communication.addHabboConnectionMessageEvent(new _SafeCls_311(onAccountSafetyLockStatusChanged));
            _communication.addHabboConnectionMessageEvent(new _SafeCls_723(onUserObject));
            _communication.addHabboConnectionMessageEvent(new _SafeCls_471(onChangeUserNameResult));
            _communication.addHabboConnectionMessageEvent(new _SafeCls_653(onPurchasableChatStyleChanged));
            _communication.addHabboConnectionMessageEvent(new _SafeCls_420(onPetRespectFailed));
            _communication.addHabboConnectionMessageEvent(new _SafeCls_282(onFigureUpdate));
            _communication.addHabboConnectionMessageEvent(new _SafeCls_313(onAccountPreferences));
            _communication.addHabboConnectionMessageEvent(new _SafeCls_388(onNftChatStyles));
            _communication.addHabboConnectionMessageEvent(new _SafeCls_192(onUserRights));
            _communication.addHabboConnectionMessageEvent(new _SafeCls_1152(onInClientLink));
            _communication.addHabboConnectionMessageEvent(new _SafeCls_163(onNoobnessLevelEvent));
            _communication.addHabboConnectionMessageEvent(new _SafeCls_439(onPurchasableChatStyles));
            _communication.addHabboConnectionMessageEvent(new _SafeCls_271(onAvailabilityStatus));
            _communication.addHabboConnectionMessageEvent(new _SafeCls_299(onUserNameChange));
            _communication.addHabboConnectionMessageEvent(new _SafeCls_795(onMysteryBoxKeys));
            _communication.addHabboConnectionMessageEvent(new _SafeCls_467(onUserChange));
         }
         _SafeStr_9728 = new HabboGroupInfoManager(this);
         _SafeStr_8449 = new IgnoredUsersManager(this);
         _SafeStr_7480 = new PerkManager(this);
         _productDataListeners = [];
         _furniDataListeners = [];
         if(_communication)
         {
            initSessionData();
         }
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_floorItems)
         {
            _floorItems.dispose();
            _floorItems = null;
         }
         if(_SafeStr_7301)
         {
            _SafeStr_7301.dispose();
            _SafeStr_7301 = null;
         }
         if(_SafeStr_7356)
         {
            _SafeStr_7356.dispose();
            _SafeStr_7356 = null;
         }
         if(_SafeStr_7480)
         {
            _SafeStr_7480.dispose();
            _SafeStr_7480 = null;
         }
         _furniDataListeners = null;
         if(_SafeStr_7455)
         {
            _SafeStr_7455.dispose();
            _SafeStr_7455 = null;
         }
         if(_SafeStr_6786)
         {
            _SafeStr_6786.removeEventListener("FDP_furniture_data_ready",onFurnitureReady);
            _SafeStr_6786.dispose();
            _SafeStr_6786 = null;
         }
         if(_SafeStr_7110)
         {
            _SafeStr_7110.removeEventListener("PDP_product_data_ready",onProductsReady);
            _SafeStr_7110.dispose();
            _SafeStr_7110 = null;
         }
         super.dispose();
      }
      
      private function initSessionData() : void
      {
         _SafeStr_8449.initIgnoreList();
         send(new _SafeCls_1224());
         send(new _SafeCls_1265());
         getIncomeRewardStatus();
      }
      
      private function initBadgeImageManager() : void
      {
         if(_SafeStr_7058 != null)
         {
            return;
         }
         _SafeStr_7058 = new BadgeImageManager(assets,events,this);
      }
      
      private function initFurnitureData(param1:Boolean = true) : void
      {
         if(_SafeStr_6786)
         {
            _SafeStr_6786.dispose();
            _SafeStr_6786 = null;
         }
         _SafeStr_6786 = new FurnitureDataParser(_floorItems,_wallItems,_SafeStr_7301,_SafeStr_7356,_localization,param1);
         _SafeStr_6786.addEventListener("FDP_furniture_data_ready",onFurnitureReady);
         if(propertyExists("furnidata.load.url"))
         {
            var _loc3_:String = getProperty("furnidata.load.url");
            if(_newFurniDataHash != null)
            {
               var _loc4_:int = int(null.lastIndexOf("/"));
               var _loc2_:String = null.substring(0,0);
               _SafeStr_6786.loadData(null + "/" + _newFurniDataHash);
            }
            else
            {
               _SafeStr_6786.loadData(null);
            }
         }
      }
      
      private function initProductData() : void
      {
         if(_SafeStr_7110)
         {
            _SafeStr_7110.dispose();
            _SafeStr_7110 = null;
         }
         var _loc1_:String = getProperty("productdata.load.url");
         _SafeStr_7110 = new ProductDataParser(_loc1_,_SafeStr_2487);
         _SafeStr_7110.addEventListener("PDP_product_data_ready",onProductsReady);
      }
      
      private function onFurnitureReady(param1:Event = null) : void
      {
         _SafeStr_6786.removeEventListener("FDP_furniture_data_ready",onFurnitureReady);
         if(_SafeStr_7455)
         {
            _SafeStr_7455.dispose();
            _SafeStr_7455 = null;
         }
         _SafeStr_7455 = _SafeStr_6786;
         _SafeStr_6786 = null;
         _SafeStr_9916 = true;
         if(!_SafeStr_8603)
         {
            _SafeStr_8603 = true;
            for each(var _loc2_ in _furniDataListeners)
            {
               _loc2_.furniDataReady();
            }
         }
      }
      
      private function onUserRights(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_192 = _SafeCls_192(param1);
         _SafeStr_3333 = _loc2_.clubLevel != 0 ? 2 : 0;
         _SafeStr_3504 = _loc2_.securityLevel;
         _SafeStr_9140 = Math.max(_SafeStr_9140,_loc2_.securityLevel);
         _isAmbassador = _loc2_.isAmbassador;
      }
      
      private function onNoobnessLevelEvent(param1:_SafeCls_163) : void
      {
         _SafeStr_3041 = param1.noobnessLevel;
         if(_SafeStr_3041 != 0)
         {
            context.configuration.setProperty("new.identity","1");
         }
      }
      
      private function onUserObject(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_723 = param1 as _SafeCls_723;
         var _loc3_:_SafeCls_1548 = _loc2_.getParser();
         _SafeStr_2485 = _loc3_.id;
         _name = _loc3_.name;
         _SafeStr_3516 = _loc3_.respectTotal;
         _SafeStr_3760 = _loc3_.respectLeft;
         _SafeStr_3338 = _loc3_.respectReplenishesLeft;
         _SafeStr_3321 = _loc3_.maxRespectPerDay;
         _SafeStr_3748 = _loc3_.petRespectLeft;
         _SafeStr_2519 = _loc3_.figure;
         _SafeStr_2253 = _loc3_.sex;
         _realName = _loc3_.realName;
         _SafeStr_3810 = _loc3_.nameChangeAllowed;
         _SafeStr_3781 = _loc3_.accountSafetyLocked;
         try
         {
            if(context.displayObjectContainer && propertyExists("environment.id"))
            {
               var _loc4_:String = getProperty("environment.id");
               _loc4_ = _loc4_.replace("pt","br");
               _loc4_ = _loc4_.replace("en","com");
               context.displayObjectContainer.stage.nativeWindow.title = "Habbo " + null.toUpperCase() + " | " + _name;
            }
         }
         catch(e:Error)
         {
         }
      }
      
      private function onUserChange(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_467 = param1 as _SafeCls_467;
         if(_loc2_ == null)
         {
            return;
         }
         if(_loc2_.id == -1)
         {
            _SafeStr_2519 = _loc2_.figure;
            _SafeStr_2253 = _loc2_.sex;
         }
      }
      
      private function onFigureUpdate(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_282 = param1 as _SafeCls_282;
         if(_loc2_ == null)
         {
            return;
         }
         _SafeStr_2519 = _loc2_.figure;
         _SafeStr_2253 = _loc2_.gender;
         HabboWebTools.updateFigure(_SafeStr_2519);
      }
      
      private function onNftChatStyles(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_388 = param1 as _SafeCls_388;
         if(_loc2_ == null)
         {
            return;
         }
         _SafeStr_9323 = _loc2_.getParser().chatStyleIds;
      }
      
      private function onPurchasableChatStyles(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_439 = param1 as _SafeCls_439;
         if(_loc2_ == null)
         {
            return;
         }
         _SafeStr_7495 = _loc2_.getParser().chatStyleIds;
      }
      
      private function onPurchasableChatStyleChanged(param1:IMessageEvent) : void
      {
         var _loc4_:int = 0;
         var _loc2_:_SafeCls_653 = param1 as _SafeCls_653;
         if(_loc2_ == null)
         {
            return;
         }
         if(_SafeStr_7495 == null)
         {
            _SafeStr_7495 = new Vector.<int>();
         }
         var _loc3_:int = _loc2_.getParser().styleId;
         if(_loc2_.getParser().added)
         {
            _SafeStr_7495.push(_loc3_);
         }
         else
         {
            _loc4_ = int(_SafeStr_7495.indexOf(_loc3_));
            if(_loc4_ != -1)
            {
               _SafeStr_7495.removeAt(_loc4_);
            }
         }
         events.dispatchEvent(new SessionDataToWidgetEvent("SDTWE_PURCHASABLE_STYLES_UPDATED"));
      }
      
      private function onUserNameChange(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_299 = param1 as _SafeCls_299;
         if(_loc2_ == null || _loc2_.getParser() == null)
         {
            return;
         }
         var _loc3_:_SafeCls_1583 = _loc2_.getParser();
         if(_loc3_.webId == _SafeStr_2485)
         {
            _name = _loc3_.newName;
            _SafeStr_3810 = false;
            events.dispatchEvent(new UserNameUpdateEvent(_name));
         }
      }
      
      private function onChangeUserNameResult(param1:_SafeCls_471) : void
      {
         var _loc3_:String = null;
         var _loc2_:_SafeCls_1415 = param1.getParser();
         if(_loc2_.resultCode == _SafeCls_471._SafeStr_3827)
         {
            try
            {
               if(context.displayObjectContainer && propertyExists("environment.id"))
               {
                  _loc3_ = getProperty("environment.id");
                  _loc3_ = _loc3_.replace("pt","br");
                  _loc3_ = _loc3_.replace("en","com");
                  context.displayObjectContainer.stage.nativeWindow.title = "Habbo " + _loc3_.toUpperCase() + " | " + _loc2_.name;
               }
            }
            catch(e:Error)
            {
            }
            _SafeStr_3810 = false;
            events.dispatchEvent(new UserNameUpdateEvent(_loc2_.name));
         }
      }
      
      private function onMysteryBoxKeys(param1:_SafeCls_795) : void
      {
         var _loc2_:_SafeCls_1777 = param1.getParser();
         _mysteryBoxColor = _loc2_.boxColor;
         _mysteryKeyColor = _loc2_.keyColor;
         events.dispatchEvent(new MysteryBoxKeysUpdateEvent(_mysteryBoxColor,_mysteryKeyColor));
      }
      
      private function onInClientLink(param1:_SafeCls_1152) : void
      {
         context.createLinkEvent(param1.link);
      }
      
      private function onAccountPreferences(param1:_SafeCls_313) : void
      {
         var _loc2_:_SafeCls_1712 = param1.getParser() as _SafeCls_1712;
         _SafeStr_9101 = _loc2_.roomCameraFollowDisabled;
         _SafeStr_2681 = _loc2_.uiFlags;
         events.dispatchEvent(new SessionDataPreferencesEvent(_SafeStr_2681));
      }
      
      private function onEmailStatus(param1:_SafeCls_714) : void
      {
         var _loc2_:_SafeCls_1356 = param1.getParser() as _SafeCls_1356;
         _SafeStr_9576 = _loc2_.isVerified;
      }
      
      private function onAvailabilityStatus(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1894 = (param1 as _SafeCls_271).getParser();
         if(_loc2_ == null)
         {
            return;
         }
         _systemOpen = _loc2_.isOpen;
         _SafeStr_9999 = _loc2_.onShutDown;
         if(_SafeStr_9916 && !_SafeStr_8603)
         {
            _SafeStr_8603 = true;
            for each(var _loc3_ in _furniDataListeners)
            {
               _loc3_.furniDataReady();
            }
         }
      }
      
      private function onPetRespectFailed(param1:_SafeCls_420) : void
      {
         if(param1 == null)
         {
            return;
         }
         _SafeStr_3748 = _SafeStr_3748 + 1;
      }
      
      private function onAccountSafetyLockStatusChanged(param1:_SafeCls_311) : void
      {
         var _loc2_:_SafeCls_1901 = param1.getParser();
         _SafeStr_3781 = _loc2_.status == 0;
      }
      
      public function get systemOpen() : Boolean
      {
         return _systemOpen;
      }
      
      public function get systemShutDown() : Boolean
      {
         return _SafeStr_9999;
      }
      
      public function hasSecurity(param1:int) : Boolean
      {
         return _SafeStr_3504 >= param1;
      }
      
      public function get topSecurityLevel() : int
      {
         return _SafeStr_9140;
      }
      
      public function get clubLevel() : int
      {
         return _SafeStr_3333;
      }
      
      public function get hasVip() : Boolean
      {
         return HabboClubLevelEnum.HasVip(_SafeStr_3333);
      }
      
      public function get hasClub() : Boolean
      {
         return HabboClubLevelEnum.HasClub(_SafeStr_3333);
      }
      
      public function get isNoob() : Boolean
      {
         return _SafeStr_3041 != 0;
      }
      
      public function get isRealNoob() : Boolean
      {
         return _SafeStr_3041 == 2;
      }
      
      public function get userId() : int
      {
         return _SafeStr_2485;
      }
      
      public function get userName() : String
      {
         return _name;
      }
      
      public function get realName() : String
      {
         return _realName;
      }
      
      public function get figure() : String
      {
         return _SafeStr_2519;
      }
      
      public function get isAnyRoomController() : Boolean
      {
         return _SafeStr_3504 >= 5;
      }
      
      public function get isAmbassador() : Boolean
      {
         return _isAmbassador;
      }
      
      public function get isEmailVerified() : Boolean
      {
         return _SafeStr_9576;
      }
      
      public function setRoomCameraFollowDisabled(param1:Boolean) : void
      {
         _SafeStr_9101 = param1;
      }
      
      public function get isRoomCameraFollowDisabled() : Boolean
      {
         return _SafeStr_9101;
      }
      
      public function setFriendBarState(param1:Boolean) : void
      {
         setUIFlag(1,param1);
      }
      
      public function setRoomToolsState(param1:Boolean) : void
      {
         setUIFlag(2,param1);
      }
      
      public function get uiFlags() : int
      {
         return _SafeStr_2681;
      }
      
      private function setUIFlag(param1:int, param2:Boolean) : void
      {
         if(param2)
         {
            if(_SafeStr_2681 & param1)
            {
               return;
            }
            _SafeStr_2681 |= param1;
         }
         else
         {
            if(!(_SafeStr_2681 & param1))
            {
               return;
            }
            _SafeStr_2681 &= ~param1;
         }
         _communication.connection.send(new _SafeCls_587(_SafeStr_2681));
      }
      
      public function getBadgeImage(param1:String) : BitmapData
      {
         return _SafeStr_7058.getBadgeImage(param1);
      }
      
      public function getBadgeSmallImage(param1:String) : BitmapData
      {
         return _SafeStr_7058.getSmallBadgeImage(param1);
      }
      
      public function getBadgeImageAssetName(param1:String) : String
      {
         return _SafeStr_7058.getBadgeImageAssetName(param1);
      }
      
      public function getBadgeImageSmallAssetName(param1:String) : String
      {
         return _SafeStr_7058.getSmallScaleBadgeAssetName(param1);
      }
      
      public function requestBadgeImage(param1:String) : BitmapData
      {
         return _SafeStr_7058.getBadgeImage(param1,"normal_badge",false);
      }
      
      public function getBadgeImageWithInfo(param1:String) : BadgeInfo
      {
         return _SafeStr_7058.getBadgeImageWithInfo(param1);
      }
      
      private function onAlertClose(param1:_SafeCls_5964, param2:_SafeCls_5966) : void
      {
         param1.dispose();
      }
      
      public function getGroupBadgeId(param1:int) : String
      {
         return _SafeStr_9728.getBadgeId(param1);
      }
      
      public function send(param1:IMessageComposer) : void
      {
         _communication.connection.send(param1);
      }
      
      public function getGroupBadgeImage(param1:String) : BitmapData
      {
         return _SafeStr_7058.getBadgeImage(param1,"group_badge");
      }
      
      public function getGroupBadgeSmallImage(param1:String) : BitmapData
      {
         return _SafeStr_7058.getSmallBadgeImage(param1,"group_badge");
      }
      
      public function getGroupBadgeAssetName(param1:String) : String
      {
         return _SafeStr_7058.getBadgeImageAssetName(param1,"group_badge");
      }
      
      public function getGroupBadgeSmallAssetName(param1:String) : String
      {
         return _SafeStr_7058.getSmallScaleBadgeAssetName(param1,"group_badge");
      }
      
      public function isAccountSafetyLocked() : Boolean
      {
         return _SafeStr_3781;
      }
      
      public function get communication() : _SafeCls_59
      {
         return _communication;
      }
      
      public function isIgnored(param1:int) : Boolean
      {
         return _SafeStr_8449.isIgnored(param1);
      }
      
      public function ignoreUser(param1:int) : void
      {
         _SafeStr_8449.ignoreUser(param1);
      }
      
      public function unignoreUser(param1:int) : void
      {
         _SafeStr_8449.unignoreUser(param1);
      }
      
      public function get respectLeft() : int
      {
         return _SafeStr_3760;
      }
      
      public function get respectReplenishesLeft() : int
      {
         return _SafeStr_3338;
      }
      
      public function get petRespectLeft() : int
      {
         return _SafeStr_3748;
      }
      
      public function giveRespect(param1:int) : void
      {
         if(param1 >= 0 && _SafeStr_3760 > 0)
         {
            send(new _SafeCls_778(param1));
            _SafeStr_3760 -= 1;
         }
      }
      
      public function replenishRespect() : void
      {
         send(new _SafeCls_1270());
         _SafeStr_3338 -= 1;
         _SafeStr_3760 = _SafeStr_3321;
      }
      
      public function giveRespectFailed() : void
      {
         _SafeStr_3760 += 1;
      }
      
      public function getCreditVaultStatus() : void
      {
         send(new _SafeCls_265());
      }
      
      public function getIncomeRewardStatus() : void
      {
         send(new _SafeCls_954());
      }
      
      public function withdrawCreditVault() : void
      {
         send(new _SafeCls_943());
      }
      
      public function claimReward(param1:int) : void
      {
         send(new _SafeCls_1185(param1));
      }
      
      public function givePetRespect(param1:int) : void
      {
         if(param1 >= 0 && _SafeStr_3748 > 0)
         {
            send(new _SafeCls_1045(param1));
            _SafeStr_3748 -= 1;
         }
      }
      
      public function getProductData(param1:String) : _SafeCls_6043
      {
         if(!_SafeStr_8731)
         {
            loadProductData();
         }
         return _SafeStr_2487[param1];
      }
      
      public function getFloorItemData(param1:int) : _SafeCls_5982
      {
         if(_floorItems == null)
         {
            return null;
         }
         return _floorItems.getValue(param1.toString());
      }
      
      public function getFloorItemsDataByCategory(param1:int) : Array
      {
         var _loc2_:Array = [];
         if(_floorItems != null)
         {
            for each(var _loc3_ in _floorItems)
            {
               if(_loc3_.category == param1)
               {
                  _loc2_.push(_loc3_);
               }
            }
         }
         return _loc2_;
      }
      
      public function getWallItemData(param1:int) : _SafeCls_5982
      {
         if(_wallItems == null)
         {
            return null;
         }
         return _wallItems.getValue(param1.toString());
      }
      
      public function getFloorItemDataByName(param1:String, param2:int = 0) : _SafeCls_5982
      {
         var _loc3_:int = 0;
         if(_SafeStr_7301 == null)
         {
            return null;
         }
         var _loc4_:Array = _SafeStr_7301.getValue(param1);
         if(_loc4_ != null && param2 <= _loc4_.length - 1)
         {
            _loc3_ = int(_loc4_[param2]);
            return getFloorItemData(_loc3_);
         }
         return null;
      }
      
      public function getWallItemDataByName(param1:String, param2:int = 0) : _SafeCls_5982
      {
         var _loc3_:int = 0;
         if(_SafeStr_7356 == null)
         {
            return null;
         }
         var _loc4_:Array = _SafeStr_7356.getValue(param1);
         if(_loc4_ != null && param2 <= _loc4_.length - 1)
         {
            _loc3_ = int(_loc4_[param2]);
            return getWallItemData(_loc3_);
         }
         return null;
      }
      
      public function openHabboHomePage(param1:int, param2:String) : void
      {
         var _loc3_:String = null;
         if(propertyExists("link.format.userpage"))
         {
            _loc3_ = getProperty("link.format.userpage");
            _loc3_ = _loc3_.replace("%ID%",String(param1));
            _loc3_ = _loc3_.replace("%username%",param2);
            try
            {
               HabboWebTools.navigateToURL(_loc3_,"habboMain");
            }
            catch(e:Error)
            {
               _SafeCls_48.log("Error occurred!");
            }
         }
      }
      
      public function pickAllFurniture(param1:int) : void
      {
         var session:IRoomSession;
         var roomId:int = param1;
         if(_roomSessionManager == null || _windowManager == null)
         {
            return;
         }
         session = _roomSessionManager.getSession(roomId);
         if(session == null)
         {
            return;
         }
         if(session.isRoomOwner || isAnyRoomController || session.roomControllerLevel >= 1)
         {
            _windowManager.confirm("${generic.alert.title}","${room.confirm.pick_all}",0,function(param1:_SafeCls_6061, param2:_SafeCls_5966):void
            {
               param1.dispose();
               if(param2.type == "WE_OK")
               {
                  sendSpecialCommandMessage(":pickall");
               }
            });
         }
      }
      
      public function resetScores(param1:int) : void
      {
         var session:IRoomSession;
         var roomId:int = param1;
         if(_roomSessionManager == null || _windowManager == null)
         {
            return;
         }
         session = _roomSessionManager.getSession(roomId);
         if(session == null)
         {
            return;
         }
         if(session.isRoomOwner || isAnyRoomController || session.roomControllerLevel >= 1)
         {
            _windowManager.confirm("${generic.alert.title}","${room.confirm.resetscores}",0,function(param1:_SafeCls_6061, param2:_SafeCls_5966):void
            {
               param1.dispose();
               if(param2.type == "WE_OK")
               {
                  sendSpecialCommandMessage(":resetscores");
               }
            });
         }
      }
      
      public function ejectAllFurniture(param1:int, param2:String) : void
      {
         var session:IRoomSession;
         var roomId:int = param1;
         var message:String = param2;
         if(_roomSessionManager == null || _windowManager == null)
         {
            return;
         }
         session = _roomSessionManager.getSession(roomId);
         if(session == null)
         {
            return;
         }
         if(session.isRoomOwner || isAnyRoomController || session.roomControllerLevel >= 1)
         {
            _windowManager.confirm("${generic.alert.title}","${room.confirm.eject_all}",0,function(param1:_SafeCls_6061, param2:_SafeCls_5966):void
            {
               param1.dispose();
               if(param2.type == "WE_OK")
               {
                  sendSpecialCommandMessage(message);
               }
            });
         }
      }
      
      public function ejectPets(param1:int) : void
      {
         if(_roomSessionManager == null || _windowManager == null)
         {
            return;
         }
         var _loc2_:IRoomSession = _roomSessionManager.getSession(param1);
         if(_loc2_ == null)
         {
            return;
         }
         if(_loc2_.isRoomOwner || isAnyRoomController)
         {
            sendSpecialCommandMessage(":ejectpets");
         }
      }
      
      public function pickAllBuilderFurniture(param1:int) : void
      {
         var session:IRoomSession;
         var roomId:int = param1;
         if(_roomSessionManager == null || _windowManager == null)
         {
            return;
         }
         session = _roomSessionManager.getSession(roomId);
         if(session == null)
         {
            return;
         }
         if(session.isRoomOwner || isAnyRoomController || session.roomControllerLevel >= 1)
         {
            _windowManager.confirm("${generic.alert.title}","${room.confirm.pick_all_bc}",0,function(param1:_SafeCls_6061, param2:_SafeCls_5966):void
            {
               param1.dispose();
               if(param2.type == "WE_OK")
               {
                  sendSpecialCommandMessage(":pickallbc");
               }
            });
         }
      }
      
      public function loadProductData(param1:_SafeCls_4306 = null) : Boolean
      {
         if(_SafeStr_8731)
         {
            return true;
         }
         if(param1 && _productDataListeners.indexOf(param1) == -1)
         {
            _productDataListeners.push(param1);
         }
         return false;
      }
      
      public function addProductsReadyEventListener(param1:_SafeCls_4306) : void
      {
         if(_SafeStr_8731)
         {
            param1.productDataReady();
            return;
         }
         if(param1 && _productDataListeners.indexOf(param1) == -1)
         {
            _productDataListeners.push(param1);
         }
      }
      
      private function onProductsReady(param1:Event) : void
      {
         _SafeStr_7110.removeEventListener("PDP_product_data_ready",onProductsReady);
         _SafeStr_8731 = true;
         for each(var _loc2_ in _productDataListeners)
         {
            if(_loc2_ != null && !_loc2_.disposed)
            {
               _loc2_.productDataReady();
            }
         }
         _productDataListeners = [];
      }
      
      private function onRoomReady(param1:IMessageEvent) : void
      {
         var _loc3_:_SafeCls_1097 = param1 as _SafeCls_1097;
         if(_loc3_ == null || _loc3_.getParser() == null || param1.connection == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1479 = _loc3_.getParser();
         HabboWebTools.roomVisited(_loc2_.roomId);
      }
      
      public function sendSpecialCommandMessage(param1:String) : void
      {
         send(new _SafeCls_876(param1));
      }
      
      public function get roomSessionManager() : IRoomSessionManager
      {
         return _roomSessionManager;
      }
      
      public function get windowManager() : _SafeCls_4295
      {
         return _windowManager;
      }
      
      public function get gender() : String
      {
         return _SafeStr_2253;
      }
      
      public function set newFurniDataHash(param1:String) : void
      {
         _newFurniDataHash = param1;
      }
      
      public function refreshFurniData() : void
      {
         _floorItems = new _SafeCls_58();
         _wallItems = new _SafeCls_58();
         _SafeStr_7301 = new _SafeCls_58();
         _SafeStr_7356 = new _SafeCls_58();
         initFurnitureData(false);
      }
      
      public function removeFurniDataListener(param1:_SafeCls_4307) : void
      {
         if(!_furniDataListeners)
         {
            return;
         }
         var _loc2_:int = int(_furniDataListeners.indexOf(param1));
         if(_loc2_ > -1)
         {
            _furniDataListeners.splice(_loc2_,1);
         }
      }
      
      public function getFurniData(param1:_SafeCls_4307) : Vector.<_SafeCls_5982>
      {
         if(_floorItems == null || _floorItems.length == 0)
         {
            if(_furniDataListeners.indexOf(param1) == -1)
            {
               _furniDataListeners.push(param1);
            }
            return null;
         }
         return Vector.<_SafeCls_5982>(_floorItems.getValues().concat(_wallItems.getValues()));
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
            _loc3_ = _windowManager.buildFromXML(XML(_loc2_.content));
         }
         catch(e:Error)
         {
         }
         return _loc3_;
      }
      
      public function get localization() : _SafeCls_52
      {
         return _localization;
      }
      
      public function get nameChangeAllowed() : Boolean
      {
         return _SafeStr_3810;
      }
      
      public function get perksReady() : Boolean
      {
         return _SafeStr_7480 != null && _SafeStr_7480.isReady;
      }
      
      public function isPerkAllowed(param1:String) : Boolean
      {
         return _SafeStr_7480.isPerkAllowed(param1);
      }
      
      public function getPerkErrorMessage(param1:String) : String
      {
         return _SafeStr_7480.getPerkErrorMessage(param1);
      }
      
      public function get currentTalentTrack() : String
      {
         return getBoolean("talent.track.citizenship.enabled") && !isPerkAllowed("CITIZEN") ? "citizenship" : "helper";
      }
      
      public function get mysteryBoxColor() : String
      {
         return _mysteryBoxColor;
      }
      
      public function get mysteryKeyColor() : String
      {
         return _mysteryKeyColor;
      }
      
      public function hasNftChatStyle(param1:int) : Boolean
      {
         return _SafeStr_9323 != null && _SafeStr_9323.indexOf(param1) != -1;
      }
      
      public function hasPurchasableChatStyle(param1:int) : Boolean
      {
         return _SafeStr_7495 != null && _SafeStr_7495.indexOf(param1) != -1;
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
 * @identifier _SafeCls_163 = "_-Qc"
 * @identifier _SafeCls_192 = "_-b16"
 * @identifier _SafeCls_265 = "_-o1d"
 * @identifier _SafeCls_271 = "_-Y1C"
 * @identifier _SafeCls_282 = "_-k14"
 * @identifier _SafeCls_299 = "_-OT"
 * @identifier _SafeCls_311 = "_-F2m"
 * @identifier _SafeCls_313 = "_-T1f"
 * @identifier _SafeCls_388 = "_-en"
 * @identifier _SafeCls_420 = "_-G1"
 * @identifier _SafeCls_439 = "_-tN"
 * @identifier _SafeCls_467 = "_-JI"
 * @identifier _SafeCls_471 = "_-02E"
 * @identifier _SafeCls_587 = "_-Un"
 * @identifier _SafeCls_653 = "_-22I"
 * @identifier _SafeCls_714 = "_-RN"
 * @identifier _SafeCls_723 = "_-51O"
 * @identifier _SafeCls_778 = "_-dK"
 * @identifier _SafeCls_795 = "_-1a"
 * @identifier _SafeCls_876 = "_-V4"
 * @identifier _SafeCls_943 = "_-xC"
 * @identifier _SafeCls_954 = "_-OH"
 * @identifier _SafeCls_1045 = "_-M2L"
 * @identifier _SafeCls_1097 = "_-Y13"
 * @identifier _SafeCls_1152 = "_-w1C"
 * @identifier _SafeCls_1185 = "_-B1V"
 * @identifier _SafeCls_1224 = "_-n1r"
 * @identifier _SafeCls_1265 = "_-zS"
 * @identifier _SafeCls_1270 = "_-z1K"
 * @identifier _SafeCls_1356 = "_-52"
 * @identifier _SafeCls_1415 = "_-p8"
 * @identifier _SafeCls_1479 = "_-U18"
 * @identifier _SafeCls_1548 = "_-K2F"
 * @identifier _SafeCls_1583 = "_-ao"
 * @identifier _SafeCls_1712 = "_-U1d"
 * @identifier _SafeCls_1777 = "_-m1l"
 * @identifier _SafeCls_1894 = "_-F1h"
 * @identifier _SafeCls_1901 = "_-h15"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4306 = "_-yy"
 * @identifier _SafeCls_4307 = "_-21k"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5964 = "_-H1p"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5982 = "_-111"
 * @identifier _SafeCls_6043 = "_-iC"
 * @identifier _SafeCls_6061 = "_-82X"
 * @identifier _SafePkg_162 = "_-529"
 * @identifier _SafePkg_164 = "_-M1b"
 * @identifier _SafePkg_166 = "_-71J"
 * @identifier _SafePkg_172 = "_-l18"
 * @identifier _SafePkg_199 = "_-k1T"
 * @identifier _SafePkg_207 = "_-Gy"
 * @identifier _SafePkg_266 = "_-L2E"
 * @identifier _SafePkg_270 = "_-H24"
 * @identifier _SafePkg_272 = "_-41t"
 * @identifier _SafePkg_283 = "_-E2l"
 * @identifier _SafePkg_314 = "_-21r"
 * @identifier _SafePkg_389 = "_-J3"
 * @identifier _SafePkg_432 = "_-318"
 * @identifier _SafePkg_773 = "_-2i"
 * @identifier _SafePkg_877 = "_-qg"
 * @identifier _SafePkg_928 = "_-pd"
 * @identifier _SafePkg_1357 = "_-HE"
 * @identifier _SafePkg_1364 = "_-K1A"
 * @identifier _SafePkg_1407 = "_-W15"
 * @identifier _SafePkg_1416 = "_-Kn"
 * @identifier _SafePkg_1487 = "_-c1H"
 * @identifier _SafePkg_1567 = "_-Ea"
 * @identifier _SafePkg_1713 = "_-71d"
 * @identifier _SafeStr_2253 = "_-qV"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_2487 = "_-5R"
 * @identifier _SafeStr_2519 = "_-81N"
 * @identifier _SafeStr_2681 = "_-nX"
 * @identifier _SafeStr_3041 = "_-iZ"
 * @identifier _SafeStr_3321 = "_-B2P"
 * @identifier _SafeStr_3333 = "_-l1B"
 * @identifier _SafeStr_3338 = "_-L2J"
 * @identifier _SafeStr_3504 = "_-V1J"
 * @identifier _SafeStr_3516 = "_-A11"
 * @identifier _SafeStr_3748 = "_-JO"
 * @identifier _SafeStr_3760 = "_-pn"
 * @identifier _SafeStr_3781 = "_-P1h"
 * @identifier _SafeStr_3810 = "_-7h"
 * @identifier _SafeStr_3827 = "_-cf"
 * @identifier _SafeStr_6786 = "_-yr"
 * @identifier _SafeStr_7058 = "_-o9"
 * @identifier _SafeStr_7110 = "_-M1a"
 * @identifier _SafeStr_7301 = "_-L2s"
 * @identifier _SafeStr_7356 = "_-RE"
 * @identifier _SafeStr_7455 = "_-C1b"
 * @identifier _SafeStr_7480 = "_-o1T"
 * @identifier _SafeStr_7495 = "_-32R"
 * @identifier _SafeStr_8449 = "_-I16"
 * @identifier _SafeStr_8603 = "_-H2n"
 * @identifier _SafeStr_8731 = "_-r1F"
 * @identifier _SafeStr_9101 = "_-2C"
 * @identifier _SafeStr_9140 = "_-b1q"
 * @identifier _SafeStr_9323 = "_-a13"
 * @identifier _SafeStr_9576 = "_-62T"
 * @identifier _SafeStr_9728 = "_-Iz"
 * @identifier _SafeStr_9784 = "_-u1j"
 * @identifier _SafeStr_9916 = "_-qC"
 * @identifier _SafeStr_9999 = "_-K1p"
 */
