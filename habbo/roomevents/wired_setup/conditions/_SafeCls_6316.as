package com.sulake.habbo.roomevents.wired_setup.conditions
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.common.SliderWindowController;
   import flash.events.Event;
   
   public class _SafeCls_6316 extends DefaultConditionType
   {
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _SafeStr_8646:SliderWindowController;
      
      private var _SafeStr_8451:SliderWindowController;
      
      public function _SafeCls_6316()
      {
         super();
      }
      
      override public function get code() : int
      {
         return _SafeCls_6492.USER_COUNT_IN;
      }
      
      override public function get negativeCode() : int
      {
         return _SafeCls_6492.NOT_USER_COUNT_IN;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(_SafeStr_8646.getValue());
         _loc1_.push(_SafeStr_8451.getValue());
         return _loc1_;
      }
      
      override public function onInit(param1:_SafeCls_5986, param2:_SafeCls_5986, param3:HabboUserDefinedRoomEvents) : void
      {
         super.onInit(param1,param2,param3);
         _roomEvents = param3;
         _SafeStr_8646 = new SliderWindowController(param3,getMinInput(param1),param3.assets,0,125,1);
         _SafeStr_8646.addEventListener("change",onMinSliderChange);
         _SafeStr_8646.setValue(1);
         _SafeStr_8451 = new SliderWindowController(param3,getMaxInput(param1),param3.assets,0,125,1);
         _SafeStr_8451.addEventListener("change",onMaxSliderChange);
         _SafeStr_8451.setValue(50);
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         var _loc2_:int = int(param1.intParams[0]);
         var _loc3_:int = int(param1.intParams[1]);
         _SafeStr_8646.setValue(_loc2_);
         _SafeStr_8451.setValue(_loc3_);
      }
      
      override public function get legacyInputMode() : Boolean
      {
         return true;
      }
      
      private function getMinInput(param1:_SafeCls_5986) : _SafeCls_5986
      {
         return param1.findChildByName("min_slider_container") as _SafeCls_5986;
      }
      
      private function getMaxInput(param1:_SafeCls_5986) : _SafeCls_5986
      {
         return param1.findChildByName("max_slider_container") as _SafeCls_5986;
      }
      
      private function onMinSliderChange(param1:Event) : void
      {
         var _loc2_:SliderWindowController = null;
         var _loc3_:Number = NaN;
         var _loc4_:int = 0;
         if(param1.type == "change")
         {
            _loc2_ = param1.target as SliderWindowController;
            if(_loc2_)
            {
               _loc3_ = _loc2_.getValue();
               _loc4_ = _loc3_;
               _roomEvents.localization.registerParameter("wiredfurni.params.usercountmin","value","" + _loc4_);
            }
         }
      }
      
      private function onMaxSliderChange(param1:Event) : void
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
               _roomEvents.localization.registerParameter("wiredfurni.params.usercountmax","value","" + _loc3_);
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
 * @identifier _SafeCls_6316 = "_-B1a"
 * @identifier _SafeCls_6492 = "_-32x"
 * @identifier _SafeStr_8451 = "_-Vw"
 * @identifier _SafeStr_8646 = "_-Rp"
 */
