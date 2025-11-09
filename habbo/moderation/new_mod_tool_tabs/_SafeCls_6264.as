package com.sulake.habbo.moderation.new_mod_tool_tabs
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.moderation._SafeCls_6003;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_6264 extends _SafeCls_6185
   {
      
      public function _SafeCls_6264(param1:_SafeCls_6003, param2:_SafeCls_5986)
      {
         super(param1,param2);
         sendHotelAlertButton.addEventListener("WME_CLICK",onSendClicked);
      }
      
      private function onSendClicked(param1:WindowMouseEvent) : void
      {
         tool.windowManager.simpleAlert("${notifications.broadcast.title}","",hotelAlertInput.text,"","",null,"illumina_alert_illustrations_frank_neutral_png");
         hotelAlertInput.text = "";
         tool.setToolCompletion(1);
      }
      
      private function get hotelAlertInput() : ITextFieldWindow
      {
         return window.findChildByName("hotel_alert_input") as ITextFieldWindow;
      }
      
      private function get sendHotelAlertButton() : _SafeCls_5973
      {
         return window.findChildByName("send_hotel_alert_btn") as _SafeCls_5973;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6003 = "_-2m"
 * @identifier _SafeCls_6185 = "_-d3"
 * @identifier _SafeCls_6264 = "_-32U"
 */
