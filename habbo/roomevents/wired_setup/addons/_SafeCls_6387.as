package com.sulake.habbo.roomevents.wired_setup.addons
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   
   public class _SafeCls_6387 extends DefaultAddonType
   {
      
      private var _cont:_SafeCls_5986;
      
      public function _SafeCls_6387()
      {
         super();
      }
      
      override public function get code() : int
      {
         return _SafeCls_6474.VARIABLE_TEXT_CONVERTER;
      }
      
      override public function onInit(param1:_SafeCls_5986, param2:_SafeCls_5986, param3:HabboUserDefinedRoomEvents) : void
      {
         super.onInit(param1,param2,param3);
         _cont = param1;
         textInput.addEventListener("WKE_KEY_DOWN",onTextChange);
         textInput.addEventListener("WKE_KEY_UP",onTextChange);
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         textInput.text = param1.stringParam.replace(/\n/g,"\r");
         onTextChange(null);
      }
      
      override public function readStringParamFromForm() : String
      {
         var _loc2_:String = textInput.text;
         return _loc2_.replace(/\n\r/g,"\n").replace(/\r/g,"\n");
      }
      
      override public function get legacyInputMode() : Boolean
      {
         return true;
      }
      
      private function onTextChange(param1:_SafeCls_5966) : void
      {
         textInputHint.visible = textInput.text.length == 0;
      }
      
      protected function get textInput() : ITextFieldWindow
      {
         return _cont.findChildByName("text_input") as ITextFieldWindow;
      }
      
      protected function get textInputHint() : ITextWindow
      {
         return _cont.findChildByName("text_input_hint") as ITextWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6387 = "_-Y1B"
 * @identifier _SafeCls_6474 = "_-wj"
 */
