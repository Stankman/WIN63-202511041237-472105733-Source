package com.sulake.habbo.roomevents.wired_setup.selectors
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRadioButtonWindow;
   import com.sulake.core.window.components.ISelectorWindow;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   
   public class _SafeCls_6457 extends DefaultSelectorType
   {
      
      private var _cont:_SafeCls_5986;
      
      public function _SafeCls_6457()
      {
         super();
      }
      
      override public function get code() : int
      {
         return SelectorCodes.USERS_BY_TYPE;
      }
      
      override public function get legacyInputMode() : Boolean
      {
         return true;
      }
      
      override public function onInit(param1:_SafeCls_5986, param2:_SafeCls_5986, param3:HabboUserDefinedRoomEvents) : void
      {
         super.onInit(param1,param2,param3);
         _cont = param1;
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         var _loc2_:int = int(param1.intParams[0]);
         getUserTypeSelector().setSelected(getUserTypeRadio(_loc2_));
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(getUserTypeSelector().getSelected().id);
         return _loc1_;
      }
      
      private function getUserTypeRadio(param1:int) : IRadioButtonWindow
      {
         return IRadioButtonWindow(_cont.findChildByName("usertype_" + param1 + "_radio"));
      }
      
      private function getUserTypeSelector() : ISelectorWindow
      {
         return ISelectorWindow(_cont.findChildByName("usertype_selector"));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6457 = "_-vq"
 */
