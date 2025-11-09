package com.sulake.habbo.roomevents.wired_setup.addons
{
   import _SafePkg_2064.WiredVariable;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.common._SafeCls_6460;
   import com.sulake.habbo.roomevents.wired_setup.common.advanced_dropdown.ExpandableDropdownOption;
   import com.sulake.habbo.roomevents.wired_setup.inputsources.WiredInputSourcePicker;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.DropdownParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.DropdownPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.VariablePickerPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.ValueOrVariableSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_6338 extends DefaultAddonType
   {
      
      private var _section1:SectionPreset;
      
      private var _SafeStr_8414:VariablePickerPreset;
      
      private var _section2:SectionPreset;
      
      private var _SafeStr_8581:DropdownPreset;
      
      private var _section3:ValueOrVariableSection;
      
      public function _SafeCls_6338()
      {
         super();
      }
      
      private static function variableSelectionFilter(param1:WiredVariable) : Boolean
      {
         return param1.hasValue || param1.canReadCreationTime || param1.canReadLastUpdateTime;
      }
      
      protected function get variableType() : int
      {
         return -1;
      }
      
      override public function get isFilter() : Boolean
      {
         return true;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(_section3.numberValue);
         _loc1_.push(_SafeStr_8581.selectedId);
         _loc1_.push(_section3.option);
         _loc1_.push(_section3.target);
         return _loc1_;
      }
      
      override public function readVariableIdsFromForm() : Array
      {
         return [_SafeStr_8414.finalizeSelection,_section3.finalizeSelection];
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         var _loc4_:Array = param1.intParams;
         var _loc7_:String = param1.variableIds[0];
         var _loc5_:String = param1.variableIds[1];
         var _loc3_:int = int(_loc4_[0]);
         var _loc2_:int = int(_loc4_[1]);
         var _loc8_:int = int(_loc4_[2]);
         var _loc6_:int = int(_loc4_[3]);
         _SafeStr_8414.init(param1.wiredContext.roomVariablesList,_loc7_,variableType);
         if(_loc8_ == 0)
         {
            _loc5_ = WiredVariable._SafeStr_3882;
         }
         else
         {
            _loc3_ = 1;
         }
         _section3.init(param1.wiredContext.roomVariablesList,_loc5_,_loc6_,_loc8_,_loc3_);
         initSortingDropdown(_SafeStr_8414.selected,_loc2_);
      }
      
      override public function onEditInitialized() : void
      {
         _section3.onEditInitialized();
      }
      
      private function initSortingDropdown(param1:WiredVariable, param2:int = -1) : void
      {
         if(param2 == -1)
         {
            param2 = _SafeStr_8581.selectedId;
         }
         var _loc4_:Vector.<ExpandableDropdownOption> = new Vector.<ExpandableDropdownOption>();
         if(param1 == null || param1.hasValue)
         {
            _loc4_.push(new ExpandableDropdownOption(0,l("variables.sort_by." + "0")));
            _loc4_.push(new ExpandableDropdownOption(1,l("variables.sort_by." + "1")));
         }
         if(param1 == null || param1.canReadCreationTime)
         {
            _loc4_.push(new ExpandableDropdownOption(2,l("variables.sort_by." + "2")));
            _loc4_.push(new ExpandableDropdownOption(3,l("variables.sort_by." + "3")));
         }
         if(param1 == null || param1.canReadLastUpdateTime)
         {
            _loc4_.push(new ExpandableDropdownOption(4,l("variables.sort_by." + "4")));
            _loc4_.push(new ExpandableDropdownOption(5,l("variables.sort_by." + "5")));
         }
         _SafeStr_8581.reinit(_loc4_,param2);
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _SafeStr_8414 = param1.createVariablePicker(variableSelectionFilter,initSortingDropdown);
         _section1 = param1.createSection(loc("wiredfurni.params.variables.variable_selection"),_SafeStr_8414);
         _SafeStr_8581 = param1.createDropdown(new DropdownParam(l("variables.sort_by.caption"),Vector.<ExpandableDropdownOption>([])));
         _section2 = param1.createSection(l("variables.sort_by"),_SafeStr_8581);
         _section3 = param1.createValueOrVariableSection(0,mergedSourceOptions(0),l("setfilter"),1,1000);
         param3.addElements(_section1,_section2,_section3);
      }
      
      override public function isInputSourceDisabled(param1:int, param2:int) : Boolean
      {
         if(param2 == WiredInputSourcePicker.MERGED_SOURCE)
         {
            return _section3.isSourcePickingDisabled();
         }
         return false;
      }
      
      override public function mergedSelectionTitle(param1:int) : String
      {
         return "wiredfurni.params.sources.merged.title.variables_reference";
      }
      
      override public function mergedSelections() : Array
      {
         return [[0,0]];
      }
      
      override public function setMergedType(param1:int, param2:int) : void
      {
         _section3.target = param2;
      }
      
      override public function getMergedType(param1:int) : int
      {
         return _section3.target;
      }
      
      override public function getCustomSourcesForMergedType(param1:int) : Array
      {
         return [_SafeCls_6460.GLOBAL_SOURCE,_SafeCls_6460.CONTEXT_SOURCE];
      }
      
      override public function hasCustomTypePicker(param1:int) : Boolean
      {
         return true;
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
 * @identifier _SafeCls_6338 = "_-O1Y"
 * @identifier _SafeCls_6460 = "_-u1K"
 * @identifier _SafePkg_2064 = "_-BA"
 * @identifier _SafeStr_3882 = "_-g1c"
 * @identifier _SafeStr_8414 = "_-vD"
 * @identifier _SafeStr_8581 = "_-N2p"
 */
