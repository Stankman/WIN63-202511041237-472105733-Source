package com.sulake.habbo.roomevents.wired_setup.variables
{
   import _SafePkg_2064._SafeCls_6487;
   import com.sulake.core.window.components.IRadioButtonWindow;
   import com.sulake.core.window.components.ISelectorWindow;
   import com.sulake.core.window.components._SafeCls_6016;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   
   public class _SafeCls_6302 extends DefaultVariableType
   {
      
      private var _SafeStr_10088:int = -1;
      
      public function _SafeCls_6302()
      {
         super();
      }
      
      private static function select(param1:_SafeCls_6016, param2:Boolean) : void
      {
         if(param2)
         {
            param1.select();
         }
         else
         {
            param1.unselect();
         }
      }
      
      override public function get code() : int
      {
         return _SafeCls_6481.USER_VARIABLE;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(getAvailabilitySelector().getSelected().id);
         _loc1_.push(hasValueCheckbox.isSelected ? 1 : 0);
         return _loc1_;
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         super.onEditStart(param1);
         var _loc2_:int = int(param1.intParams[0]);
         var _loc3_:* = param1.intParams[1] != 0;
         select(hasValueCheckbox,_loc3_);
         _SafeStr_10088 = _loc2_;
         getAvailabilitySelector().setSelected(getEvalRadio(_loc2_));
         initialVariableName = param1.stringParam;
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
         return IRadioButtonWindow(cont.findChildByName("avail_" + param1 + "_radio"));
      }
      
      private function getAvailabilitySelector() : ISelectorWindow
      {
         return ISelectorWindow(cont.findChildByName("availability_selector"));
      }
      
      private function get hasValueCheckbox() : _SafeCls_6016
      {
         return _SafeCls_6016(cont.findChildByName("has_value_checkbox"));
      }
      
      override public function get requireConfirmation() : Object
      {
         var _loc1_:Boolean = isVariableStored(_SafeStr_10088) && !isVariableStored(getAvailabilitySelector().getSelected().id);
         if(_loc1_)
         {
            return {
               "title":"${wiredfurni.variables.availability_change.title}",
               "body":"${wiredfurni.variables.availability_change.body}"
            };
         }
         return null;
      }
      
      override public function variableType() : int
      {
         return _SafeCls_6487.USER;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_6016 = "_-U1v"
 * @identifier _SafeCls_6302 = "_-11w"
 * @identifier _SafeCls_6481 = "_-pJ"
 * @identifier _SafeCls_6487 = "_-qN"
 * @identifier _SafePkg_2064 = "_-BA"
 * @identifier _SafeStr_10088 = "_-6B"
 */
