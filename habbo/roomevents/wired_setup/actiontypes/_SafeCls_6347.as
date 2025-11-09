package com.sulake.habbo.roomevents.wired_setup.actiontypes
{
   import _SafePkg_2064.WiredVariable;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.common._SafeCls_6460;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.CheckboxOptionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.NumberInputParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.SectionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.SourceTypeSelectorParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.CheckboxOptionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SimpleListViewPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.VariablePickerPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.combinations.NamedNumberInputPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_6347 extends DefaultActionType
   {
      
      private var _picker:VariablePickerPreset;
      
      private var _overrideVariable:CheckboxOptionPreset;
      
      private var _SafeStr_9082:NamedNumberInputPreset;
      
      private var _section1:SectionPreset;
      
      private var _section2:SectionPreset;
      
      private var _SafeStr_3682:int = 0;
      
      public function _SafeCls_6347()
      {
         super();
      }
      
      private static function variableSelectionFilter(param1:WiredVariable) : Boolean
      {
         return param1.canCreateAndDelete;
      }
      
      override public function get code() : int
      {
         return _SafeCls_6467.GIVE_VARIABLE;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(_SafeStr_3682);
         Util.pushIntAsLong(_loc1_,_SafeStr_9082.value);
         _loc1_.push(_overrideVariable.selected ? 1 : 0);
         return _loc1_;
      }
      
      override public function readVariableIdsFromForm() : Array
      {
         return [_picker.finalizeSelection];
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         var _loc2_:String = param1.variableIds[0];
         _SafeStr_3682 = param1.intParams[0];
         var _loc3_:int = int(param1.intParams[2]);
         var _loc4_:* = param1.intParams[3] != 0;
         _picker.init(param1.wiredContext.roomVariablesList,_loc2_,_SafeStr_3682);
         var _loc5_:WiredVariable = _picker.selected;
         var _loc6_:Boolean = _loc5_ != null && _loc5_.canWriteValue;
         if(!_loc6_)
         {
            _loc3_ = 0;
         }
         onVariableSelected(_loc5_);
         _overrideVariable.selected = _loc4_;
         _SafeStr_9082.value = _loc3_;
      }
      
      override public function onEditInitialized() : void
      {
         _section1.getSourceTypeSelector().select(_SafeStr_3682);
      }
      
      private function onVariableSelected(param1:WiredVariable) : void
      {
         _section2.disabled = param1 == null || !param1.hasValue;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         var _loc5_:SourceTypeSelectorParam = new SourceTypeSelectorParam(mergedSourceOptions(0),createSourceTypeListener(0));
         _picker = param1.createVariablePicker(variableSelectionFilter,onVariableSelected);
         _overrideVariable = param1.createCheckboxOption(new CheckboxOptionParam(l("variables.value_settings.override_existing")));
         var _loc6_:SimpleListViewPreset = param1.createSimpleListView(true,[_picker,_overrideVariable]);
         var _loc4_:SectionParam = new SectionParam(_loc5_);
         _section1 = param1.createSection(l("variables.variable_selection"),_loc6_,_loc4_);
         _SafeStr_9082 = param1.createNamedNumberInput(new NumberInputParam(0,-2147483648,2147483647),l("variables.value_settings.initial_value"));
         _section2 = param1.createSection(l("variables.value_settings"),_SafeStr_9082);
         param3.addElements(_section1,_section2);
      }
      
      override public function mergedSelectionTitle(param1:int) : String
      {
         return "wiredfurni.params.sources.merged.title.variables_destination";
      }
      
      override public function mergedSelections() : Array
      {
         return [[0,0]];
      }
      
      override public function setMergedType(param1:int, param2:int) : void
      {
         _SafeStr_3682 = param2;
         _picker.variableTarget = _SafeStr_3682;
      }
      
      override public function getCustomSourcesForMergedType(param1:int) : Array
      {
         return [_SafeCls_6460.CONTEXT_SOURCE];
      }
      
      override public function hasCustomTypePicker(param1:int) : Boolean
      {
         return true;
      }
      
      override public function getMergedType(param1:int) : int
      {
         return _SafeStr_3682;
      }
      
      override public function advancedAlwaysVisible() : Boolean
      {
         return true;
      }
      
      override public function get forceHidePickFurniInstructions() : Boolean
      {
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_6347 = "_-52q"
 * @identifier _SafeCls_6460 = "_-u1K"
 * @identifier _SafeCls_6467 = "_-GY"
 * @identifier _SafePkg_2064 = "_-BA"
 * @identifier _SafeStr_3682 = "_-Z1G"
 * @identifier _SafeStr_9082 = "_-O2o"
 */
