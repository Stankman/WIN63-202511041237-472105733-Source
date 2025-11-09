package com.sulake.habbo.communication.login
{
   import com.sulake.habbo.communication._SafeCls_80;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.communication._SafeCls_67;
   import com.sulake.habbo.utils.CommunicationUtils;
   import flash.events.EventDispatcher;
   import flash.utils.Dictionary;
   
   public class WebApiLoginProvider extends EventDispatcher implements _SafeCls_67, ILoginProvider, _SafeCls_66
   {
      
      public static const ERROR_TYPE_IO_ERROR:String = "ioError";
      
      public static const ERROR_CODE_MAINTENANCE:String = "maintenance";
      
      private static const AUTO_RECONNECT:Boolean = false;
      
      private static const POCKET_MODE_LOGIN_AND_REGISTER:int = 1;
      
      private static const _SafeStr_4240:int = 2;
      
      private var _communication:_SafeCls_59;
      
      private var _SafeStr_2336:String;
      
      private var _SafeStr_2135:ILoginViewer;
      
      private var _pendingLoginError:Object;
      
      private var _autoLogin:Boolean = false;
      
      private var _localizationLoaded:Boolean;
      
      private var _SafeStr_3981:Boolean;
      
      private var _SafeStr_3859:Boolean;
      
      private var _SafeStr_2449:int = 1;
      
      private var _name:String;
      
      private var _SafeStr_3203:String;
      
      private var _SafeStr_3787:int;
      
      private var _SafeStr_3794:String;
      
      private var _ssoToken:String;
      
      private var _SafeStr_2166:_SafeCls_80;
      
      private var _SafeStr_2309:_SafeCls_68;
      
      public function WebApiLoginProvider(param1:ILoginViewer)
      {
         super();
         _SafeStr_2135 = param1;
      }
      
      public function get disposed() : Boolean
      {
         return false;
      }
      
      public function init(param1:_SafeCls_59) : void
      {
         _communication = param1;
         var _loc2_:String = getProperty("web.api");
         _SafeCls_48.log("[WebApiLoginProvider] Init with: " + _loc2_);
         if(_loc2_ != null)
         {
            _communication.createHabboWebApiSession(this,_loc2_);
         }
         _SafeStr_2166 = createHabboWebApiSession();
         initHabboWebApiSession();
      }
      
      public function loginWithCredentials(param1:String, param2:String, param3:int = 0) : void
      {
         _name = param1;
         _SafeStr_3203 = param2;
         _SafeStr_3787 = param3;
         if(_SafeStr_2166)
         {
            _SafeStr_2166.login(param1,param2);
         }
         else
         {
            _SafeCls_48.log("[WebApiLoginProvider] Login not available");
         }
      }
      
      public function loginWithCredentialsWeb(param1:String) : void
      {
         _SafeStr_3794 = param1;
         if(_SafeStr_2166)
         {
            _SafeStr_2166.selectAvatar(param1);
         }
         else
         {
            _SafeCls_48.log("[WebApiLoginProvider] Login not available");
         }
      }
      
      private function createHabboWebApiSession() : _SafeCls_80
      {
         var _loc2_:_SafeCls_80 = _communication.getHabboWebApiSession();
         if(_loc2_ != null)
         {
            _loc2_.dispose();
            _loc2_ = null;
         }
         var _loc1_:String = getProperty("web.api");
         if(_loc1_ == "")
         {
            _loc1_ = getProperty("url.prefix");
            _loc1_ = _loc1_.replace("http:","https:");
         }
         return _communication.createHabboWebApiSession(this,_loc1_);
      }
      
      private function initHabboWebApiSession() : void
      {
         if(_SafeStr_2166)
         {
            _SafeStr_2166.hello();
            return;
         }
         throw new Error("Tried to init null IHabboWebApiSession");
      }
      
      public function habboWebApiError(param1:String, param2:int, param3:String, param4:Object, param5:Boolean = false) : void
      {
         var _loc8_:Boolean = false;
         _SafeCls_48.log("[WebApiLoginProvider] Api Error: id: " + param1 + " type: " + param3 + " captcha: " + param5);
         if((param4 && param4.error ? param4.error : "") == "maintenance")
         {
         }
         var _loc9_:Boolean = false;
         if(param3 == "ioError")
         {
            _loc9_ = true;
         }
         var _loc6_:_SafeCls_80 = _communication.getHabboWebApiSession();
         switch(param1)
         {
            case "/api/ssotoken":
               if(_autoLogin)
               {
                  _loc9_ = true;
                  _loc6_.login(_name,_SafeStr_3203);
               }
            case "/api/public/info/hello":
               _SafeStr_2135.showLoginScreen();
               break;
            case "/api/public/registration/new":
               _SafeStr_2135.showRegistrationError(param4);
               break;
            case "/api/ssotoken":
               _SafeCls_48.log("[WebApiLoginProvider] There was an error getting the SSO-token (is this an employee account?)...");
               _SafeStr_2135.showInvalidLoginError(param4);
               break;
            case "/api/user/avatars":
               _SafeCls_48.log("[WebApiLoginProvider] There was an error getting the Avatars");
               _SafeStr_2135.showInvalidLoginError(param4);
               break;
            case "/api/newuser/name/check":
            case "/api/newuser/name/select":
               _SafeCls_48.log("[WebApiLoginProvider] There was an error checking name");
               _SafeStr_2135.nameCheckResponse(param4,param1 == "/api/newuser/name/check");
               break;
            case "/api/public/authentication/login":
            case "/api/public/authentication/facebook":
            case "/api/force/tos-accept":
               _SafeCls_48.log("[WebApiLoginProvider] There was an error authorizing connection...");
               if(param4 != null && (param4.message != null || param4.error != null || param4.errors != null))
               {
                  if(param5)
                  {
                     _loc8_ = param4.captcha == true && param4.message == "invalid-captcha";
                     if(!_loc8_)
                     {
                        _pendingLoginError = param4;
                     }
                     showCaptchaView();
                     break;
                  }
                  _SafeStr_2135.showInvalidLoginError(param4);
                  break;
               }
               if(param5)
               {
                  showCaptchaView();
                  break;
               }
               _SafeStr_2135.showInvalidLoginError(null);
               break;
            case "/api/user/avatars/select":
               _SafeCls_48.log("[WebApiLoginProvider] There was an error selecting avatar");
               if(_loc6_)
               {
                  _SafeStr_2135.showAccountError(param4);
                  _SafeStr_2135.showLoadingScreen();
                  _loc6_.avatars();
                  break;
               }
               _SafeStr_2135.showInvalidLoginError(param4);
               break;
            case "/api/newuser/room/select":
               _SafeCls_48.log("[WebApiLoginProvider] There was an error selecting home room.");
               break;
            case "/api/user/look/save":
               _SafeStr_2135.saveLooksError(param4);
               break;
            default:
               _SafeCls_48.log("[WebApiLoginProvider] Did not process Habbo API message: " + param1);
         }
         if(!_loc9_)
         {
            _autoLogin = false;
         }
      }
      
      public function onUserList(param1:Vector.<AvatarData>) : void
      {
         var _loc2_:String = null;
         if(_autoLogin)
         {
            _loc2_ = CommunicationUtils.readSOLString("useruniqueid");
            if(!userExists(param1,_loc2_))
            {
               _SafeStr_2135.populateCharacterList(param1);
            }
         }
         else
         {
            _SafeStr_2135.populateCharacterList(param1);
         }
      }
      
      public function habboWebApiResponse(param1:String, param2:Object) : void
      {
         var _loc8_:Array = null;
         _SafeCls_48.log("[WebApiLoginProvider] Got Habbo Web Api Response: " + param1,param2);
         var _loc6_:_SafeCls_80 = _communication.getHabboWebApiSession();
         if(_loc6_ == null)
         {
            return;
         }
         if(param2 != null && param2.force != null && param2.force is Array)
         {
            _loc8_ = param2.force as Array;
            if(_loc8_.indexOf("TOS") > -1)
            {
               _SafeStr_2135.showTOS();
               return;
            }
            if(_loc8_.indexOf("EMAIL") > -1 || _loc8_.indexOf("PASSWORD") > -1)
            {
               _SafeStr_2135.showInvalidLoginError({"errors":["account_issue"]});
               return;
            }
         }
         switch(param1)
         {
            case "/api/public/info/hello":
               if(_SafeStr_2449 == 1)
               {
               }
               if(_autoLogin)
               {
                  _loc6_.ssoToken();
                  break;
               }
               _SafeStr_2135.environmentReady();
               break;
            case "/api/user/avatars/select":
               if(_SafeStr_2449 != 2)
               {
                  _loc6_.ssoToken();
               }
               break;
            case "/api/public/authentication/login":
            case "/api/public/authentication/facebook":
            case "/api/force/tos-accept":
               var _loc5_:String = param1 == "/api/public/authentication/login" ? "habbo" : "facebook";
               CommunicationUtils.writeSOLProperty("loginmethod",null);
               fetchAvatars();
               break;
            case "/api/user/avatars":
               if(_SafeStr_2449 != 2)
               {
                  var _loc7_:Vector.<AvatarData> = new Vector.<AvatarData>(0);
                  for each(var _loc3_ in param2)
                  {
                     undefined.push(new AvatarData(_loc3_));
                  }
                  if(undefined.length == 1)
                  {
                     CommunicationUtils.writeSOLProperty("useruniqueid",undefined[0].uniqueId);
                     _loc6_.selectAvatar(undefined[0].uniqueId);
                     break;
                  }
                  if(!_autoLogin)
                  {
                     _SafeStr_2135.populateCharacterList(undefined);
                  }
               }
               break;
            case "/api/ssotoken":
               _ssoToken = param2["ssoToken"];
               _SafeStr_2449 = 2;
               dispatchEvent(new SsoTokenAvailableEvent("SSO_TOKEN_AVAILABLE",_ssoToken));
               break;
            case "/api/public/registration/new":
               if(param2 != null)
               {
                  var _loc4_:int = parseInt(param2.id);
                  CommunicationUtils.writeSOLProperty("userid",(0).toString());
               }
               _SafeStr_2135.showSelectAvatar(param2);
               break;
            case "/api/public/lists/hotlooks":
               _SafeStr_2135.showPromoHabbos(param2 as XML);
               break;
            case "/api/newuser/name/select":
            case "/api/newuser/name/check":
               _SafeStr_2135.nameCheckResponse(param2,param1 == "/api/newuser/name/check");
               break;
            case "/api/user/look/save":
               _SafeStr_2135.showSelectRoom();
               break;
            case "/api/newuser/room/select":
               CommunicationUtils.writeSOLProperty("loginmethod","habbo");
               fetchAvatars();
         }
      }
      
      public function habboWebApiRawResponse(param1:String, param2:Object) : void
      {
      }
      
      public function closeCaptcha() : void
      {
         removeCaptchaView();
      }
      
      private function showCaptchaView() : void
      {
         _SafeStr_2309 = _SafeStr_2135.createCaptchaView();
         if(_SafeStr_2309 == null)
         {
            _SafeStr_2135.showCaptchaError();
         }
      }
      
      public function handleCaptchaError() : void
      {
         removeCaptchaView();
         _SafeStr_2135.showCaptchaError();
      }
      
      public function handleCaptchaResult(param1:String) : void
      {
         removeCaptchaView();
         _SafeStr_2135.captchaReady();
         if(_pendingLoginError)
         {
            _SafeStr_2135.showInvalidLoginError(_pendingLoginError);
            _pendingLoginError = null;
         }
         if(param1 == null || _SafeStr_2166 == null)
         {
            _SafeStr_2135.showCaptchaError();
            return;
         }
         var _loc2_:Boolean = _SafeStr_2166.setCaptchaToken(param1);
      }
      
      private function removeCaptchaView() : void
      {
         if(_SafeStr_2309 != null)
         {
            _SafeStr_2309.dispose();
            _SafeStr_2309 = null;
         }
      }
      
      public function getProperty(param1:String, param2:Dictionary = null) : String
      {
         return _SafeStr_2135.getProperty(param1,param2);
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
      
      private function fetchAvatars() : void
      {
         var _loc1_:String = null;
         if(_SafeStr_2166 == null)
         {
            return;
         }
         if(_autoLogin)
         {
            _loc1_ = CommunicationUtils.readSOLString("useruniqueid");
            if(_loc1_)
            {
               _SafeStr_2166.selectAvatar(_loc1_);
            }
            else
            {
               _SafeStr_2166.avatars();
            }
         }
         else if(_SafeStr_2449 == 1)
         {
            _SafeStr_2166.avatars();
         }
      }
      
      public function selectAvatar(param1:int) : void
      {
      }
      
      public function selectAvatarUniqueid(param1:String) : void
      {
         if(_SafeStr_2166 == null)
         {
            return;
         }
         _SafeStr_2166.selectAvatar(param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_66 = "_-qc"
 * @identifier _SafeCls_67 = "_-m6"
 * @identifier _SafeCls_68 = "_-f12"
 * @identifier _SafeCls_80 = "_-82I"
 * @identifier _SafeStr_2135 = "_-J1h"
 * @identifier _SafeStr_2166 = "_-Sd"
 * @identifier _SafeStr_2309 = "_-B1N"
 * @identifier _SafeStr_2336 = "_-k1N"
 * @identifier _SafeStr_2449 = "_-q0"
 * @identifier _SafeStr_3203 = "_-Z1"
 * @identifier _SafeStr_3787 = "_-N2j"
 * @identifier _SafeStr_3794 = "_-H1L"
 * @identifier _SafeStr_3859 = "_-dU"
 * @identifier _SafeStr_3981 = "_-CS"
 * @identifier _SafeStr_4240 = "_-U1R"
 */
