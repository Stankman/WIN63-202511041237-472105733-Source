package com.sulake.habbo.roomevents.wired_setup.actiontypes
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRadioButtonWindow;
   import com.sulake.core.window.components.ISelectorWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.common.SliderWindowController;
   import flash.events.Event;
   
   public class GiveScore extends DefaultActionType
   {
      
      private static var _SafeStr_10209:Number = 10;
      
      private static var _SafeStr_8637:Number = _SafeStr_10209 + 1;
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _SafeStr_7515:SliderWindowController;
      
      private var _SafeStr_8195:SliderWindowController;
      
      private var _cont:_SafeCls_5986;
      
      public function GiveScore()
      {
         super();
      }
      
      override public function get code() : int
      {
         return _SafeCls_6467.GIVE_SCORE;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(getScore());
         _loc1_.push(_SafeStr_8195.getValue() == _SafeStr_8637 ? 0 : _SafeStr_8195.getValue());
         return _loc1_;
      }
      
      override public function onInit(param1:_SafeCls_5986, param2:_SafeCls_5986, param3:HabboUserDefinedRoomEvents) : void
      {
         super.onInit(param1,param2,param3);
         _roomEvents = param3;
         _cont = param1;
         getTypeSelector().setSelected(getTypeRadio(0));
         _SafeStr_7515 = new SliderWindowController(param3,getInput(),param3.assets,1,1000,1);
         _SafeStr_7515.addEventListener("change",onSliderChange);
         _SafeStr_7515.setValue(1);
         getTypeRadio(0).addEventListener("WE_SELECT",onTypeChange);
         getTypeRadio(1).addEventListener("WE_SELECT",onTypeChange);
         _SafeStr_8195 = new SliderWindowController(param3,getCounterInput(),param3.assets,1,_SafeStr_8637,1);
         _SafeStr_8195.addEventListener("change",onCounterSliderChange);
         _SafeStr_8195.setValue(1);
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         var _loc2_:int = int(param1.intParams[0]);
         var _loc3_:int = int(param1.intParams[1]);
         var _loc4_:int = 0;
         if(_loc2_ < 0)
         {
            _loc2_ = -_loc2_;
            _loc4_ = 1;
         }
         getTypeSelector().setSelected(getTypeRadio(_loc4_));
         _SafeStr_7515.setValue(_loc2_);
         _SafeStr_8195.setValue(_loc3_ == 0 ? _SafeStr_8637 : _loc3_);
      }
      
      override public function get legacyInputMode() : Boolean
      {
         return true;
      }
      
      private function getInput() : _SafeCls_5986
      {
         return _cont.findChildByName("slider_container") as _SafeCls_5986;
      }
      
      private function getCounterInput() : _SafeCls_5986
      {
         return _cont.findChildByName("counter_slider_container") as _SafeCls_5986;
      }
      
      private function onSliderChange(param1:Event) : void
      {
         var _loc2_:SliderWindowController = null;
         if(param1.type == "change")
         {
            _loc2_ = param1.target as SliderWindowController;
            if(_loc2_)
            {
               updateSliderText();
            }
         }
      }
      
      private function onTypeChange(param1:_SafeCls_5966) : void
      {
         updateSliderText();
      }
      
      private function updateSliderText() : void
      {
         var _loc1_:int = getScore();
         _roomEvents.localization.registerParameter("wiredfurni.params.setpoints","points","" + _loc1_);
      }
      
      private function getScore() : int
      {
         var _loc1_:int = _SafeStr_7515.getValue();
         if(getTypeSelector().getSelected().id == 1)
         {
            _loc1_ = -_loc1_;
         }
         return _loc1_;
      }
      
      private function onCounterSliderChange(param1:Event) : void
      {
         var _loc2_:SliderWindowController = null;
         var _loc3_:Number = NaN;
         var _loc4_:String = null;
         if(param1.type == "change")
         {
            _loc2_ = param1.target as SliderWindowController;
            if(_loc2_)
            {
               _loc3_ = _loc2_.getValue();
               _loc4_ = int(_loc3_) == _SafeStr_8637 ? "∞" : "" + int(_loc3_);
               _roomEvents.localization.registerParameter("wiredfurni.params.settimesingame","times",_loc4_);
            }
         }
      }
      
      private function getTypeRadio(param1:int) : IRadioButtonWindow
      {
         return IRadioButtonWindow(_cont.findChildByName("type_" + param1 + "_radio"));
      }
      
      private function getTypeSelector() : ISelectorWindow
      {
         return ISelectorWindow(_cont.findChildByName("type_selector"));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6467 = "_-GY"
 * @identifier _SafeStr_7515 = "_-C5"
 * @identifier _SafeStr_8195 = "_-vv"
 * @identifier _SafeStr_8637 = "_-L2u"
 * @identifier _SafeStr_10209 = "_-H9"
 */
