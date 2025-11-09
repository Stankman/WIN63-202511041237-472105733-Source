package com.sulake.habbo.roomevents.wired_setup.actiontypes
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.CheckboxOptionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.CheckboxGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_6453 extends DefaultActionType
   {
      
      private var _SafeStr_9249:CheckboxGroupPreset;
      
      public function _SafeCls_6453()
      {
         super();
      }
      
      override public function get code() : int
      {
         return _SafeCls_6467._SafeStr_10159;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         var _loc6_:Array = [new CheckboxOptionParam(loc("wiredfurni.params.teleport.options.0"))];
         var _loc4_:CheckboxGroupPreset = param1.createCheckboxGroup(_loc6_);
         var _loc5_:SectionPreset = param1.createSection(loc("wiredfurni.params.teleport.options"),_loc4_);
         param3.addElements(_loc5_);
         _SafeStr_9249 = _loc4_;
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         _SafeStr_9249._SafeStr_2484(0).selected = param1.getBoolean(0);
      }
      
      override public function readIntParamsFromForm() : Array
      {
         return [_SafeStr_9249._SafeStr_2484(0).selected ? 1 : 0];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_6453 = "_-tB"
 * @identifier _SafeCls_6467 = "_-GY"
 * @identifier _SafeStr_2484 = "get"
 * @identifier _SafeStr_9249 = "_-3V"
 * @identifier _SafeStr_10159 = "_-be"
 */
