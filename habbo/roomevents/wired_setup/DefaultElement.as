package com.sulake.habbo.roomevents.wired_setup
{
   import _SafePkg_162._SafeCls_766;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.common._SafeCls_6460;
   import com.sulake.habbo.roomevents.wired_setup.inputsources.WiredInputSourcePicker;
   import com.sulake.habbo.roomevents.wired_setup.inputsources._SafeCls_6191;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class DefaultElement implements _SafeCls_6156
   {
      
      public static var INPUTS_TYPE_NONE:int = 0;
      
      public static var INPUTS_TYPE_LEGACY_UI:int = 1;
      
      public static var INPUTS_TYPE_UI_BUILDER:int = 2;
      
      private var _cont:_SafeCls_5986;
      
      private var _advancedCont:_SafeCls_5986;
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _SafeStr_2186:Boolean = false;
      
      public function DefaultElement()
      {
         super();
      }
      
      public function get code() : int
      {
         return -1;
      }
      
      public function get negativeCode() : int
      {
         return -1;
      }
      
      public function get hasStateSnapshot() : Boolean
      {
         return false;
      }
      
      public function readIntParamsFromForm() : Array
      {
         return [];
      }
      
      public function readVariableIdsFromForm() : Array
      {
         return [];
      }
      
      public function readStringParamFromForm() : String
      {
         return "";
      }
      
      public function setRoomEvents(param1:HabboUserDefinedRoomEvents) : void
      {
         _roomEvents = param1;
      }
      
      public function onInit(param1:_SafeCls_5986, param2:_SafeCls_5986, param3:HabboUserDefinedRoomEvents) : void
      {
         _cont = param1;
         _advancedCont = param2;
         _roomEvents = param3;
         _SafeStr_2186 = true;
      }
      
      public function isInitialized() : Boolean
      {
         return _SafeStr_2186;
      }
      
      public function onEditStart(param1:_SafeCls_1978) : void
      {
      }
      
      public function onEditInitialized() : void
      {
      }
      
      public function onEditEnd() : void
      {
      }
      
      public function validate() : String
      {
         return null;
      }
      
      public function onGuildMemberships(param1:_SafeCls_766) : void
      {
      }
      
      public function furniSelectionTitle(param1:int) : String
      {
         return "wiredfurni.params.sources.furni.title";
      }
      
      public function userSelectionTitle(param1:int) : String
      {
         return "wiredfurni.params.sources.users.title";
      }
      
      public function get forceFurniSelection() : Boolean
      {
         return hasStateSnapshot;
      }
      
      public function mergedSelections() : Array
      {
         return [];
      }
      
      public function mergedSelectionTitle(param1:int) : String
      {
         return "wiredfurni.params.sources.merged.title";
      }
      
      public function setMergedType(param1:int, param2:int) : void
      {
      }
      
      public function getMergedType(param1:int) : int
      {
         return 0;
      }
      
      public function isInputSourceDisabled(param1:int, param2:int) : Boolean
      {
         return false;
      }
      
      public function getCustomSourcesForMergedType(param1:int) : Array
      {
         return [];
      }
      
      public function get forceHidePickFurniInstructions() : Boolean
      {
         return false;
      }
      
      public function advancedAlwaysVisible() : Boolean
      {
         return false;
      }
      
      public function get usingCustomAdvancedSettings() : Boolean
      {
         return false;
      }
      
      public function get requireConfirmation() : Object
      {
         return null;
      }
      
      public function get legacyInputMode() : Boolean
      {
         return false;
      }
      
      protected function get legacyAdvancedInputMode() : Boolean
      {
         return false;
      }
      
      public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
      }
      
      public function buildAdvancedInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
      }
      
      public function get inputMode() : int
      {
         if(legacyInputMode)
         {
            return INPUTS_TYPE_LEGACY_UI;
         }
         return INPUTS_TYPE_NONE;
      }
      
      public function get advancedInputMode() : int
      {
         if(legacyAdvancedInputMode)
         {
            return INPUTS_TYPE_LEGACY_UI;
         }
         return INPUTS_TYPE_NONE;
      }
      
      public function mergedSourceOptions(param1:int) : Array
      {
         var _loc3_:Array = [WiredInputSourcePicker._SafeStr_6632,WiredInputSourcePicker.USER_SOURCE];
         for each(var _loc2_ in getCustomSourcesForMergedType(param1))
         {
            if(!(!_roomEvents.getBoolean("wired.variables.context_visible") && _loc2_ == _SafeCls_6460.CONTEXT_SOURCE && getMergedType(param1) != _SafeCls_6460.CONTEXT_SOURCE))
            {
               _loc3_.push(_loc2_);
            }
         }
         return _loc3_;
      }
      
      public function hasCustomTypePicker(param1:int) : Boolean
      {
         return false;
      }
      
      protected function createSourceTypeListener(param1:int) : _SafeCls_6191
      {
         return new WrappedSourceTypeListener(this,param1);
      }
      
      protected function get cont() : _SafeCls_5986
      {
         return _cont;
      }
      
      protected function get advancedCont() : _SafeCls_5986
      {
         return _advancedCont;
      }
      
      public function get roomEvents() : HabboUserDefinedRoomEvents
      {
         return _roomEvents;
      }
      
      protected function get roomEventsCtrl() : _SafeCls_6035
      {
         return _roomEvents.wiredCtrl;
      }
      
      protected function loc(param1:String) : String
      {
         return _roomEvents.localization.getLocalization(param1,param1);
      }
      
      protected function l(param1:String) : String
      {
         return _roomEvents.localization.getLocalization("wiredfurni.params." + param1,param1);
      }
      
      public function get widthModifier() : Number
      {
         return 1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_766 = "_-J2e"
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6035 = "_-I22"
 * @identifier _SafeCls_6156 = "_-Sv"
 * @identifier _SafeCls_6191 = "_-vK"
 * @identifier _SafeCls_6460 = "_-u1K"
 * @identifier _SafePkg_162 = "_-529"
 * @identifier _SafeStr_2186 = "_-to"
 * @identifier _SafeStr_6632 = "_-81Y"
 */
