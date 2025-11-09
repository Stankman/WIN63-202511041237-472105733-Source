package com.sulake.habbo.moderation.new_mod_tool_tabs
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IIconButtonWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_5964;
   import com.sulake.habbo.moderation._SafeCls_6003;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_6210 extends _SafeCls_6185
   {
      
      public function _SafeCls_6210(param1:_SafeCls_6003, param2:_SafeCls_5986)
      {
         super(param1,param2);
         plusButton.addEventListener("WME_CLICK",onPlusButtonClick);
         minusButton.addEventListener("WME_CLICK",onMinusButtonClick);
         donateFurniButton.addEventListener("WME_CLICK",onDonateClick);
      }
      
      private function onDonateClick(param1:WindowMouseEvent) : void
      {
         tool.windowManager.alert("${error.title}","${moderation.give_furni.too_many_requests}",0,onAlertConfirm);
      }
      
      private function onAlertConfirm(param1:_SafeCls_5964, param2:_SafeCls_5966) : void
      {
         param1.dispose();
         tool.setToolCompletion(4);
      }
      
      override public function onOpen() : void
      {
         super.onOpen();
         usernameInput.text = tool.sessionDataManager.userName;
      }
      
      private function onPlusButtonClick(param1:WindowMouseEvent) : void
      {
         if(amount < 100)
         {
            amount += 1;
         }
      }
      
      private function onMinusButtonClick(param1:WindowMouseEvent) : void
      {
         if(amount > 1)
         {
            amount -= 1;
         }
      }
      
      private function get amount() : int
      {
         return parseInt(amountFurniInput.text);
      }
      
      private function set amount(param1:int) : void
      {
         amountFurniInput.text = "" + param1;
      }
      
      private function get usernameInput() : ITextFieldWindow
      {
         return window.findChildByName("give_furni_username_input") as ITextFieldWindow;
      }
      
      private function get productNameInput() : ITextFieldWindow
      {
         return window.findChildByName("product_name_input") as ITextFieldWindow;
      }
      
      private function get amountFurniInput() : ITextFieldWindow
      {
         return window.findChildByName("amount_furni_input") as ITextFieldWindow;
      }
      
      private function get plusButton() : IIconButtonWindow
      {
         return window.findChildByName("plus_btn_furni") as IIconButtonWindow;
      }
      
      private function get minusButton() : IIconButtonWindow
      {
         return window.findChildByName("minus_btn_furni") as IIconButtonWindow;
      }
      
      private function get donateFurniButton() : _SafeCls_5973
      {
         return window.findChildByName("add_furni_btn") as _SafeCls_5973;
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
 * @identifier _SafeCls_6210 = "_-A1c"
 */
