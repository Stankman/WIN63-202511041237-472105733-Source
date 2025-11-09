package com.sulake.habbo.roomevents.wired_setup.triggerconfs
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.SliderSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_6394 extends DefaultTriggerConf
   {
      
      private var _SafeStr_7515:SliderSection;
      
      public function _SafeCls_6394()
      {
         super();
      }
      
      public static function getSecsFromPulses(param1:int) : String
      {
         var _loc2_:int = Math.floor(param1 / 2);
         if(param1 % 2 == 0)
         {
            return "" + _loc2_;
         }
         return _loc2_ + ".5";
      }
      
      override public function get code() : int
      {
         return _SafeCls_6486.TRIGGER_ONCE;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _SafeStr_7515 = param1.createSliderSection("wiredfurni.params.settime2","",SliderSection.CONVERTER_PULSES,1,1200,1);
         param3.addElements(_SafeStr_7515);
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         _SafeStr_7515.value = param1.getInt(0);
      }
      
      override public function readIntParamsFromForm() : Array
      {
         return [_SafeStr_7515.value];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_6394 = "_-R1e"
 * @identifier _SafeCls_6486 = "_-2h"
 * @identifier _SafeStr_7515 = "_-C5"
 */
