package com.sulake.habbo.roomevents.wired_setup.conditions
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRadioButtonWindow;
   import com.sulake.core.window.components.ISelectorWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   
   public class _SafeCls_6340 extends DefaultConditionType
   {
      
      private var _cont:_SafeCls_5986;
      
      public function _SafeCls_6340()
      {
         super();
      }
      
      override public function get code() : int
      {
         return _SafeCls_6492.TRIGGERER_MATCHES;
      }
      
      override public function get negativeCode() : int
      {
         return _SafeCls_6492.NOT_TRIGGERER_MATCHES;
      }
      
      override public function get legacyInputMode() : Boolean
      {
         return true;
      }
      
      override public function onInit(param1:_SafeCls_5986, param2:_SafeCls_5986, param3:HabboUserDefinedRoomEvents) : void
      {
         super.onInit(param1,param2,param3);
         _cont = param1;
         getCertainAvatarRadio().addEventListener("WE_SELECT",onCertainAvatarSelect);
         getCertainAvatarRadio().addEventListener("WE_UNSELECT",onCertainAvatarUnselect);
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         var _loc2_:int = int(param1.intParams[0]);
         getUserTypeSelector().setSelected(getUserTypeRadio(_loc2_));
         if(param1.stringParam != "")
         {
            getUserNameSelector().setSelected(getCertainAvatarRadio());
            getUserNameInput().text = param1.stringParam;
            getUserNameInput().visible = true;
         }
         else
         {
            getUserNameSelector().setSelected(getAnyAvatarRadio());
            getUserNameInput().text = "";
            getUserNameInput().visible = false;
         }
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(getUserTypeSelector().getSelected().id);
         return _loc1_;
      }
      
      override public function readStringParamFromForm() : String
      {
         var _loc1_:String = getUserNameInput().text;
         return getCertainAvatarRadio().isSelected ? _loc1_ : "";
      }
      
      private function getUserTypeRadio(param1:int) : IRadioButtonWindow
      {
         return IRadioButtonWindow(_cont.findChildByName("usertype_" + param1 + "_radio"));
      }
      
      private function getUserTypeSelector() : ISelectorWindow
      {
         return ISelectorWindow(_cont.findChildByName("usertype_selector"));
      }
      
      private function getUserNameInput() : ITextFieldWindow
      {
         return ITextFieldWindow(_cont.findChildByName("avatar_name_txt"));
      }
      
      private function getCertainAvatarRadio() : IRadioButtonWindow
      {
         return IRadioButtonWindow(_cont.findChildByName("certain_avatar_radio"));
      }
      
      private function getAnyAvatarRadio() : IRadioButtonWindow
      {
         return IRadioButtonWindow(_cont.findChildByName("any_avatar_radio"));
      }
      
      private function getUserNameSelector() : ISelectorWindow
      {
         return ISelectorWindow(_cont.findChildByName("avatar_radio"));
      }
      
      private function onCertainAvatarSelect(param1:_SafeCls_5966) : void
      {
         getUserNameInput().visible = true;
      }
      
      private function onCertainAvatarUnselect(param1:_SafeCls_5966) : void
      {
         getUserNameInput().text = "";
         getUserNameInput().visible = false;
      }
      
      override public function userSelectionTitle(param1:int) : String
      {
         return "wiredfurni.params.sources.users.title.match." + param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6340 = "_-D2P"
 * @identifier _SafeCls_6492 = "_-32x"
 */
