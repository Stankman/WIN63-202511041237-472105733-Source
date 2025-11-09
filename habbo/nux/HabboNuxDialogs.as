package com.sulake.habbo.nux
{
   import _SafePkg_1492._SafeCls_1491;
   import _SafePkg_285._SafeCls_613;
   import _SafePkg_416._SafeCls_2038;
   import _SafePkg_416._SafeCls_872;
   import _SafePkg_416._SafeCls_415;
   import _SafePkg_296._SafeCls_1158;
   import _SafePkg_275._SafeCls_1513;
   import _SafePkg_275._SafeCls_274;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_53;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_6061;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.navigator._SafeCls_4296;
   import com.sulake.habbo.session.IRoomSessionManager;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.session.events.RoomSessionEvent;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.iid.IIDHabboCatalog;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboNavigator;
   import com.sulake.iid.IIDHabboRoomSessionManager;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDSessionDataManager;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class HabboNuxDialogs extends _SafeCls_54 implements ILinkEventTracker
   {
      
      protected var _communicationManager:_SafeCls_59;
      
      protected var _navigator:_SafeCls_4296;
      
      protected var _windowManager:_SafeCls_4295;
      
      protected var _localizationManager:_SafeCls_52;
      
      protected var _catalog:IHabboCatalog;
      
      protected var _sessionDataManager:ISessionDataManager;
      
      protected var _roomSessionManager:IRoomSessionManager;
      
      private var _SafeStr_2139:IConnection;
      
      private var _SafeStr_8354:NuxOfferOldUserView;
      
      private var _SafeStr_8432:NuxGiftSelectionView;
      
      private var _SafeStr_8559:NuxNoobRoomOfferView;
      
      private var _SafeStr_7851:Timer;
      
      public function HabboNuxDialogs(param1:_SafeCls_65, param2:uint, param3:_SafeCls_55)
      {
         super(param1,param2,param3);
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_59):void
         {
            _communicationManager = param1;
         },true),new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_4295):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDHabboNavigator(),function(param1:_SafeCls_4296):void
         {
            _navigator = param1;
         }),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_52):void
         {
            _localizationManager = param1;
         }),new ComponentDependency(new IIDHabboCatalog(),function(param1:IHabboCatalog):void
         {
            _catalog = param1;
         }),new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionDataManager = param1;
         }),new ComponentDependency(new IIDHabboRoomSessionManager(),function(param1:IRoomSessionManager):void
         {
            _roomSessionManager = param1;
         },false,[{
            "type":"RSE_STARTED",
            "callback":onRoomSessionEvent
         },{
            "type":"RSE_ENDED",
            "callback":onRoomSessionEvent
         }])]);
      }
      
      override public function dispose() : void
      {
         context.removeLinkEventTracker(this);
         if(_windowManager)
         {
            _windowManager = null;
         }
         destroyGiftSelectionView();
         destroyNoobRoomOfferView();
         destroyNuxOfferView();
         super.dispose();
      }
      
      override protected function initComponent() : void
      {
         _SafeStr_2139 = _communicationManager.connection;
         if(_SafeStr_2139)
         {
            _SafeStr_2139.addMessageEvent(new _SafeCls_415(onNewUserExperienceNotCompleteMessage));
            _SafeStr_2139.addMessageEvent(new _SafeCls_872(onNewUserExperienceGiftOfferMessage));
         }
         context.addLinkEventTracker(this);
      }
      
      public function get linkPattern() : String
      {
         return "nux/";
      }
      
      public function linkReceived(param1:String) : void
      {
         var _loc2_:Array = param1.split("/");
         if(_loc2_.length < 2)
         {
            return;
         }
         var _loc3_:* = _loc2_[1];
         if("lobbyoffer" !== _loc3_)
         {
            _SafeCls_48.log("HabboNuxDialogs unknown link-type received: " + _loc2_[1]);
         }
         else if(_loc2_.length > 2 && _loc2_[2] == "show")
         {
            createNoobRoomOfferView();
         }
         else
         {
            destroyNoobRoomOfferView();
         }
      }
      
      public function onVerify() : void
      {
         _SafeStr_2139.send(new _SafeCls_613(0));
      }
      
      public function onReject() : void
      {
         _windowManager.confirm("${phone.number.never.again.confirm.title}","${phone.number.never.again.confirm.text}",0,onNeverAgainConfirmClose);
      }
      
      private function onNeverAgainConfirmClose(param1:_SafeCls_6061, param2:_SafeCls_5966) : void
      {
         param1.dispose();
         if(param2.type == "WE_OK" && _SafeStr_2139)
         {
            destroyNuxOfferView();
            _SafeStr_2139.send(new _SafeCls_613(2));
         }
      }
      
      public function onSendGetGifts(param1:Vector.<_SafeCls_1513>) : void
      {
         destroyGiftSelectionView();
         _SafeStr_2139.send(new _SafeCls_274(param1));
      }
      
      private function onNewUserExperienceNotCompleteMessage(param1:_SafeCls_415) : void
      {
         createNuxOfferView();
      }
      
      private function onNewUserExperienceGiftOfferMessage(param1:_SafeCls_872) : void
      {
         var _loc2_:_SafeCls_1491 = param1.getParser();
         createGiftSelectionView(_loc2_.giftOptions);
      }
      
      private function onRoomSessionEvent(param1:RoomSessionEvent) : void
      {
         var _loc2_:* = 0;
         if(!getBoolean("nux.lobbies.enabled") || !_sessionDataManager.isRealNoob)
         {
            return;
         }
         if(param1.type == "RSE_STARTED" && param1.session && param1.session.roomId == _navigator.homeRoomId)
         {
            _loc2_ = uint(getInteger("nux.noob.lobby.popup.delay",70) * 1000);
            _SafeStr_7851 = new Timer(_loc2_,1);
            _SafeStr_7851.addEventListener("timer",createNoobRoomOfferView);
            _SafeStr_7851.start();
         }
         else
         {
            destroyNoobRoomOfferView();
         }
      }
      
      public function get windowManager() : _SafeCls_4295
      {
         return _windowManager;
      }
      
      public function get localizationManager() : _SafeCls_52
      {
         return _localizationManager;
      }
      
      public function get sessionDataManager() : ISessionDataManager
      {
         return _sessionDataManager;
      }
      
      public function get configuration() : _SafeCls_53
      {
         return this;
      }
      
      public function get catalog() : IHabboCatalog
      {
         return _catalog;
      }
      
      private function createNuxOfferView() : void
      {
         destroyNuxOfferView();
         _SafeStr_8354 = new NuxOfferOldUserView(this);
      }
      
      public function destroyNuxOfferView() : void
      {
         if(_SafeStr_8354)
         {
            _SafeStr_8354.dispose();
            _SafeStr_8354 = null;
         }
      }
      
      private function createGiftSelectionView(param1:Vector.<_SafeCls_2038>) : void
      {
         destroyGiftSelectionView();
         _SafeStr_8432 = new NuxGiftSelectionView(this,param1);
      }
      
      private function destroyGiftSelectionView() : void
      {
         if(_SafeStr_8432)
         {
            _SafeStr_8432.dispose();
            _SafeStr_8432 = null;
         }
      }
      
      private function startNoobRoomOfferTimer() : void
      {
      }
      
      private function createNoobRoomOfferView(param1:TimerEvent = null) : void
      {
         if(!getBoolean("nux.lobbies.enabled") || !_sessionDataManager.isRealNoob)
         {
            return;
         }
         destroyNoobRoomOfferView();
         _SafeStr_8559 = new NuxNoobRoomOfferView(this);
         _SafeStr_2139.send(new _SafeCls_1158("NewNavigator","nux.offer.lobby","nux.offer.lobby"));
      }
      
      public function destroyNoobRoomOfferView() : void
      {
         if(_SafeStr_7851)
         {
            _SafeStr_7851.reset();
            _SafeStr_7851 = null;
         }
         if(_SafeStr_8559)
         {
            _SafeStr_8559.dispose();
            _SafeStr_8559 = null;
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
 * @identifier _SafeCls_274 = "_-D1v"
 * @identifier _SafeCls_415 = "_-al"
 * @identifier _SafeCls_613 = "_-s1z"
 * @identifier _SafeCls_872 = "_-a1P"
 * @identifier _SafeCls_1158 = "_-q1Q"
 * @identifier _SafeCls_1491 = "_-F15"
 * @identifier _SafeCls_1513 = "_-C1D"
 * @identifier _SafeCls_2038 = "_-P1G"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4296 = "_-I2g"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_6061 = "_-82X"
 * @identifier _SafePkg_275 = "_-yx"
 * @identifier _SafePkg_285 = "_-VQ"
 * @identifier _SafePkg_296 = "_-x1E"
 * @identifier _SafePkg_416 = "_-j1n"
 * @identifier _SafePkg_1492 = "_-820"
 * @identifier _SafeStr_2139 = "_-2R"
 * @identifier _SafeStr_7851 = "_-PE"
 * @identifier _SafeStr_8354 = "_-e1o"
 * @identifier _SafeStr_8432 = "_-Z1d"
 * @identifier _SafeStr_8559 = "_-pj"
 */
