package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections
{
   import _SafePkg_2064.WiredVariable;
   import _SafePkg_2089._SafeCls_2125;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.inputsources.WiredInputSourcePicker;
   import com.sulake.habbo.roomevents.wired_setup.inputsources._SafeCls_6191;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.NumberInputParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.SourceTypeSelectorParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.NumberInputPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SourceTypeSelectorPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.VariablePickerPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class ValueOrVariableSection extends AbstractSectionPreset implements _SafeCls_6191
   {
      
      private var _SafeStr_7904:RadioGroupPreset;
      
      private var _SafeStr_7405:NumberInputPreset;
      
      private var _picker:VariablePickerPreset;
      
      private var _sourcePreset:SourceTypeSelectorPreset;
      
      private var _SafeStr_9303:int;
      
      private var _SafeStr_3682:int;
      
      public function ValueOrVariableSection(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:int, param5:Array, param6:String, param7:int, param8:int)
      {
         super(param1,param2,param3);
         _SafeStr_9303 = param4;
         _SafeStr_7405 = param2.createNumberInput(new NumberInputParam(0,param7,param8,45,0,false,true));
         _sourcePreset = param2.createSourceTypeSelector(new SourceTypeSelectorParam(param5,this));
         _picker = param2.createVariablePicker(variableSelectionFilter);
         _SafeStr_7904 = param2.createRadioGroup([new RadioButtonParam(0,l("variables.reference_value.set_value"),_SafeStr_7405),new RadioButtonParam(1,l("variables.reference_value.from_variable"),_sourcePreset.alignRight(),_picker)],onChangeRadioOption);
         initializeSection(param6,_SafeStr_7904);
      }
      
      private static function variableSelectionFilter(param1:WiredVariable) : Boolean
      {
         return param1.hasValue;
      }
      
      public function init(param1:_SafeCls_2125, param2:String, param3:int, param4:int, param5:int) : void
      {
         _picker.init(param1,param2,param3);
         _SafeStr_3682 = param3;
         _SafeStr_7904.selected = param4;
         _SafeStr_7405.value = param5;
      }
      
      public function onEditInitialized() : void
      {
         _sourcePreset.select(_SafeStr_3682);
      }
      
      public function set target(param1:int) : void
      {
         _SafeStr_3682 = param1;
         _picker.variableTarget = _SafeStr_3682;
      }
      
      public function get target() : int
      {
         return _SafeStr_3682;
      }
      
      public function get option() : int
      {
         return _SafeStr_7904.selected;
      }
      
      public function get numberValue() : int
      {
         return _SafeStr_7405.value;
      }
      
      public function get finalizeSelection() : String
      {
         return _picker.finalizeSelection;
      }
      
      private function onChangeRadioOption(param1:int) : void
      {
         _roomEvents.wiredCtrl.updateSourceContainer(WiredInputSourcePicker.MERGED_SOURCE,_SafeStr_9303);
      }
      
      public function isSourcePickingDisabled() : Boolean
      {
         return _SafeStr_7904.selected == 0;
      }
      
      public function set sourceType(param1:int) : void
      {
         _roomEvents.wiredCtrl.setMergedSourceType(_SafeStr_9303,param1);
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         super.dispose();
         _SafeStr_7904 = null;
         _SafeStr_7405 = null;
         _picker = null;
         _sourcePreset = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2125 = "_-fl"
 * @identifier _SafeCls_6191 = "_-vK"
 * @identifier _SafePkg_2064 = "_-BA"
 * @identifier _SafePkg_2089 = "_-I1c"
 * @identifier _SafeStr_3682 = "_-Z1G"
 * @identifier _SafeStr_7405 = "_-91m"
 * @identifier _SafeStr_7904 = "_-11j"
 * @identifier _SafeStr_9303 = "_-H1h"
 */
