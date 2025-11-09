package com.sulake.habbo.roomevents.wired_setup.conditions
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRadioButtonWindow;
   import com.sulake.core.window.components.ISelectorWindow;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.common.SliderWindowController;
   import com.sulake.habbo.roomevents.wired_setup.inputsources.WiredInputSourcePicker;
   import flash.events.Event;
   
   public class _SafeCls_6444 extends DefaultConditionType
   {
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _cont:_SafeCls_5986;
      
      private var _SafeStr_8536:SliderWindowController;
      
      private var _SafeStr_8343:Boolean;
      
      public function _SafeCls_6444()
      {
         super();
      }
      
      override public function get code() : int
      {
         return _SafeCls_6492.INPUT_SOURCE_QUANTITY;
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
         _SafeStr_8536 = new SliderWindowController(param3,getAmountContainer(),param3.assets,0,100,1);
         _SafeStr_8536.setValue(5);
         _SafeStr_8536.addEventListener("change",onAmountChange);
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         _SafeStr_8343 = param1.getBoolean(0);
         var _loc3_:int = int(param1.intParams[1]);
         var _loc2_:int = int(param1.intParams[2]);
         _SafeStr_8536.setValue(_loc3_);
         getComparisonSelector().setSelected(getComparisonRadio(_loc2_));
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(_SafeStr_8343 ? 1 : 0);
         _loc1_.push(_SafeStr_8536.getValue());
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
      
      private function getAmountContainer() : _SafeCls_5986
      {
         return _cont.findChildByName("amount_slider_cont") as _SafeCls_5986;
      }
      
      private function onAmountChange(param1:Event) : void
      {
         var _loc2_:SliderWindowController = null;
         var _loc4_:Number = NaN;
         var _loc3_:int = 0;
         if(param1.type == "change")
         {
            _loc2_ = param1.target as SliderWindowController;
            if(_loc2_)
            {
               _loc3_ = _loc4_ = _loc2_.getValue();
               _roomEvents.localization.registerParameter("wiredfurni.params.setamount","amount","" + _loc3_);
            }
         }
      }
      
      override public function mergedSelections() : Array
      {
         return [[0,0]];
      }
      
      override public function setMergedType(param1:int, param2:int) : void
      {
         _SafeStr_8343 = param2 == WiredInputSourcePicker.USER_SOURCE;
      }
      
      override public function getMergedType(param1:int) : int
      {
         return _SafeStr_8343 ? WiredInputSourcePicker.USER_SOURCE : WiredInputSourcePicker._SafeStr_6632;
      }
      
      override public function advancedAlwaysVisible() : Boolean
      {
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6444 = "_-D2V"
 * @identifier _SafeCls_6492 = "_-32x"
 * @identifier _SafeStr_6632 = "_-81Y"
 * @identifier _SafeStr_8343 = "_-le"
 * @identifier _SafeStr_8536 = "_-F1c"
 */
