package com.sulake.habbo.roomevents.wired_setup.variables
{
   import _SafePkg_2064._SafeCls_6487;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRadioButtonWindow;
   import com.sulake.core.window.components.ISelectorWindow;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   
   public class _SafeCls_6354 extends DefaultVariableType
   {
      
      private var _cont:_SafeCls_5986;
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      public function _SafeCls_6354()
      {
         super();
      }
      
      override public function get code() : int
      {
         return _SafeCls_6481.GLOBAL_VARIABLE;
      }
      
      override public function onInit(param1:_SafeCls_5986, param2:_SafeCls_5986, param3:HabboUserDefinedRoomEvents) : void
      {
         super.onInit(param1,param2,param3);
         _cont = param1;
         _roomEvents = param3;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(getAvailabilitySelector().getSelected().id);
         return _loc1_;
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         super.onEditStart(param1);
         var _loc2_:int = int(param1.intParams[0]);
         getAvailabilitySelector().setSelected(getEvalRadio(_loc2_));
         initialVariableName = param1.stringParam;
         var _loc3_:int = param1.wiredContext.globalVariableInfo.value;
         _roomEvents.localization.registerParameter("wiredfurni.params.variables.inspection.current_value","value","" + _loc3_);
      }
      
      override public function readStringParamFromForm() : String
      {
         return variableNameTxt.text;
      }
      
      override public function get legacyInputMode() : Boolean
      {
         return true;
      }
      
      private function getEvalRadio(param1:int) : IRadioButtonWindow
      {
         return IRadioButtonWindow(_cont.findChildByName("avail_" + param1 + "_radio"));
      }
      
      private function getAvailabilitySelector() : ISelectorWindow
      {
         return ISelectorWindow(_cont.findChildByName("availability_selector"));
      }
      
      override public function variableType() : int
      {
         return _SafeCls_6487._SafeStr_10222;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6354 = "_-m1S"
 * @identifier _SafeCls_6481 = "_-pJ"
 * @identifier _SafeCls_6487 = "_-qN"
 * @identifier _SafePkg_2064 = "_-BA"
 * @identifier _SafeStr_10222 = "_-E18"
 */
