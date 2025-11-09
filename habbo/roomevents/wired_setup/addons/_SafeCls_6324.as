package com.sulake.habbo.roomevents.wired_setup.addons
{
   import _SafePkg_2064.WiredVariable;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.common._SafeCls_6460;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.ChooseVariableSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.PlaceholderNameSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.VariablePlaceholderModeSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_6324 extends DefaultAddonType
   {
      
      private var _SafeStr_7714:PlaceholderNameSection;
      
      private var _SafeStr_7084:ChooseVariableSection;
      
      private var _SafeStr_8104:VariablePlaceholderModeSection;
      
      private var _SafeStr_8007:WiredVariable;
      
      public function _SafeCls_6324()
      {
         super();
      }
      
      private static function variableSelectionFilter(param1:WiredVariable) : Boolean
      {
         return param1.hasValue;
      }
      
      public static function prettifiedName(param1:WiredVariable) : String
      {
         if(param1 == null)
         {
            return "";
         }
         return Util.flatVariableName(param1);
      }
      
      override public function get code() : int
      {
         return _SafeCls_6474.VARIABLE_CAPTURER;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _SafeStr_7714 = param1.createPlaceholderNameSection(l("texts.capturer_name"),"#");
         _SafeStr_7084 = param1.createChooseVariableSection(0,null,variableSelectionFilter,onChangeVariable);
         _SafeStr_8104 = param1.createVariablePlaceholderModeSection(l("texts.variable_input_type"));
         param3.addElements(_SafeStr_7714,_SafeStr_7084,_SafeStr_8104);
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         var _loc2_:Array = param1.stringParam.split("\t");
         var _loc3_:String = _loc2_[0];
         var _loc5_:String = param1.variableIds[0];
         var _loc4_:Boolean = param1.getBoolean(0);
         _SafeStr_8104.isTextMode = _loc4_;
         _SafeStr_7714.placeholderName = _loc3_;
         _SafeStr_7084.init(param1.wiredContext.roomVariablesList,_loc5_,_SafeCls_6460.CONTEXT_SOURCE);
         _SafeStr_8007 = _SafeStr_7084.selected;
         onChangeVariable(_SafeStr_7084.selected);
      }
      
      override public function onEditInitialized() : void
      {
         _SafeStr_7084.onEditInitialized();
      }
      
      override public function readIntParamsFromForm() : Array
      {
         return [_SafeStr_8104.isTextMode ? 1 : 0];
      }
      
      override public function readStringParamFromForm() : String
      {
         return _SafeStr_7714.placeholderName;
      }
      
      override public function readVariableIdsFromForm() : Array
      {
         return [_SafeStr_7084.finalizeSelection];
      }
      
      private function onChangeVariable(param1:WiredVariable) : void
      {
         var _loc2_:Boolean = param1 == null || !param1.hasTextConnector;
         _SafeStr_8104._SafeStr_2484(1).disabled = _loc2_;
         if(_loc2_)
         {
            _SafeStr_8104.isTextMode = false;
         }
         if(_SafeStr_7714.placeholderName == "" || _SafeStr_8007 != null && prettifiedName(_SafeStr_8007) == _SafeStr_7714.placeholderName)
         {
            _SafeStr_7714.placeholderName = prettifiedName(param1);
         }
         _SafeStr_8007 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_6324 = "_-G2M"
 * @identifier _SafeCls_6460 = "_-u1K"
 * @identifier _SafeCls_6474 = "_-wj"
 * @identifier _SafePkg_2064 = "_-BA"
 * @identifier _SafeStr_2484 = "get"
 * @identifier _SafeStr_7084 = "_-n"
 * @identifier _SafeStr_7714 = "_-e16"
 * @identifier _SafeStr_8007 = "_-r1h"
 * @identifier _SafeStr_8104 = "_-f18"
 */
