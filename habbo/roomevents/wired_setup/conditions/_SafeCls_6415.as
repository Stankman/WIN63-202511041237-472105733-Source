package com.sulake.habbo.roomevents.wired_setup.conditions
{
   import _SafePkg_2064.WiredVariable;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.common._SafeCls_6460;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.SectionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.SourceTypeSelectorParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.VariablePickerPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_6415 extends DefaultConditionType
   {
      
      private var _picker:VariablePickerPreset;
      
      private var _section1:SectionPreset;
      
      private var _SafeStr_3682:int = 0;
      
      public function _SafeCls_6415()
      {
         super();
      }
      
      private static function variableSelectionFilter(param1:WiredVariable) : Boolean
      {
         return !param1.alwaysAvailable;
      }
      
      override public function get code() : int
      {
         return _SafeCls_6492._SafeStr_10197;
      }
      
      override public function get negativeCode() : int
      {
         return _SafeCls_6492.NOT_HAS_VARIABLE;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(_SafeStr_3682);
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
         _picker.init(param1.wiredContext.roomVariablesList,_loc2_,_SafeStr_3682);
      }
      
      override public function onEditInitialized() : void
      {
         _section1.getSourceTypeSelector().select(_SafeStr_3682);
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         var _loc5_:SourceTypeSelectorParam = new SourceTypeSelectorParam(mergedSourceOptions(0),createSourceTypeListener(0));
         _picker = param1.createVariablePicker(variableSelectionFilter);
         var _loc4_:SectionParam = new SectionParam(_loc5_);
         _section1 = param1.createSection(loc("wiredfurni.params.variables.variable_selection"),_picker,_loc4_);
         param3.addElements(_section1);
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
      
      override public function hasCustomTypePicker(param1:int) : Boolean
      {
         return true;
      }
      
      override public function getCustomSourcesForMergedType(param1:int) : Array
      {
         return [_SafeCls_6460.CONTEXT_SOURCE];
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
 * @identifier _SafeCls_6415 = "_-6n"
 * @identifier _SafeCls_6460 = "_-u1K"
 * @identifier _SafeCls_6492 = "_-32x"
 * @identifier _SafePkg_2064 = "_-BA"
 * @identifier _SafeStr_3682 = "_-Z1G"
 * @identifier _SafeStr_10197 = "_-T13"
 */
