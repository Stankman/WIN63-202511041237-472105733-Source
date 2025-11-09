package com.sulake.habbo.communication.demo
{
   import _SafePkg_164.*;
   import _SafePkg_79.*;
   import com.sulake.core._SafeCls_114;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime.events.ErrorEvent;
   import com.sulake.core.runtime.events.HotelViewEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_5964;
   import com.sulake.habbo.communication._SafeCls_80;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.communication.login.AvatarData;
   import com.sulake.habbo.communication.login.ILoginProvider;
   import com.sulake.habbo.configuration.enum.HabboComponentFlags;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.utils.CommunicationUtils;
   import com.sulake.habbo.utils.HabboWebTools;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.iid.*;
   import flash.display.Stage;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.system.Capabilities;
   import flash.utils.Timer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4706 extends _SafeCls_54
   {
      
      public static const ERROR_TYPE_IO_ERROR:String = "ioError";
      
      public static const ERROR_CODE_MAINTENANCE:String = "maintenance";
      
      private static const AUTO_RECONNECT:Boolean = false;
      
      private var _SafeStr_2135:_SafeCls_6102;
      
      private var _logoutInProgress:Boolean;
      
      private var _SafeStr_3560:String;
      
      private var _SafeStr_7793:_SafeCls_5969;
      
      private var _communication:_SafeCls_59;
      
      private var _localization:_SafeCls_52;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _SafeStr_6968:String;
      
      private var _SafeStr_9075:String;
      
      private var _loginName:String;
      
      private var _SafeStr_3203:String;
      
      private var _SafeStr_2227:ILoginProvider;
      
      private var _SafeStr_3981:Boolean;
      
      private var _autoLogin:Boolean;
      
      private var _SafeStr_3859:Boolean;
      
      private var _SafeStr_8257:ErrorPopupCtrl;
      
      public function _SafeCls_4706(param1:_SafeCls_65, param2:uint = 0, param3:_SafeCls_55 = null)
      {
         super(param1,param2,param3);
         param1.events.addEventListener("unload",unloading);
         _SafeStr_8257 = new ErrorPopupCtrl(param1,0,param3);
      }
      
      public function get communication() : _SafeCls_59
      {
         return _communication;
      }
      
      public function get windowManager() : _SafeCls_4295
      {
         return _windowManager;
      }
      
      public function set ssoTicket(param1:String) : void
      {
         _SafeStr_6968 = param1;
      }
      
      public function set flashClientUrl(param1:String) : void
      {
         _SafeStr_9075 = param1;
      }
      
      public function get localization() : _SafeCls_52
      {
         return _localization;
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_4295):void
         {
            _windowManager = param1;
         },!isRoomViewerMode),new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_59):void
         {
            _communication = param1;
         }),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_52):void
         {
            _localization = param1;
         },true,[{
            "type":"complete",
            "callback":onLocalizationsComplete
         },{
            "type":"LOCALIZATION_EVENT_LOCALIZATION_FAILED",
            "callback":onLocalizationFailed
         }])]);
      }
      
      override protected function initComponent() : void
      {
         _SafeCls_114.instance.events.addEventListener("COMPONENT_EVENT_ERROR",onCoreError);
         var _loc1_:Stage = context.displayObjectContainer.stage;
         if(_loc1_ != null)
         {
            _loc1_.dispatchEvent(new HotelViewEvent("HOTEL_VIEW_READY"));
         }
         _SafeStr_3981 = false;
         if(_SafeStr_7793)
         {
            _SafeStr_7793.dispose();
            if(_communication)
            {
               _communication.renewSocket();
            }
         }
         _SafeStr_7793 = new _SafeCls_5969(this,_communication);
         context.events.addEventListener("HHVE_ERROR",onHotelViewError);
         prepareProperties();
         HabboWebTools.baseUrl = getProperty("url.prefix");
         if(_autoLogin)
         {
            initWithStoredCredentials();
         }
         else if(_SafeStr_6968)
         {
            initWithSSO(_SafeStr_6968);
         }
         else
         {
            initWithLoginView();
         }
      }
      
      override public function dispose() : void
      {
         if(_SafeCls_114.instance.events)
         {
            _SafeCls_114.instance.events.removeEventListener("COMPONENT_EVENT_ERROR",onCoreError);
         }
         if(_SafeStr_2135)
         {
            _SafeStr_2135.dispose();
            _SafeStr_2135 = null;
         }
         if(_SafeStr_7793)
         {
            _SafeStr_7793.dispose();
            _SafeStr_7793 = null;
         }
         _localization = null;
         _communication = null;
         if(_SafeStr_8257)
         {
            _SafeStr_8257.dispose();
            _SafeStr_8257 = null;
         }
      }
      
      public function initGameSocket() : void
      {
         dispatchLoginStepEvent("HABBO_CONNECTION_EVENT_INIT");
         if(_SafeStr_6968 != null)
         {
            _communication.mode = 0;
         }
         else
         {
            _communication.mode = 0;
         }
         _communication.initConnection("habbo");
      }
      
      private function prepareProperties() : void
      {
         _localization.loadDefaultEmbedLocalizations("en");
         _loginName = CommunicationUtils.readSOLString("login");
         _SafeStr_3203 = CommunicationUtils.restorePassword();
         var _loc2_:String = CommunicationUtils.readSOLString("environment");
         var _loc3_:String = CommunicationUtils.readSOLString("loginmethod","habbo");
         var _loc6_:Boolean = CommunicationUtils.readSOLBoolean("autologin");
         var _loc5_:Boolean = CommunicationUtils.forcedAutoLoginEnabled;
         CommunicationUtils.forcedAutoLoginEnabled = false;
         var _loc4_:Array = getProperty("live.environment.list").split("/");
         if(_loc4_.indexOf(_loc2_) == -1)
         {
            _SafeCls_48.log("Missing environment, require hotel selection! " + _loc2_);
            _loc2_ = null;
            CommunicationUtils.writeSOLProperty("environment",null);
         }
         if(_loc2_ != null)
         {
            initEnvironment(_loc2_);
         }
         _SafeStr_6968 = getProperty("sso.token");
         _SafeStr_9075 = getProperty("flash.client.url");
         _SafeStr_3560 = getProperty("external.variables.txt");
         var _loc1_:Boolean = getBoolean("use.sso");
      }
      
      private function initWithStoredCredentials() : void
      {
         _communication.mode = 0;
         _SafeStr_2135.showLoadingScreen();
         var _loc1_:String = CommunicationUtils.readSOLString("environment");
         initEnvironment(_loc1_);
      }
      
      private function initWithSSO(param1:String) : void
      {
         _SafeStr_6968 = param1;
         _communication.mode = 0;
         initGameSocket();
      }
      
      private function initWithLoginView() : void
      {
         var _loc1_:String = CommunicationUtils.readSOLString("environment");
         if(_loc1_ == null || _loc1_ == "")
         {
         }
         if(_windowManager != null && !isRoomViewerMode)
         {
            _SafeCls_114.crash("Login without an SSO ticket is not supported",29);
         }
         if(_loc1_ && _loc1_ == "")
         {
            _SafeStr_2227.init(_communication);
         }
      }
      
      private function onInitLogin(param1:Event) : void
      {
         var _loc2_:_SafeCls_80 = null;
         if(_SafeStr_2135.useWebApi)
         {
            _loc2_ = _communication.getHabboWebApiSession();
            _loc2_.login(_SafeStr_2135.name,_SafeStr_2135.password);
         }
         else
         {
            initGameSocket();
         }
      }
      
      private function onAvatarSelected(param1:Event) : void
      {
         var _loc2_:_SafeCls_80 = null;
         if(_SafeStr_2135.useWebApi)
         {
            _loc2_ = _communication.getHabboWebApiSession();
            _loc2_.selectAvatar(_SafeStr_2135.selectedAccount.uniqueId);
         }
         else
         {
            sendTryLoginDevelopmentOnly(_SafeStr_2135.name,_SafeStr_2135.password,_SafeStr_2135.avatarId);
         }
      }
      
      private function onEnvironmentSelected(param1:Event) : void
      {
         initEnvironment(_SafeStr_2135.selectedEnvironment);
      }
      
      private function initEnvironment(param1:String) : void
      {
         setProperty("environment.id",param1);
         CommunicationUtils.writeSOLProperty("environment",param1);
         updateEnvironmentVariables(param1);
         _communication.updateHostParameters();
         _communication.resetHabboWebApiSession();
         _localization.loadDefaultEmbedLocalizations(param1);
         if(_SafeStr_2135 != null)
         {
            if(_SafeStr_2135.useWebApi)
            {
               _SafeStr_2227.init(_communication);
            }
            else
            {
               _SafeStr_2135.environmentReady();
            }
         }
      }
      
      private function onConfigurationLoaded(param1:Event) : void
      {
         _SafeCls_48.log("[HabboCommunicationDemo] Configuration Loaded!");
      }
      
      private function onConfigurationError(param1:Event) : void
      {
         var _loc2_:DataEvent = param1 as DataEvent;
         _SafeCls_48.log("[HabboCommunicationDemo] Configuration Error!");
         if(_loc2_ && _loc2_.data == "503")
         {
         }
      }
      
      private function onLocalizationsComplete(param1:Event) : void
      {
      }
      
      private function onLocalizationFailed(param1:Event) : void
      {
      }
      
      public function setSSOTicket(param1:String) : void
      {
         if(param1 && !_SafeStr_6968)
         {
            _SafeStr_6968 = param1;
            initGameSocket();
         }
      }
      
      public function sendTryLoginDevelopmentOnly(param1:String, param2:String, param3:int = 0) : void
      {
         var _loc5_:IConnection = _communication.connection;
         if(!_loc5_)
         {
            _communication.initConnection("habbo");
            _loc5_ = _communication.connection;
         }
         var _loc4_:_SafeCls_6000 = new _SafeCls_6000(param1,param2,param3);
         _loc5_.send(_loc4_);
      }
      
      public function sendConnectionParameters(param1:IConnection) : void
      {
         var _loc2_:_SafeCls_1144 = null;
         param1.send(new _SafeCls_651(401,_SafeStr_9075,_SafeStr_3560));
         var _loc3_:String = CommunicationUtils.readSOLString("machineid");
         var _loc4_:String = CommunicationUtils.generateFingerprint();
         var _loc5_:Array = Capabilities.version.split(" ");
         param1.send(new _SafeCls_703(_loc3_,_loc4_,_loc5_.join("/")));
         if(_SafeStr_6968 && _SafeStr_6968.length > 0)
         {
            _loc2_ = new _SafeCls_1144(_SafeStr_6968);
            param1.send(_loc2_);
         }
      }
      
      public function loginOk() : void
      {
         _SafeStr_3981 = false;
         if(_SafeStr_2135 != null)
         {
            _SafeStr_2135.closeLoginWindow();
            _SafeStr_2135.dispose();
            _SafeStr_2135 = null;
         }
         _SafeStr_3859 = false;
      }
      
      public function alert(param1:String, param2:String) : void
      {
         var titleKey:String = param1;
         var messageKey:String = param2;
         _windowManager.alert(titleKey,messageKey,0,function(param1:_SafeCls_5964, param2:_SafeCls_5966):void
         {
            param1.dispose();
         });
      }
      
      public function dispatchLoginStepEvent(param1:String) : void
      {
         if(_SafeCls_54(context) == null || _SafeCls_54(context).events == null)
         {
            return;
         }
         _SafeCls_54(context).events.dispatchEvent(new Event(param1));
      }
      
      private function unloading(param1:Event) : void
      {
         _logoutInProgress = true;
      }
      
      public function onUserList(param1:Vector.<AvatarData>) : void
      {
         var _loc3_:String = null;
         var _loc2_:Timer = null;
         if(_autoLogin)
         {
            _loc3_ = CommunicationUtils.readSOLString("useruniqueid");
            if(userExists(param1,_loc3_))
            {
               _loc2_ = new Timer(500,1);
               _loc2_.addEventListener("timerComplete",onAutoSendLogin);
               _loc2_.start();
            }
            else
            {
               _SafeStr_2135.populateCharacterList(param1);
            }
         }
         else
         {
            _SafeStr_2135.populateCharacterList(param1);
         }
      }
      
      private function onAutoSendLogin(param1:TimerEvent) : void
      {
         var _loc2_:int = CommunicationUtils.readSOLInteger("userid");
         sendTryLoginDevelopmentOnly(_loginName,_SafeStr_3203,_loc2_);
      }
      
      private function userExists(param1:Vector.<AvatarData>, param2:String) : Boolean
      {
         for each(var _loc3_ in param1)
         {
            if(_loc3_.uniqueId == param2)
            {
               return true;
            }
         }
         return false;
      }
      
      public function disconnected(param1:int, param2:String) : void
      {
         _SafeStr_3981 = true;
         if(!_SafeStr_2135)
         {
            if(param2 == null || param2.length < 6)
            {
               param2 = _localization.getLocalization(_SafeCls_397.resolveDisconnectedReasonLocalizationKey(param1));
            }
            var _loc3_:String = "connection.login.logged_out";
            _localization.registerParameter(null,"reason",param1.toString());
            _localization.registerParameter(null,"reasonName",param2);
            alert(_SafeCls_397.resolveDisconnectedReasonLocalizationKey(param1),"${connection.login.logged_out}");
            return;
         }
         onBufferedDisconnected(param1,param2);
      }
      
      private function onBufferedDisconnected(param1:int, param2:String) : void
      {
         var _loc5_:Boolean = false;
         var _loc3_:String = null;
         var _loc4_:* = false;
         if(param1 == 20)
         {
            _SafeStr_2135.showInvalidLoginError(null);
         }
         else
         {
            _loc5_ = _loginName && _loginName.length && _SafeStr_3203 && _SafeStr_3203.length;
            _loc3_ = CommunicationUtils.readSOLString("loginmethod","habbo");
            _loc4_ = _loc3_ == "facebook";
            if(param1 != -3 || !_loc5_ && !_loc4_ || true)
            {
               _SafeStr_2135.showDisconnected(param1,param2);
               if(_communication)
               {
                  _communication.disconnect();
               }
            }
            else
            {
               _SafeStr_3859 = true;
               CommunicationUtils.forcedAutoLoginEnabled = true;
               initComponent();
            }
         }
      }
      
      public function handleErrorMessage(param1:int, param2:int) : void
      {
         switch(param1)
         {
            case 0:
               localization.registerParameter("connection.server.error.desc","errorCode",String(param1));
               alert("${connection.server.error.title}","${connection.server.error.desc}");
               break;
            case 1001:
            case 1002:
            case 1003:
            case 1004:
            case 1005:
            case 1006:
            case 1007:
            case 1008:
            case 1009:
            case 1010:
            case 1011:
            case 1012:
            case 1013:
            case 1014:
            case 1015:
            case 1016:
            case 1017:
            case 1018:
            case 1019:
               _communication.connection.close();
               break;
            case 4013:
               alert("${connection.room.maintenance.title}","${connection.room.maintenance.desc}");
               break;
            default:
               localization.registerParameter("connection.server.error.desc","errorCode",String(param1));
               alert("${connection.server.error.title}","${connection.server.error.desc}");
         }
      }
      
      private function onCoreError(param1:ErrorEvent) : void
      {
         switch(param1.category)
         {
            case 30:
            case 29:
            case 1:
            case 3:
            case 20:
            case 8:
            case 12:
            case 7:
               if(param1.critical && !isExcludeFromCrashing(param1.category))
               {
                  disconnected(-2,_localization.getLocalization("disconnected.reason.maintenance"));
               }
               break;
            default:
               handleNonMaintenanceCoreError(param1);
         }
      }
      
      private function handleNonMaintenanceCoreError(param1:ErrorEvent) : void
      {
         if(param1.error != null && param1.error.errorID != param1.category)
         {
         }
         var _loc2_:Boolean = isExcludeFromWarnings(param1.category) || !param1.critical && !getBoolean("error_handling.show_error.include_non_critical");
         if(!_loc2_ && getBoolean("error_handling.show_error"))
         {
            _SafeStr_8257.onError(param1,getBoolean("error_handling.show_stacktrace"));
         }
         if(param1.critical && !isExcludeFromCrashing(param1.category) && getBoolean("error_handling.crash_on_critical_error"))
         {
            disconnected(-1,_SafeCls_397.resolveDisconnectedReasonLocalizationKey(-1));
         }
      }
      
      private function isExcludeFromWarnings(param1:int) : Boolean
      {
         return isExcludedFromListProperty(param1,"error_handling.exclude_warnings");
      }
      
      private function isExcludeFromCrashing(param1:int) : Boolean
      {
         return isExcludedFromListProperty(param1,"error_handling.exclude_crashing");
      }
      
      private function isExcludedFromListProperty(param1:int, param2:String) : Boolean
      {
         var _loc3_:String = getProperty(param2);
         if(!_loc3_)
         {
            return false;
         }
         var _loc4_:Array = _loc3_.split(",");
         return _loc4_.indexOf(param1.toString()) != -1;
      }
      
      public function handleLoginFailedHotelClosedMessage(param1:int, param2:int) : void
      {
         if(_SafeStr_2135)
         {
            _SafeStr_2135.showDisconnectedWithText(12);
         }
      }
      
      private function updateEnvironmentVariables(param1:String) : void
      {
         var _loc4_:Array = null;
         var _loc2_:String = null;
         var _loc5_:String = null;
         _loc4_ = [];
         _loc4_.push("connection.info.host");
         _loc4_.push("connection.info.port");
         _loc4_.push("url.prefix");
         _loc4_.push("site.url");
         _loc4_.push("flash.dynamic.download.url");
         _loc4_.push("flash.dynamic.download.name.template");
         _loc4_.push("flash.dynamic.avatar.download.configuration");
         _loc4_.push("flash.dynamic.avatar.download.url");
         _loc4_.push("pocket.api");
         _loc4_.push("web.api");
         _loc4_.push("facebook.application.id");
         _loc4_.push("web.terms_of_service.link");
         for each(var _loc3_ in _loc4_)
         {
            _loc2_ = getProperty(_loc3_);
            _loc5_ = _loc3_ + "." + param1;
            if(propertyExists(_loc5_))
            {
               setProperty(_loc3_,getProperty(_loc5_));
            }
            else
            {
               setProperty(_loc3_,_loc2_);
            }
         }
      }
      
      private function onHotelViewError(param1:Event) : void
      {
         disconnected(-2,_localization.getLocalization("disconnected.reason.maintenance"));
      }
      
      public function get isRoomViewerMode() : Boolean
      {
         return HabboComponentFlags.isRoomViewerMode(flags);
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
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_65 = "_-g1t"
 * @identifier _SafeCls_80 = "_-82I"
 * @identifier _SafeCls_114 = "_-527"
 * @identifier _SafeCls_397 = "_-v19"
 * @identifier _SafeCls_651 = "_-g5"
 * @identifier _SafeCls_703 = "_-mH"
 * @identifier _SafeCls_1144 = "_-i12"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4706 = "_-42T"
 * @identifier _SafeCls_5964 = "_-H1p"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5969 = "_-J1P"
 * @identifier _SafeCls_6000 = "_-L1R"
 * @identifier _SafeCls_6102 = "_-N1o"
 * @identifier _SafePkg_79 = "_-a1T"
 * @identifier _SafePkg_164 = "_-M1b"
 * @identifier _SafeStr_2135 = "_-J1h"
 * @identifier _SafeStr_2227 = "_-42C"
 * @identifier _SafeStr_3203 = "_-Z1"
 * @identifier _SafeStr_3560 = "_-92i"
 * @identifier _SafeStr_3859 = "_-dU"
 * @identifier _SafeStr_3981 = "_-CS"
 * @identifier _SafeStr_6968 = "_-ft"
 * @identifier _SafeStr_7793 = "_-N2Q"
 * @identifier _SafeStr_8257 = "_-hF"
 * @identifier _SafeStr_9075 = "_-P0"
 */
