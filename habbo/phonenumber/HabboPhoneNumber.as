package com.sulake.habbo.phonenumber
{
   import _SafePkg_285._SafeCls_887;
   import _SafePkg_285._SafeCls_639;
   import _SafePkg_285._SafeCls_613;
   import _SafePkg_285._SafeCls_1054;
   import _SafePkg_646._SafeCls_645;
   import _SafePkg_646._SafeCls_977;
   import _SafePkg_646._SafeCls_958;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.toolbar.IHabboToolbar;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboToolbar;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDSessionDataManager;
   import flash.utils.getTimer;
   
   public class HabboPhoneNumber extends _SafeCls_54
   {
      
      protected var _communicationManager:_SafeCls_59;
      
      protected var _localizationManager:_SafeCls_52;
      
      protected var _sessionDataManager:ISessionDataManager;
      
      protected var _toolbar:IHabboToolbar;
      
      protected var _windowManager:_SafeCls_4295;
      
      private var _SafeStr_2139:IConnection;
      
      private var _SafeStr_7915:PhoneNumberCollectView;
      
      private var _SafeStr_7605:PhoneNumberCollectMinimizedView;
      
      private var _SafeStr_7896:VerificationCodeInputView;
      
      private var _SafeStr_7599:VerificationCodeInputMinimizedView;
      
      private var _retryEnableTime:int;
      
      public function HabboPhoneNumber(param1:_SafeCls_65, param2:uint, param3:_SafeCls_55)
      {
         super(param1,param2,param3);
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_59):void
         {
            _communicationManager = param1;
         },true),new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionDataManager = param1;
         }),new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_4295):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_52):void
         {
            _localizationManager = param1;
         }),new ComponentDependency(new IIDHabboToolbar(),function(param1:IHabboToolbar):void
         {
            _toolbar = param1;
         })]);
      }
      
      override protected function initComponent() : void
      {
         if(getBoolean("sms.identity.verification.enabled"))
         {
            _SafeStr_2139 = _communicationManager.connection;
            _SafeStr_2139.addMessageEvent(new _SafeCls_977(onStateMessage));
            _SafeStr_2139.addMessageEvent(new _SafeCls_958(onPhoneNumberResultMessage));
            _SafeStr_2139.addMessageEvent(new _SafeCls_645(onVerificationCodeResultMessage));
         }
      }
      
      public function sendTryPhoneNumber(param1:String, param2:String) : void
      {
         _SafeStr_2139.send(new _SafeCls_1054(param1,param2));
      }
      
      public function sendTryVerificationCode(param1:String) : void
      {
         if(!param1)
         {
            return;
         }
         param1 = param1.toUpperCase();
         _SafeStr_2139.send(new _SafeCls_639(param1));
      }
      
      public function setNeverAgain() : void
      {
         _SafeStr_2139.send(new _SafeCls_613(2));
         destroyCollectView();
      }
      
      public function setCollectViewMinimized(param1:Boolean) : void
      {
         if(param1)
         {
            destroyCollectView();
            createCollectMinimizedView();
         }
         else
         {
            destroyCollectMinimizedView();
            createCollectView();
         }
      }
      
      public function setVerifyViewMinimized(param1:Boolean) : void
      {
         if(param1)
         {
            destroyVerifyView();
            createVerifyMinimizedView();
         }
         else
         {
            destroyVerifyMinimizedView();
            createVerifyView();
         }
      }
      
      public function requestPhoneNumberCollectionReset() : void
      {
         destroyVerifyView();
         _SafeStr_2139.send(new _SafeCls_887());
      }
      
      private function onPhoneNumberResultMessage(param1:_SafeCls_958) : void
      {
         switch(param1.getParser().resultCode - 1)
         {
            case 0:
            case 2:
            case 8:
               destroyCollectView();
               _retryEnableTime = param1.getParser().millisToAllowProcessReset + getTimer();
               createVerifyView();
               break;
            case 1:
               destroyCollectView();
               break;
            case 3:
            case 4:
            case 5:
            case 9:
               if(!_SafeStr_7605 && !_SafeStr_7915)
               {
                  createCollectView();
               }
               else if(_SafeStr_7605)
               {
                  setCollectViewMinimized(false);
               }
               _windowManager.alert("${generic.alert.title}","${phone.number.collect.error." + param1.getParser().resultCode + "}",0,null);
               _SafeStr_7915.handleSubmitFailure(param1.getParser().resultCode);
         }
      }
      
      private function onVerificationCodeResultMessage(param1:_SafeCls_645) : void
      {
         switch(param1.getParser().resultCode - 2)
         {
            case 0:
            case 1:
               destroyVerifyView();
               break;
            case 2:
               if(!_SafeStr_7599 && !_SafeStr_7896)
               {
                  _retryEnableTime = getTimer() + param1.getParser().millisecondsToAllowProcessReset;
                  createVerifyView();
               }
               else if(_SafeStr_7599)
               {
                  setVerifyViewMinimized(false);
               }
               _SafeStr_7896.handleSubmitFailure(param1.getParser().resultCode);
         }
      }
      
      private function onStateMessage(param1:_SafeCls_977) : void
      {
         var _loc2_:int = param1.getParser().collectionStatusCode;
         var _loc3_:int = param1.getParser().phoneStatusCode;
         context.configuration.setProperty("phone.collection.status",_loc2_.toString());
         context.configuration.setProperty("phone.verification.status",_loc3_.toString());
         if(_loc2_ == 2)
         {
            return;
         }
         if(_loc2_ == 3 && (_loc3_ == 9 || _loc3_ == 1))
         {
            destroyCollectView();
            if(_loc2_ == 1)
            {
               createVerifyMinimizedView();
            }
            else
            {
               _retryEnableTime = param1.getParser().millisecondsToAllowProcessReset + getTimer();
               createVerifyView();
            }
            return;
         }
         switch(_loc3_)
         {
            case 0:
            case 9:
               createCollectView();
               break;
            case 2:
            case 3:
               destroyCollectView();
               destroyVerifyView();
               break;
            case 4:
            case 5:
            case 6:
               _SafeCls_48.log("INVALID STATE!! Phone number / verify errors should not be handled here!");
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
      
      public function get retryEnableTime() : int
      {
         return _retryEnableTime;
      }
      
      private function createCollectView() : void
      {
         destroyCollectView();
         var _loc2_:String = context.configuration.getProperty("phone.number.preferred.countries");
         var _loc1_:Array = _loc2_.split(",");
         _SafeStr_7915 = new PhoneNumberCollectView(this,_loc1_);
      }
      
      private function createVerifyView() : void
      {
         destroyVerifyView();
         _SafeStr_7896 = new VerificationCodeInputView(this);
      }
      
      private function createCollectMinimizedView() : void
      {
         destroyCollectMinimizedView();
         _SafeStr_7605 = new PhoneNumberCollectMinimizedView(this);
         _toolbar.extensionView.attachExtension("phone_number",_SafeStr_7605.window,12);
      }
      
      private function createVerifyMinimizedView() : void
      {
         destroyVerifyMinimizedView();
         _SafeStr_7599 = new VerificationCodeInputMinimizedView(this);
         _toolbar.extensionView.attachExtension("verification_code",_SafeStr_7599.window,12);
      }
      
      private function destroyCollectView() : void
      {
         if(_SafeStr_7915)
         {
            _SafeStr_7915.dispose();
            _SafeStr_7915 = null;
         }
      }
      
      private function destroyVerifyView() : void
      {
         if(_SafeStr_7896)
         {
            _SafeStr_7896.dispose();
            _SafeStr_7896 = null;
         }
      }
      
      private function destroyCollectMinimizedView() : void
      {
         _toolbar.extensionView.detachExtension("phone_number");
         if(_SafeStr_7605)
         {
            _SafeStr_7605.dispose();
            _SafeStr_7605 = null;
         }
      }
      
      private function destroyVerifyMinimizedView() : void
      {
         _toolbar.extensionView.detachExtension("verification_code");
         if(_SafeStr_7599)
         {
            _SafeStr_7599.dispose();
            _SafeStr_7599 = null;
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
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_65 = "_-g1t"
 * @identifier _SafeCls_613 = "_-s1z"
 * @identifier _SafeCls_639 = "_-oV"
 * @identifier _SafeCls_645 = "_-41l"
 * @identifier _SafeCls_887 = "_-Bl"
 * @identifier _SafeCls_958 = "_-NR"
 * @identifier _SafeCls_977 = "_-K1d"
 * @identifier _SafeCls_1054 = "_-w1W"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafePkg_285 = "_-VQ"
 * @identifier _SafePkg_646 = "_-X1E"
 * @identifier _SafeStr_2139 = "_-2R"
 * @identifier _SafeStr_7599 = "_-RA"
 * @identifier _SafeStr_7605 = "_-F1y"
 * @identifier _SafeStr_7896 = "_-s1J"
 * @identifier _SafeStr_7915 = "_-L2L"
 */
