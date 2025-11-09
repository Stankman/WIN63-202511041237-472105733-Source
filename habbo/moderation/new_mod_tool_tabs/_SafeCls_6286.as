package com.sulake.habbo.moderation.new_mod_tool_tabs
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRadioButtonWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components._SafeCls_6144;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_5964;
   import com.sulake.habbo.moderation._SafeCls_6003;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_6286 extends _SafeCls_6185
   {
      
      public function _SafeCls_6286(param1:_SafeCls_6003, param2:_SafeCls_5986)
      {
         super(param1,param2);
         getBanRadio.select();
         performBanAction.addEventListener("WME_CLICK",onBanClick);
      }
      
      private function onBanClick(param1:WindowMouseEvent) : void
      {
         usernameInput.text = tool.sessionDataManager.userName;
         getBanRadio.select();
         getDurationSelector.selection = getDurationSelector.numMenuItems - 1;
         tool.windowManager.confirm("${moderation.ban_management.do.title}",tool.localizationManager.getLocalizationWithParams("moderation.ban_management.do.desc","","action",getBanRadio.isSelected ? "BAN" : "UNBAN","user",usernameInput.text,"duration",getDurationSelector.enumerateSelection()[getDurationSelector.selection]),0,onConfirmClicked);
      }
      
      private function onConfirmClicked(param1:_SafeCls_5964, param2:_SafeCls_5966) : void
      {
         param1.dispose();
         tool.setToolCompletion(0);
      }
      
      private function get usernameInput() : ITextFieldWindow
      {
         return window.findChildByName("ban_username_input") as ITextFieldWindow;
      }
      
      private function get getBanRadio() : IRadioButtonWindow
      {
         return window.findChildByName("ban_radio") as IRadioButtonWindow;
      }
      
      private function get getUnbanRadio() : IRadioButtonWindow
      {
         return window.findChildByName("unban_radio") as IRadioButtonWindow;
      }
      
      private function get getDurationSelector() : _SafeCls_6144
      {
         return window.findChildByName("duration_selector") as _SafeCls_6144;
      }
      
      private function get performBanAction() : _SafeCls_5973
      {
         return window.findChildByName("ban_btn") as _SafeCls_5973;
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
 * @identifier _SafeCls_6144 = "_-Qo"
 * @identifier _SafeCls_6185 = "_-d3"
 * @identifier _SafeCls_6286 = "_-Q8"
 */
