package com.sulake.habbo.phonenumber
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.ILabelWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   public class VerificationCodeInputView
   {
      
      private static const INPUT_MAX_CHARS:int = 10;
      
      private var _SafeStr_6578:HabboPhoneNumber;
      
      private var _window:_SafeCls_6138;
      
      private var _inputTextNeedsClearing:Boolean = true;
      
      private var _SafeStr_7151:Timer;
      
      public function VerificationCodeInputView(param1:HabboPhoneNumber)
      {
         super();
         _SafeStr_6578 = param1;
         createWindow();
      }
      
      public function dispose() : void
      {
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_7151)
         {
            _SafeStr_7151.reset();
            _SafeStr_7151 = null;
         }
         _SafeStr_6578 = null;
      }
      
      public function handleSubmitFailure(param1:int) : void
      {
         _SafeStr_6578.windowManager.alert("${generic.alert.title}","${phone.number.verify.error." + param1 + "}",0,null);
         ITextFieldWindow(_window.findChildByName("verification_code_input")).textColor = 16711680;
         _window.findChildByName("verification_code_input").enable();
         _inputTextNeedsClearing = true;
      }
      
      private function createWindow() : void
      {
         if(_window)
         {
            return;
         }
         _window = _SafeCls_6138(_SafeStr_6578.windowManager.buildFromXML(XML(_SafeStr_6578.assets.getAssetByName("phonenumber_verify_xml").content)));
         _window.center();
         if(_window.findChildByName("wait_link"))
         {
            _window.findChildByName("wait_link").procedure = onInputButtons;
         }
         _window.findChildByName("ok_button").procedure = onInputButtons;
         if(_window.findChildByName("header_button_close"))
         {
            _window.findChildByName("header_button_close").visible = false;
         }
         _window.findChildByName("verification_code_input").procedure = onInputButtons;
         _window.findChildByName("did_not_receive_code_link").procedure = onInputButtons;
         _window.findChildByName("ok_button").disable();
         _window.findChildByName("verification_code_input").enable();
         if(_SafeStr_6578.retryEnableTime - getTimer() <= 0)
         {
            showRetry();
         }
         else
         {
            showWaitForRetry();
         }
         ITextFieldWindow(_window.findChildByName("verification_code_input")).maxChars = 10;
         _inputTextNeedsClearing = true;
      }
      
      private function onInputButtons(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         switch(param2.name)
         {
            case "header_button_close":
            case "wait_link":
               _SafeStr_6578.setVerifyViewMinimized(true);
               break;
            case "did_not_receive_code_link":
               _SafeStr_6578.requestPhoneNumberCollectionReset();
               break;
            case "ok_button":
               _SafeStr_6578.sendTryVerificationCode(_window.findChildByName("verification_code_input").caption);
               _window.findChildByName("ok_button").disable();
               _window.findChildByName("verification_code_input").disable();
               break;
            case "verification_code_input":
               if(_inputTextNeedsClearing)
               {
                  _window.findChildByName("verification_code_input").caption = "";
                  _inputTextNeedsClearing = false;
               }
               _window.findChildByName("ok_button").enable();
               ITextFieldWindow(_window.findChildByName("verification_code_input")).textColor = 0;
         }
      }
      
      public function showRetry() : void
      {
         _window.findChildByName("did_not_receive_code_link").visible = true;
         _window.findChildByName("retry_wait_label").visible = false;
      }
      
      public function showWaitForRetry(param1:int = 0) : void
      {
         _window.findChildByName("did_not_receive_code_link").visible = false;
         _window.findChildByName("retry_wait_label").visible = true;
         onWaitTimer();
         _SafeStr_7151 = new Timer(1000);
         _SafeStr_7151.addEventListener("timer",onWaitTimer);
         _SafeStr_7151.start();
      }
      
      private function onWaitTimer(param1:TimerEvent = null) : void
      {
         var _loc3_:String = _SafeStr_6578.localizationManager.getLocalization("phone.number.verify.wait.remaining","");
         var _loc2_:int = Math.max(0,(_SafeStr_6578.retryEnableTime - getTimer()) / 1000);
         _loc3_ = _loc3_.replace("{0}",_loc2_);
         (_window.findChildByName("retry_wait_label") as ILabelWindow).text = _loc3_;
         if(_loc2_ == 0)
         {
            if(_SafeStr_7151)
            {
               _SafeStr_7151.stop();
            }
            _SafeStr_7151 = null;
            showRetry();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeStr_6578 = "_-w1v"
 * @identifier _SafeStr_7151 = "_-Q3"
 */
