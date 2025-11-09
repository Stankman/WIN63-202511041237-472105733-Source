package com.sulake.habbo.roomevents.wired_setup.actiontypes
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRadioButtonWindow;
   import com.sulake.core.window.components.ISelectorWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   
   public class _SafeCls_6420 extends _SafeCls_6296
   {
      
      private static const STRING_PARAM_DELIMITER:String = "\t";
      
      public function _SafeCls_6420()
      {
         super();
      }
      
      override public function get code() : int
      {
         return _SafeCls_6467.BOT_TALK_DIRECT_TO_AVTR;
      }
      
      override public function readStringParamFromForm() : String
      {
         var _loc1_:String = getInput(cont,"bot_name").text;
         var _loc2_:String = getInput(cont,"chat_message").text;
         return _loc1_ + "\t" + _loc2_;
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         var _loc2_:Array = param1.stringParam.split("\t");
         getInput(cont,"bot_name").text = _loc2_.length >= 1 ? _loc2_[0] : "";
         getInput(cont,"chat_message").text = _loc2_.length == 2 ? _loc2_[1] : "";
         getSelector(cont,"type_selector").setSelected(getRadio(cont,"radio_" + param1.intParams[0]));
      }
      
      override public function readIntParamsFromForm() : Array
      {
         return [getSelector(cont,"type_selector").getSelected().id];
      }
      
      override public function get legacyInputMode() : Boolean
      {
         return true;
      }
      
      private function getInput(param1:_SafeCls_5986, param2:String) : ITextFieldWindow
      {
         return ITextFieldWindow(param1.findChildByName(param2));
      }
      
      private function getSelector(param1:_SafeCls_5986, param2:String) : ISelectorWindow
      {
         return ISelectorWindow(param1.findChildByName(param2));
      }
      
      private function getRadio(param1:_SafeCls_5986, param2:String) : IRadioButtonWindow
      {
         return IRadioButtonWindow(param1.findChildByName(param2));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6296 = "_-R1z"
 * @identifier _SafeCls_6420 = "_-816"
 * @identifier _SafeCls_6467 = "_-GY"
 */
