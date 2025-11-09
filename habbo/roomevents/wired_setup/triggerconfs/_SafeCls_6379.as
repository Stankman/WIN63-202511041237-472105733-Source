package com.sulake.habbo.roomevents.wired_setup.triggerconfs
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRadioButtonWindow;
   import com.sulake.core.window.components.ISelectorWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components._SafeCls_6016;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.Util;
   
   public class _SafeCls_6379 extends DefaultTriggerConf
   {
      
      private var _cont:_SafeCls_5986;
      
      public function _SafeCls_6379()
      {
         super();
      }
      
      override public function get code() : int
      {
         return _SafeCls_6486.AVATAR_SAYS_SOMETHING;
      }
      
      override public function onInit(param1:_SafeCls_5986, param2:_SafeCls_5986, param3:HabboUserDefinedRoomEvents) : void
      {
         super.onInit(param1,param2,param3);
         _cont = param1;
         allMatchRadio.addEventListener("WE_SELECTED",disableTextInput);
         allMatchRadio.addEventListener("WE_UNSELECTED",enableTextInput);
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(onlyOwnerCheckbox.isSelected ? 1 : 0);
         _loc1_.push(triggerTypeSelector.getSelected().id);
         _loc1_.push(hideMessageCheckbox.isSelected ? 1 : 0);
         return _loc1_;
      }
      
      override public function readStringParamFromForm() : String
      {
         return input.text;
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         input.text = param1.stringParam;
         var _loc2_:Array = param1.intParams;
         var _loc3_:* = _loc2_[0] != 0;
         var _loc5_:int = int(_loc2_[1]);
         var _loc4_:* = _loc2_[2] != 0;
         Util.select(onlyOwnerCheckbox,_loc3_);
         Util.select(hideMessageCheckbox,_loc4_);
         enableTextInput();
         if(_loc5_ == 0)
         {
            triggerTypeSelector.setSelected(chatContainsRadio);
         }
         else if(_loc5_ == 1)
         {
            triggerTypeSelector.setSelected(exactMatchRadio);
         }
         else
         {
            triggerTypeSelector.setSelected(allMatchRadio);
            disableTextInput();
         }
      }
      
      private function enableTextInput(param1:_SafeCls_5966 = null) : void
      {
         Util.disableSection(input,false);
      }
      
      private function disableTextInput(param1:_SafeCls_5966 = null) : void
      {
         Util.disableSection(input,true);
      }
      
      override public function get legacyInputMode() : Boolean
      {
         return true;
      }
      
      private function get input() : ITextFieldWindow
      {
         return ITextFieldWindow(_cont.findChildByName("chat_txt"));
      }
      
      private function get chatContainsRadio() : IRadioButtonWindow
      {
         return IRadioButtonWindow(_cont.findChildByName("chat_contains_radio"));
      }
      
      private function get exactMatchRadio() : IRadioButtonWindow
      {
         return IRadioButtonWindow(_cont.findChildByName("exact_match_radio"));
      }
      
      private function get allMatchRadio() : IRadioButtonWindow
      {
         return IRadioButtonWindow(_cont.findChildByName("all_match_radio"));
      }
      
      private function get triggerTypeSelector() : ISelectorWindow
      {
         return ISelectorWindow(_cont.findChildByName("triggertype_radio"));
      }
      
      private function get onlyOwnerCheckbox() : _SafeCls_6016
      {
         return _SafeCls_6016(_cont.findChildByName("only_owner_checkbox"));
      }
      
      private function get hideMessageCheckbox() : _SafeCls_6016
      {
         return _SafeCls_6016(_cont.findChildByName("hide_message_checkbox"));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6016 = "_-U1v"
 * @identifier _SafeCls_6379 = "_-r1K"
 * @identifier _SafeCls_6486 = "_-2h"
 */
