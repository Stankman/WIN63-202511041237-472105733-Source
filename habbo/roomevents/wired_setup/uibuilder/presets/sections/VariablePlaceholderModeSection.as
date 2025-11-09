package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections
{
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioButtonPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class VariablePlaceholderModeSection extends AbstractSectionPreset
   {
      
      private var _SafeStr_2848:RadioGroupPreset;
      
      public function VariablePlaceholderModeSection(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:String)
      {
         super(param1,param2,param3);
         _SafeStr_2848 = param2.createRadioGroup([new RadioButtonParam(0,l("texts.variable_display_type.1")),new RadioButtonParam(1,l("texts.variable_display_type.2"),null,param2.createText(l("texts.variable_display_type.2.info")).halfBlend().noDisable())]);
         initializeSection(param4,_SafeStr_2848);
      }
      
      public function get isTextMode() : Boolean
      {
         return _SafeStr_2848.selected == 1;
      }
      
      public function set isTextMode(param1:Boolean) : void
      {
         _SafeStr_2848.selected = param1 ? 1 : 0;
      }
      
      public function _SafeStr_2484(param1:int) : RadioButtonPreset
      {
         return _SafeStr_2848._SafeStr_2484(param1);
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         super.dispose();
         _SafeStr_2848 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2484 = "get"
 * @identifier _SafeStr_2848 = "_-AP"
 */
