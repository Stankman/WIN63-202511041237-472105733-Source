package com.sulake.habbo.roomevents.wired_setup.actiontypes
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_6343 extends DefaultActionType
   {
      
      private var _SafeStr_9310:RadioGroupPreset;
      
      public function _SafeCls_6343()
      {
         super();
      }
      
      override public function get code() : int
      {
         return _SafeCls_6467.TOGGLE_FURNI_STATE;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         var _loc4_:Array = [new RadioButtonParam(0,loc("wiredfurni.params.toggletype.0")),new RadioButtonParam(1,loc("wiredfurni.params.toggletype.1"))];
         var _loc5_:RadioGroupPreset = param1.createRadioGroup(_loc4_);
         var _loc6_:SectionPreset = param1.createSection(loc("wiredfurni.params.toggletype_selection"),_loc5_);
         param3.addElements(_loc6_);
         _SafeStr_9310 = _loc5_;
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         _SafeStr_9310.selected = param1.intParams[0];
      }
      
      override public function readIntParamsFromForm() : Array
      {
         return [_SafeStr_9310.selected];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_6343 = "_-Vm"
 * @identifier _SafeCls_6467 = "_-GY"
 * @identifier _SafeStr_9310 = "_-N4"
 */
