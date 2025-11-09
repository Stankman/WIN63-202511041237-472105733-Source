package com.sulake.habbo.roomevents.wired_setup.conditions
{
   import _SafePkg_2064.WiredVariable;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.common._SafeCls_6460;
   import com.sulake.habbo.roomevents.wired_setup.common.advanced_dropdown.ExpandableDropdownOption;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.DropdownParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.NumberInputParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.SectionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.SourceTypeSelectorParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.DropdownPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SimpleListViewPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SpacingPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.VariablePickerPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.combinations.NamedNumberInputPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_6403 extends DefaultConditionType
   {
      
      private var _section1:SectionPreset;
      
      private var _picker:VariablePickerPreset;
      
      private var _SafeStr_9094:RadioGroupPreset;
      
      private var _SafeStr_7349:RadioGroupPreset;
      
      private var _SafeStr_8760:NamedNumberInputPreset;
      
      private var _SafeStr_8931:DropdownPreset;
      
      private var _SafeStr_3682:int = 0;
      
      public function _SafeCls_6403()
      {
         super();
      }
      
      private static function variableSelectionFilter(param1:WiredVariable) : Boolean
      {
         return param1.canReadCreationTime || param1.canReadLastUpdateTime;
      }
      
      override public function get code() : int
      {
         return _SafeCls_6492.VARIABLE_AGE;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(_SafeStr_3682);
         _loc1_.push(_SafeStr_9094.selected);
         _loc1_.push(_SafeStr_7349.selected);
         Util.pushIntAsLong(_loc1_,_SafeStr_8760.value);
         _loc1_.push(_SafeStr_8931.selectedId);
         return _loc1_;
      }
      
      override public function readVariableIdsFromForm() : Array
      {
         return [_picker.finalizeSelection];
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         var _loc3_:Array = param1.intParams;
         var _loc5_:String = param1.variableIds[0];
         _SafeStr_3682 = _loc3_[0];
         _picker.init(param1.wiredContext.roomVariablesList,_loc5_,_SafeStr_3682);
         var _loc2_:int = int(_loc3_[1]);
         var _loc6_:int = int(_loc3_[2]);
         var _loc7_:int = int(_loc3_[4]);
         var _loc4_:int = int(_loc3_[5]);
         _SafeStr_9094.selected = _loc2_;
         _SafeStr_7349.selected = _loc6_;
         _SafeStr_8760.value = _loc7_;
         _SafeStr_8931.selectedId = _loc4_;
         updateAgeOptions(_picker.selected);
      }
      
      override public function onEditInitialized() : void
      {
         _section1.getSourceTypeSelector().select(_SafeStr_3682);
      }
      
      private function updateAgeOptions(param1:WiredVariable) : void
      {
         _SafeStr_7349.setOptionDisabled(0,false);
         _SafeStr_7349.setOptionDisabled(1,false);
         if(param1 == null)
         {
            return;
         }
         if(!param1.canReadCreationTime)
         {
            _SafeStr_7349.setOptionDisabled(0,true);
            _SafeStr_7349.selected = 1;
         }
         else if(!param1.canReadLastUpdateTime)
         {
            _SafeStr_7349.setOptionDisabled(1,true);
            _SafeStr_7349.selected = 0;
         }
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         var _loc6_:SourceTypeSelectorParam = new SourceTypeSelectorParam(mergedSourceOptions(0),createSourceTypeListener(0));
         _picker = param1.createVariablePicker(variableSelectionFilter,updateAgeOptions);
         var _loc4_:SectionParam = new SectionParam(_loc6_);
         _section1 = param1.createSection(l("variables.variable_selection"),_picker,_loc4_);
         _SafeStr_7349 = param1.createRadioGroup([new RadioButtonParam(0,l("variables.compare_value.0")),new RadioButtonParam(1,l("variables.compare_value.1"))]);
         var _loc8_:SectionPreset = param1.createSection(l("variables.compare_value"),_SafeStr_7349);
         _SafeStr_9094 = param1.createRadioGroup([new RadioButtonParam(0,l("comparison.0")),new RadioButtonParam(2,l("comparison.2"))]);
         var _loc9_:SectionPreset = param1.createSection(l("comparison_selection"),_SafeStr_9094);
         _SafeStr_8760 = param1.createNamedNumberInput(new NumberInputParam(0,-2147483648,2147483647),l("variables.duration"));
         _SafeStr_8931 = param1.createDropdown(new DropdownParam("",Vector.<ExpandableDropdownOption>([new ExpandableDropdownOption(0,l("variables.duration.0")),new ExpandableDropdownOption(1,l("variables.duration.1")),new ExpandableDropdownOption(2,l("variables.duration.2")),new ExpandableDropdownOption(3,l("variables.duration.3")),new ExpandableDropdownOption(4,l("variables.duration.4")),new ExpandableDropdownOption(5,l("variables.duration.5")),new ExpandableDropdownOption(6,l("variables.duration.6")),new ExpandableDropdownOption(7,l("variables.duration.7"))])));
         var _loc5_:SpacingPreset = param1.createSpacing(false,5);
         var _loc7_:SimpleListViewPreset = param1.createSimpleListView(false,[_SafeStr_8760,_loc5_,_SafeStr_8931],true);
         var _loc10_:SectionPreset = param1.createSection(l("variables.time_selection"),_loc7_);
         param3.addElements(_section1,_loc8_,_loc9_,_loc10_);
      }
      
      override public function hasCustomTypePicker(param1:int) : Boolean
      {
         return true;
      }
      
      override public function mergedSelectionTitle(param1:int) : String
      {
         return "wiredfurni.params.sources.merged.title.variables";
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
      
      override public function getMergedType(param1:int) : int
      {
         return _SafeStr_3682;
      }
      
      override public function getCustomSourcesForMergedType(param1:int) : Array
      {
         return [_SafeCls_6460.GLOBAL_SOURCE,_SafeCls_6460.CONTEXT_SOURCE];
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
 * @identifier _SafeCls_6403 = "_-Xf"
 * @identifier _SafeCls_6460 = "_-u1K"
 * @identifier _SafeCls_6492 = "_-32x"
 * @identifier _SafePkg_2064 = "_-BA"
 * @identifier _SafeStr_3682 = "_-Z1G"
 * @identifier _SafeStr_7349 = "_-L1P"
 * @identifier _SafeStr_8760 = "_-q6"
 * @identifier _SafeStr_8931 = "_-11B"
 * @identifier _SafeStr_9094 = "_-lX"
 */
