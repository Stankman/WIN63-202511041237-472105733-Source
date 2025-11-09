package com.sulake.habbo.communication.demo
{
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime._SafeCls_53;
   import com.sulake.core.runtime.events.EventDispatcherWrapper;
   import com.sulake.core.utils.ErrorReportStorage;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.*;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.communication.login.AvatarData;
   import com.sulake.habbo.communication.login.ILoginViewer;
   import com.sulake.habbo.communication.login._SafeCls_68;
   import com.sulake.habbo.utils.CommunicationUtils;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.habbo.window.utils.IModalDialog;
   import flash.events.Event;
   import flash.utils.Dictionary;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_6102 extends EventDispatcherWrapper implements ILoginViewer
   {
      
      public static const INIT_LOGIN:String = "INIT_LOGIN";
      
      public static const AVATAR_SELECTED:String = "AVATAR_SELECTED";
      
      public static const ENVIRONMENT_SELECTED:String = "ENVIRONMENT_SELECTED";
      
      private var _SafeStr_7947:_SafeCls_53;
      
      private var _SafeStr_9290:_SafeCls_4295;
      
      private var _SafeStr_9200:_SafeCls_55;
      
      private var _SafeStr_6834:IModalDialog;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_10003:Boolean = false;
      
      public var name:String = "";
      
      public var password:String = "";
      
      private var _SafeStr_9418:Dictionary;
      
      private var _SafeStr_10080:_SafeCls_5959;
      
      private var _SafeStr_2331:_SafeCls_5973;
      
      private var _SafeStr_7115:ITextFieldWindow;
      
      private var _SafeStr_7680:ITextFieldWindow;
      
      private var _SafeStr_6944:_SafeCls_6229;
      
      private var _SafeStr_3263:int;
      
      private var _SafeStr_2335:Vector.<AvatarData>;
      
      private var _SafeStr_9938:AvatarData;
      
      public function _SafeCls_6102(param1:_SafeCls_53, param2:_SafeCls_55, param3:_SafeCls_4295)
      {
         super();
         _SafeStr_7947 = param1;
         _SafeStr_9200 = param2;
         _SafeStr_9290 = param3;
         _SafeStr_9418 = new Dictionary();
         _SafeStr_6834 = getModalXmlWindow("login_window",_SafeStr_9200,_SafeStr_9290,"");
         _window = _SafeStr_6834.rootWindow as _SafeCls_5986;
         createWindow();
      }
      
      public static function getModalXmlWindow(param1:String, param2:_SafeCls_55, param3:_SafeCls_4295, param4:String = "_xml") : IModalDialog
      {
         var _loc7_:IAsset = null;
         var _loc5_:XmlAsset = null;
         var _loc6_:IModalDialog = null;
         try
         {
            _loc7_ = param2.getAssetByName(param1 + param4);
            _loc5_ = XmlAsset(_loc7_);
            _loc6_ = param3.buildModalDialogFromXML(XML(_loc5_.content));
         }
         catch(e:Error)
         {
            ErrorReportStorage.addDebugData("Communication","Failed to build modal window " + param1 + "_xml, " + _loc7_ + "!");
            throw e;
         }
         return _loc6_;
      }
      
      public function get avatarId() : int
      {
         return _SafeStr_3263;
      }
      
      public function get selectedAccount() : AvatarData
      {
         return _SafeStr_9938;
      }
      
      public function get selectedEnvironment() : String
      {
         return _SafeStr_6944.selectedEnvironment;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         if(_SafeStr_6834)
         {
            _SafeStr_6834.dispose();
            _SafeStr_6834 = null;
         }
         if(_SafeStr_6944)
         {
            _SafeStr_6944.removeEventListener("ENVIRONMENT_SELECTED_EVENT",onEnvironmentSelected);
            _SafeStr_6944.dispose();
            _SafeStr_6944 = null;
         }
         _SafeStr_9418 = null;
      }
      
      public function closeLoginWindow() : void
      {
         if(_SafeStr_6834)
         {
            _SafeStr_6834.dispose();
            _SafeStr_6834 = null;
         }
      }
      
      public function get useWebApi() : Boolean
      {
         var _loc1_:ISelectableWindow = _window.findChildByName("useTicket") as ISelectableWindow;
         if(_loc1_ != null)
         {
            return _loc1_.isSelected;
         }
         return false;
      }
      
      public function get useExistingSession() : Boolean
      {
         return false;
      }
      
      private function createWindow() : void
      {
         _window.center();
         _window.caption += " (air)";
         _window.findChildByName("useExistingSession").disable();
         _window.findChildByName("useExistingSession").blend = 0.5;
         _SafeStr_2331 = _window.findChildByName("login_btn") as _SafeCls_5973;
         _SafeStr_7115 = _window.findChildByName("name_field") as ITextFieldWindow;
         _SafeStr_7680 = _window.findChildByName("pwd_field") as ITextFieldWindow;
         var _loc3_:String = CommunicationUtils.readSOLString("environment");
         _SafeStr_2331.addEventListener("WME_CLICK",windowEventProcessor);
         _SafeStr_2331.caption = _loc3_ == null ? "Select environment above" : "Initializing (" + _loc3_ + ")";
         _SafeStr_2331.disable();
         if(_SafeStr_7115 != null)
         {
            _SafeStr_7115.textBackground = true;
            _SafeStr_7115.textBackgroundColor = 16777215;
            _SafeStr_7115.text = CommunicationUtils.readSOLString("login");
            _SafeStr_7115.focus();
            _SafeStr_7115.setSelection(_SafeStr_7115.text.length,_SafeStr_7115.text.length);
            _SafeStr_7115.addEventListener("WKE_KEY_UP",windowEventProcessor);
         }
         if(_SafeStr_7680 != null)
         {
            _SafeStr_7680.textBackground = true;
            _SafeStr_7680.textBackgroundColor = 16777215;
            _SafeStr_7680.text = CommunicationUtils.restorePassword();
            _SafeStr_7680.addEventListener("WKE_KEY_UP",windowEventProcessor);
         }
         var _loc2_:ISelectableWindow = _window.findChildByName("useTicket") as ISelectableWindow;
         _loc2_.addEventListener("WME_CLICK",windowEventProcessorCheckbox);
         if(_loc2_)
         {
            _loc2_.select();
         }
         var _loc1_:ISelectableWindow = _window.findChildByName("useExistingSession") as ISelectableWindow;
         if(_loc1_)
         {
            _loc1_.unselect();
         }
         if(_SafeStr_7947.getBoolean("try.existing.session"))
         {
            _SafeStr_10003 = true;
            _window.visible = false;
            windowEventProcessor(_SafeCls_5966.allocate("WE_OK",_window,null,false));
         }
         var _loc4_:IItemListWindow = _window.findChildByName("list") as IItemListWindow;
         _SafeStr_10080 = _loc4_.removeListItemAt(0);
         _SafeStr_6944 = new _SafeCls_6229(_window.findChildByName("environment_list") as _SafeCls_6165,_SafeStr_7947,_SafeStr_9290,_SafeStr_9200);
         _SafeStr_6944.addEventListener("ENVIRONMENT_SELECTED_EVENT",onEnvironmentSelected);
      }
      
      private function onEnvironmentSelected(param1:Event = null) : void
      {
         dispatchEvent(new Event("ENVIRONMENT_SELECTED"));
         _SafeStr_2331.disable();
         _SafeStr_2331.caption = "Initializing (" + _SafeStr_6944.selectedEnvironment + ")";
         showInfoMessage("Initializing Web Api connection to (" + _SafeStr_6944.getEnvironmentName(_SafeStr_6944.selectedEnvironment) + ")");
      }
      
      public function populateUserList(param1:_SafeCls_58) : void
      {
         var _loc3_:_SafeCls_5959 = null;
         var _loc4_:int = 0;
         var _loc5_:IItemListWindow = _window.findChildByName("list") as IItemListWindow;
         if(!_loc5_)
         {
            return;
         }
         _window.findChildByName("users_info").visible = false;
         var _loc2_:_SafeCls_5959 = _SafeStr_10080.clone();
         _loc2_.procedure = listEventHandler;
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc3_ = _loc2_.clone();
            _loc3_.id = param1.getKey(_loc4_);
            _loc3_.caption = param1.getWithIndex(_loc4_);
            _loc5_.addListItem(_loc3_);
            _loc4_++;
         }
         _loc2_.dispose();
      }
      
      public function displayResults(param1:String) : void
      {
         var _loc2_:ITextWindow = _window.findChildByName("text002") as ITextWindow;
         if(_loc2_ != null)
         {
            _loc2_.text = param1;
         }
      }
      
      private function handleKeyUp(param1:WindowKeyboardEvent) : void
      {
         var _loc3_:int = 0;
         var _loc6_:String = null;
         var _loc4_:String = null;
         var _loc5_:ITextFieldWindow = null;
         var _loc2_:ITextFieldWindow = null;
         var _loc7_:WindowKeyboardEvent = param1 as WindowKeyboardEvent;
         if(_loc7_.ctrlKey)
         {
            _loc3_ = _loc7_.keyCode - 49;
            if(_loc3_ >= 0 && _loc3_ < 10)
            {
               _loc6_ = _SafeStr_7947.getProperty("login.user." + _loc3_ + ".name");
               _loc4_ = _SafeStr_7947.getProperty("login.user." + _loc3_ + ".pass");
               _loc5_ = _window.findChildByName("name_field") as ITextFieldWindow;
               _loc2_ = _window.findChildByName("pwd_field") as ITextFieldWindow;
               if(_loc6_ != "")
               {
                  _loc5_.caption = _loc6_;
               }
               if(_loc4_ != "")
               {
                  _loc2_.caption = _loc4_;
               }
               _loc5_.setSelection(_loc5_.text.length,_loc5_.text.length);
               if(_loc7_.cancelable)
               {
                  _loc7_.preventDefault();
                  _loc7_.preventWindowOperation();
               }
               param1.stopImmediatePropagation();
               param1.stopPropagation();
            }
         }
      }
      
      private function windowEventProcessor(param1:_SafeCls_5966 = null, param2:_SafeCls_5959 = null) : void
      {
         if(param1.type == "WKE_KEY_UP")
         {
            handleKeyUp(param1 as WindowKeyboardEvent);
            if((param1 as WindowKeyboardEvent).keyCode != 13)
            {
               return;
            }
         }
         if(_SafeStr_7115 != null)
         {
            name = _SafeStr_7115.text;
         }
         if(_SafeStr_7680 != null)
         {
            password = _SafeStr_7680.text;
         }
         CommunicationUtils.writeSOLProperty("login",name);
         CommunicationUtils.storePassword(password);
         dispatchEvent(new Event("INIT_LOGIN"));
         _SafeStr_2331.disable();
      }
      
      private function windowEventProcessorCheckbox(param1:_SafeCls_5966 = null, param2:_SafeCls_5959 = null) : void
      {
         _SafeStr_2331.enable();
      }
      
      private function listEventHandler(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         if(useWebApi)
         {
            _SafeStr_9938 = _SafeStr_2335[param2.id];
         }
         else
         {
            _SafeStr_3263 = _SafeStr_2335[param2.id].id;
         }
         dispatchEvent(new Event("AVATAR_SELECTED"));
      }
      
      public function showError(param1:int, param2:int, param3:String) : void
      {
         _window.findChildByName("users_info").caption = "Received error: " + param1 + " regarding message: " + param2;
      }
      
      private function showErrorMessage(param1:String) : void
      {
         _window.findChildByName("users_info").caption = "Error:\n\n" + param1;
      }
      
      private function showInfoMessage(param1:String) : void
      {
         _window.findChildByName("users_info").caption = param1;
      }
      
      public function showLoginScreen() : void
      {
      }
      
      public function showRegistrationError(param1:Object) : void
      {
         showErrorMessage("Registration error");
      }
      
      public function showInvalidLoginError(param1:Object) : void
      {
         showErrorMessage("Invalid login");
      }
      
      public function nameCheckResponse(param1:Object, param2:Boolean) : void
      {
      }
      
      public function showCaptchaError() : void
      {
         showErrorMessage("Captcha required, please add your IP to Housekeeping property to avoid this.");
      }
      
      public function showAccountError(param1:Object) : void
      {
         showErrorMessage("Error with account during login");
      }
      
      public function showLoadingScreen() : void
      {
         dispose();
      }
      
      public function saveLooksError(param1:Object) : void
      {
         showErrorMessage("Save looks error ");
      }
      
      public function showTOS() : void
      {
         showErrorMessage("Web-api wants to show Terms of Service");
      }
      
      public function environmentReady() : void
      {
         _SafeStr_2331.enable();
         _SafeStr_2331.caption = "Login (" + _SafeStr_6944.selectedEnvironment + ")";
         showInfoMessage("Web Api connection is established for (" + _SafeStr_6944.getEnvironmentName(_SafeStr_6944.selectedEnvironment) + "). Ready to connect.");
      }
      
      public function populateCharacterList(param1:Vector.<AvatarData>) : void
      {
         _SafeStr_2335 = param1;
         var _loc6_:String = CommunicationUtils.readSOLString("useruniqueid");
         var _loc2_:_SafeCls_58 = new _SafeCls_58();
         var _loc4_:int = 0;
         for each(var _loc5_ in param1)
         {
            if(_loc5_.uniqueId == _loc6_)
            {
               var _loc3_:* = _loc5_;
            }
            _loc2_[_loc4_] = _loc5_.name;
            _loc4_++;
         }
         populateUserList(_loc2_);
      }
      
      public function showSelectAvatar(param1:Object) : void
      {
      }
      
      public function showPromoHabbos(param1:XML) : void
      {
      }
      
      public function showSelectRoom() : void
      {
      }
      
      public function showDisconnectedWithText(param1:int) : void
      {
         showErrorMessage("Hotel is closed");
      }
      
      public function showDisconnected(param1:int, param2:String) : void
      {
         showErrorMessage("Disconnected reason: " + param2 + " (" + param1 + ")");
      }
      
      public function getProperty(param1:String, param2:Dictionary = null) : String
      {
         return _SafeStr_7947 ? _SafeStr_7947.getProperty(param1,param2) : "";
      }
      
      public function createCaptchaView() : _SafeCls_68
      {
         return undefined;
      }
      
      public function captchaReady() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_53 = "_-pa"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_68 = "_-f12"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6102 = "_-N1o"
 * @identifier _SafeCls_6165 = "_-X4"
 * @identifier _SafeCls_6229 = "_-R1R"
 * @identifier _SafeStr_2331 = "_-j10"
 * @identifier _SafeStr_2335 = "_-520"
 * @identifier _SafeStr_3263 = "_-82r"
 * @identifier _SafeStr_6834 = "_-81D"
 * @identifier _SafeStr_6944 = "_-7g"
 * @identifier _SafeStr_7115 = "_-41C"
 * @identifier _SafeStr_7680 = "_-v1J"
 * @identifier _SafeStr_7947 = "_-N2i"
 * @identifier _SafeStr_9200 = "_-D1x"
 * @identifier _SafeStr_9290 = "_-wJ"
 * @identifier _SafeStr_9418 = "_-W1K"
 * @identifier _SafeStr_9938 = "_-c6"
 * @identifier _SafeStr_10003 = "_-p1c"
 * @identifier _SafeStr_10080 = "_-J1q"
 */
