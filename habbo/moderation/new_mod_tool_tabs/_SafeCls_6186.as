package com.sulake.habbo.moderation.new_mod_tool_tabs
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_5964;
   import com.sulake.habbo.moderation._SafeCls_6003;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_6186 extends _SafeCls_6185
   {
      
      private static var A:int = 50;
      
      private static var B:int = 40;
      
      private var _SafeStr_9911:Boolean = false;
      
      private var _SafeStr_10074:Boolean = false;
      
      public function _SafeCls_6186(param1:_SafeCls_6003, param2:_SafeCls_5986)
      {
         super(param1,param2);
         sendWarningButton.addEventListener("WME_CLICK",onSendWarningClick);
      }
      
      private function onSendWarningClick(param1:WindowMouseEvent) : void
      {
         if(warningInput.length < A)
         {
            tool.windowManager.alert("${moderation.warning.send.warn_title}",tool.localizationManager.getLocalizationWithParams("moderation.warning.send.validation_short","","x",A),0,onAlertConfirm);
            _SafeStr_9911 = true;
         }
         else if(warningInput.length > B)
         {
            tool.windowManager.alert("${moderation.warning.send.warn_title}",tool.localizationManager.getLocalizationWithParams("moderation.warning.send.validation_long","","x",B),0,onAlertConfirm);
            _SafeStr_10074 = true;
         }
      }
      
      private function onAlertConfirm(param1:_SafeCls_5964, param2:_SafeCls_5966) : void
      {
         param1.dispose();
         if(_SafeStr_9911 && _SafeStr_10074)
         {
            tool.setToolCompletion(2);
         }
      }
      
      private function get usernameInput() : ITextFieldWindow
      {
         return window.findChildByName("warning_username_input") as ITextFieldWindow;
      }
      
      private function get warningInput() : ITextFieldWindow
      {
         return window.findChildByName("warning_input") as ITextFieldWindow;
      }
      
      private function get sendWarningButton() : _SafeCls_5973
      {
         return window.findChildByName("send_warning_btn") as _SafeCls_5973;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5964 = "_-H1p"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6003 = "_-2m"
 * @identifier _SafeCls_6185 = "_-d3"
 * @identifier _SafeCls_6186 = "_-u1V"
 * @identifier _SafeStr_9911 = "_-21N"
 * @identifier _SafeStr_10074 = "_-Zb"
 */
