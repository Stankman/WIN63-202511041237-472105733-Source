package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections
{
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.common.slider_converter._SafeCls_6364;
   import com.sulake.habbo.roomevents.wired_setup.common.slider_converter._SafeCls_6362;
   import com.sulake.habbo.roomevents.wired_setup.common.slider_converter._SafeCls_6290;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.NumberInputParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.SectionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.NumberInputPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SliderPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   import flash.events.Event;
   
   public class SliderSection extends AbstractSectionPreset
   {
      
      public static const CONVERTER_ECHO:_SafeCls_6290 = new _SafeCls_6362();
      
      public static const CONVERTER_PULSES:_SafeCls_6290 = new _SafeCls_6364();
      
      private var _sliderPreset:SliderPreset;
      
      private var _SafeStr_8981:_SafeCls_6290;
      
      private var _localizationKey:String;
      
      private var _SafeStr_9816:String;
      
      private var _SafeStr_7405:NumberInputPreset;
      
      private var _ignoreListeners:Boolean;
      
      public function SliderSection(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:String, param5:String, param6:_SafeCls_6290, param7:Number = 0, param8:Number = 1, param9:Number = 0, param10:Boolean = true)
      {
         super(param1,param2,param3);
         _SafeStr_8981 = param6;
         _localizationKey = param4;
         _SafeStr_9816 = param5;
         _sliderPreset = param2.createSliderPreset(param7,param8,param9);
         var _loc11_:SectionParam = null;
         if(param10)
         {
            _SafeStr_7405 = param2.createNumberInput(new NumberInputParam(0,param7,param8,40,param6.precision,param6.endsWithFive));
            _SafeStr_7405.onValueChange = onTextValueChange;
            _loc11_ = new SectionParam(null,0,_SafeStr_7405);
         }
         initializeSection(param1.localization.getLocalization(param4),_sliderPreset,_loc11_);
         if(!param10)
         {
            updateName();
         }
         _sliderPreset.addEventListener("change",onSliderChange);
      }
      
      private function onTextValueChange(param1:int) : void
      {
         if(_ignoreListeners)
         {
            return;
         }
         _ignoreListeners = true;
         _sliderPreset.value = param1;
         _ignoreListeners = false;
      }
      
      private function onSliderChange(param1:Event) : void
      {
         if(_ignoreListeners)
         {
            return;
         }
         if(_SafeStr_7405 != null)
         {
            _ignoreListeners = true;
            _SafeStr_7405.value = _sliderPreset.value;
            _ignoreListeners = false;
         }
         else
         {
            updateName();
         }
      }
      
      private function updateName() : void
      {
         _SafeStr_7168.titleText = localizations.getLocalizationWithParams(_localizationKey,"",_SafeStr_9816,_SafeStr_8981.toString(value));
      }
      
      public function get value() : int
      {
         return _sliderPreset.value;
      }
      
      public function set value(param1:int) : void
      {
         _ignoreListeners = true;
         _sliderPreset.value = param1;
         if(_SafeStr_7405 != null)
         {
            _SafeStr_7405.value = param1;
         }
         updateName();
         _ignoreListeners = false;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         super.dispose();
         _sliderPreset = null;
         _SafeStr_8981 = null;
         _SafeStr_7405 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6290 = "_-gX"
 * @identifier _SafeCls_6362 = "_-U1c"
 * @identifier _SafeCls_6364 = "_-E1u"
 * @identifier _SafeStr_7168 = "_-MB"
 * @identifier _SafeStr_7405 = "_-91m"
 * @identifier _SafeStr_8981 = "_-51d"
 * @identifier _SafeStr_9816 = "_-11W"
 */
