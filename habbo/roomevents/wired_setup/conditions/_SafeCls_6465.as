package com.sulake.habbo.roomevents.wired_setup.conditions
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRadioButtonWindow;
   import com.sulake.core.window.components.ISelectorWindow;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.common.SliderWindowController;
   import flash.events.Event;
   
   public class _SafeCls_6465 extends DefaultConditionType
   {
      
      private var _cont:_SafeCls_5986;
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _SafeStr_8362:SliderWindowController;
      
      public function _SafeCls_6465()
      {
         super();
      }
      
      override public function get code() : int
      {
         return _SafeCls_6492.USER_LEVEL;
      }
      
      override public function get legacyInputMode() : Boolean
      {
         return true;
      }
      
      override public function onInit(param1:_SafeCls_5986, param2:_SafeCls_5986, param3:HabboUserDefinedRoomEvents) : void
      {
         super.onInit(param1,param2,param3);
         _cont = param1;
         _roomEvents = param3;
         _SafeStr_8362 = new SliderWindowController(param3,getInputLevel(),param3.assets,1,30,1);
         _SafeStr_8362.setValue(0);
         _SafeStr_8362.addEventListener("change",onSliderLevelChange);
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         var _loc3_:int = int(param1.intParams[0]);
         _SafeStr_8362.setValue(_loc3_);
         var _loc2_:int = int(param1.intParams[1]);
         getComparisonSelector().setSelected(getComparisonRadio(_loc2_));
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(_SafeStr_8362.getValue());
         _loc1_.push(getComparisonSelector().getSelected().id);
         return _loc1_;
      }
      
      private function getComparisonRadio(param1:int) : IRadioButtonWindow
      {
         return IRadioButtonWindow(_cont.findChildByName("comp_" + param1 + "_radio"));
      }
      
      private function getComparisonSelector() : ISelectorWindow
      {
         return ISelectorWindow(_cont.findChildByName("comp_selector"));
      }
      
      private function getInputLevel() : _SafeCls_5986
      {
         return _cont.findChildByName("slider_container_level") as _SafeCls_5986;
      }
      
      private function onSliderLevelChange(param1:Event) : void
      {
         var _loc2_:SliderWindowController = null;
         var _loc3_:Number = NaN;
         if(param1.type == "change")
         {
            _loc2_ = param1.target as SliderWindowController;
            if(_loc2_)
            {
               _loc3_ = _loc2_.getValue();
               _roomEvents.localization.registerParameter("wiredfurni.params.level_selection","level","" + _loc3_);
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6465 = "_-J1l"
 * @identifier _SafeCls_6492 = "_-32x"
 * @identifier _SafeStr_8362 = "_-UN"
 */
