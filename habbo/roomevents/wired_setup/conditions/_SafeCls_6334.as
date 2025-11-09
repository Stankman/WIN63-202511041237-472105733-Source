package com.sulake.habbo.roomevents.wired_setup.conditions
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRadioButtonWindow;
   import com.sulake.core.window.components.ISelectorWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.common.SliderWindowController;
   import flash.events.Event;
   
   public class _SafeCls_6334 extends DefaultConditionType
   {
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _cont:_SafeCls_5986;
      
      private var _SafeStr_8054:SliderWindowController;
      
      public function _SafeCls_6334()
      {
         super();
      }
      
      override public function get code() : int
      {
         return _SafeCls_6492.FURNI_HAS_ALTITUDE;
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
         _SafeStr_8054 = new SliderWindowController(param3,getAltitudeContainer(),param3.assets,0,8000,1);
         _SafeStr_8054.setValue(0);
         _SafeStr_8054.addEventListener("change",onAltitudeChange);
         getAltitudeInput().text = "0.00";
         getAltitudeInput().addEventListener("WE_CHANGE",onAltitudeTextFieldChange);
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         var _loc2_:Number = Number(param1.intParams[0]);
         var _loc3_:int = int(param1.intParams[1]);
         _SafeStr_8054.setValue(_loc2_);
         getAltitudeInput().text = (_loc2_ / 100).toFixed(2);
         getComparisonSelector().setSelected(getComparisonRadio(_loc3_));
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(int(_SafeStr_8054.getValue()));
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
      
      private function getAltitudeInput() : ITextFieldWindow
      {
         return ITextFieldWindow(_cont.findChildByName("altitude_input"));
      }
      
      private function getAltitudeValueFromInput() : int
      {
         var _loc1_:String = getAltitudeInput().text;
         if(isNaN(Number(_loc1_)))
         {
            return -1;
         }
         return Math.round(Number(_loc1_) * 100);
      }
      
      private function getAltitudeContainer() : _SafeCls_5986
      {
         return _cont.findChildByName("altitude_slider_cont") as _SafeCls_5986;
      }
      
      private function onAltitudeTextFieldChange(param1:_SafeCls_5966) : void
      {
         var _loc2_:int = getAltitudeValueFromInput();
         if(_loc2_ != -1)
         {
            _SafeStr_8054.setValue(_loc2_,true,false);
         }
      }
      
      private function onAltitudeChange(param1:Event) : void
      {
         var _loc2_:SliderWindowController = null;
         var _loc4_:Number = NaN;
         var _loc3_:String = null;
         if(param1.type == "change")
         {
            _loc2_ = param1.target as SliderWindowController;
            if(_loc2_)
            {
               _loc4_ = _loc2_.getValue() / 100;
               _loc3_ = _loc4_.toFixed(2);
               getAltitudeInput().text = _loc3_;
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6334 = "_-T18"
 * @identifier _SafeCls_6492 = "_-32x"
 * @identifier _SafeStr_8054 = "_-52N"
 */
