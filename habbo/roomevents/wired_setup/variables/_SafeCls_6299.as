package com.sulake.habbo.roomevents.wired_setup.variables
{
   import _SafePkg_2064.WiredVariable;
   import _SafePkg_2064._SafeCls_6443;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.common._SafeCls_6460;
   import com.sulake.habbo.roomevents.wired_setup.inputsources.WiredInputSourcePicker;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.ChooseVariableSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.VariableNameSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_6299 extends _SafeCls_6298
   {
      
      private var _variableName:VariableNameSection;
      
      private var _SafeStr_7084:ChooseVariableSection;
      
      private var _SafeStr_8007:WiredVariable;
      
      public function _SafeCls_6299()
      {
         super();
      }
      
      private static function variableSelectionFilter(param1:WiredVariable) : Boolean
      {
         return param1.variableType != _SafeCls_6443._SafeStr_10129;
      }
      
      override public function get code() : int
      {
         return _SafeCls_6481.ECHO_VARIABLE;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _variableName = param1.createVariableNameSection();
         _SafeStr_7084 = param1.createChooseVariableSection(-1,[WiredInputSourcePicker._SafeStr_6632,WiredInputSourcePicker.USER_SOURCE,_SafeCls_6460.GLOBAL_SOURCE,_SafeCls_6460.CONTEXT_SOURCE],variableSelectionFilter,onVariableSelected);
         param3.addElements(_variableName,_SafeStr_7084);
      }
      
      override public function readStringParamFromForm() : String
      {
         return _variableName.variableName;
      }
      
      override public function readVariableIdsFromForm() : Array
      {
         return [_SafeStr_7084.finalizeSelection];
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         var _loc3_:String = param1.variableIds[0];
         var _loc4_:int = WiredInputSourcePicker.USER_SOURCE;
         var _loc2_:WiredVariable = Util.findVariableById(param1.wiredContext.roomVariablesList.variables,_loc3_);
         if(_loc2_ != null)
         {
            _loc4_ = _loc2_.variableTarget;
         }
         _SafeStr_7084.init(param1.wiredContext.roomVariablesList,_loc3_,_loc4_);
         _SafeStr_8007 = _SafeStr_7084.selected;
         initialVariableName = param1.stringParam;
      }
      
      override public function onEditInitialized() : void
      {
         _SafeStr_7084.onEditInitialized();
      }
      
      private function onVariableSelected(param1:WiredVariable) : void
      {
         if(_variableName.variableName.length == 0 || _SafeStr_8007 != null && defaultEchoVarName(_SafeStr_8007) == _variableName.variableName)
         {
            _variableName.variableName = param1 == null ? "" : defaultEchoVarName(param1);
         }
         _SafeStr_8007 = param1;
      }
      
      private function defaultEchoVarName(param1:WiredVariable) : String
      {
         return Util.flatVariableName(param1);
      }
      
      override protected function get variableNameSection() : VariableNameSection
      {
         return _variableName;
      }
      
      override public function variableType() : int
      {
         return _SafeStr_7084.target;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_6298 = "_-th"
 * @identifier _SafeCls_6299 = "_-n1c"
 * @identifier _SafeCls_6443 = "_-Ug"
 * @identifier _SafeCls_6460 = "_-u1K"
 * @identifier _SafeCls_6481 = "_-pJ"
 * @identifier _SafePkg_2064 = "_-BA"
 * @identifier _SafeStr_6632 = "_-81Y"
 * @identifier _SafeStr_7084 = "_-n"
 * @identifier _SafeStr_8007 = "_-r1h"
 * @identifier _SafeStr_10129 = "_-SD"
 */
