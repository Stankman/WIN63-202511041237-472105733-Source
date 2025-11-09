package com.sulake.habbo.roomevents.wired_setup.triggerconfs
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.common.SliderWindowController;
   import flash.events.Event;
   
   public class ClockReachTime extends DefaultTriggerConf
   {
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _SafeStr_8353:SliderWindowController;
      
      private var _SafeStr_8437:SliderWindowController;
      
      public function ClockReachTime()
      {
         super();
      }
      
      private static function getInputSeconds(param1:_SafeCls_5986) : _SafeCls_5986
      {
         return param1.findChildByName("slider_container_seconds") as _SafeCls_5986;
      }
      
      private static function getInputMinutes(param1:_SafeCls_5986) : _SafeCls_5986
      {
         return param1.findChildByName("slider_container_minutes") as _SafeCls_5986;
      }
      
      override public function get code() : int
      {
         return _SafeCls_6486.CLOCK_REACH_TIME;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         var _loc4_:Number = _SafeStr_8353.getValue();
         var _loc2_:int = Math.floor(_loc4_ / 2);
         var _loc3_:int = _loc4_ % 2;
         _loc1_.push(_loc2_);
         _loc1_.push(_SafeStr_8437.getValue());
         _loc1_.push(_loc3_);
         return _loc1_;
      }
      
      override public function onInit(param1:_SafeCls_5986, param2:_SafeCls_5986, param3:HabboUserDefinedRoomEvents) : void
      {
         super.onInit(param1,param2,param3);
         _roomEvents = param3;
         _SafeStr_8353 = new SliderWindowController(param3,getInputSeconds(param1),param3.assets,0,119,1);
         _SafeStr_8353.setValue(0);
         _SafeStr_8353.addEventListener("change",onSliderSecondsChange);
         _SafeStr_8437 = new SliderWindowController(param3,getInputMinutes(param1),param3.assets,0,99,1);
         _SafeStr_8437.setValue(0);
         _SafeStr_8437.addEventListener("change",onSliderMinutesChange);
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         var _loc2_:int = int(param1.intParams[0]);
         var _loc3_:int = int(param1.intParams[1]);
         var _loc4_:int = int(param1.intParams[2]);
         _SafeStr_8353.setValue(_loc2_ * 2 + _loc4_);
         _SafeStr_8437.setValue(_loc3_);
      }
      
      override public function get legacyInputMode() : Boolean
      {
         return true;
      }
      
      private function onSliderSecondsChange(param1:Event) : void
      {
         var _loc2_:SliderWindowController = null;
         var _loc5_:Number = NaN;
         var _loc4_:int = 0;
         var _loc3_:String = null;
         if(param1.type == "change")
         {
            _loc2_ = param1.target as SliderWindowController;
            if(_loc2_)
            {
               _loc4_ = _loc5_ = _loc2_.getValue();
               _loc3_ = _SafeCls_6394.getSecsFromPulses(_loc4_);
               _roomEvents.localization.registerParameter("wiredfurni.params.clock_seconds_elapsed","seconds","" + _loc3_);
            }
         }
      }
      
      private function onSliderMinutesChange(param1:Event) : void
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
               _roomEvents.localization.registerParameter("wiredfurni.params.clock_minutes_elapsed","minutes","" + _loc3_);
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
 * @identifier _SafeCls_6394 = "_-R1e"
 * @identifier _SafeCls_6486 = "_-2h"
 * @identifier _SafeStr_8353 = "_-M1n"
 * @identifier _SafeStr_8437 = "_-L1w"
 */
