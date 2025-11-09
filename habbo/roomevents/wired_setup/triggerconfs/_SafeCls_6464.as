package com.sulake.habbo.roomevents.wired_setup.triggerconfs
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.common.SliderWindowController;
   import flash.events.Event;
   
   public class _SafeCls_6464 extends DefaultTriggerConf
   {
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _SafeStr_7515:SliderWindowController;
      
      public function _SafeCls_6464()
      {
         super();
      }
      
      private static function getInput(param1:_SafeCls_5986) : _SafeCls_5986
      {
         return param1.findChildByName("slider_container") as _SafeCls_5986;
      }
      
      override public function get code() : int
      {
         return _SafeCls_6486.PERIODIC_SHORT;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(_SafeStr_7515.getValue());
         return _loc1_;
      }
      
      override public function onInit(param1:_SafeCls_5986, param2:_SafeCls_5986, param3:HabboUserDefinedRoomEvents) : void
      {
         super.onInit(param1,param2,param3);
         _roomEvents = param3;
         _SafeStr_7515 = new SliderWindowController(param3,getInput(param1),param3.assets,1,10,1);
         _SafeStr_7515.setValue(1);
         _SafeStr_7515.addEventListener("change",onSliderChange);
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         var _loc2_:int = int(param1.intParams[0]);
         _SafeStr_7515.setValue(_loc2_);
      }
      
      override public function get legacyInputMode() : Boolean
      {
         return true;
      }
      
      protected function onSliderChange(param1:Event) : void
      {
         var _loc2_:SliderWindowController = null;
         var _loc4_:Number = NaN;
         var _loc3_:String = null;
         if(param1.type == "change")
         {
            _loc2_ = param1.target as SliderWindowController;
            if(_loc2_)
            {
               _loc4_ = _loc2_.getValue();
               _loc3_ = (int(_loc4_)) * 50 + "";
               _roomEvents.localization.registerParameter("wiredfurni.params.setshorttime","ms",_loc3_);
            }
         }
      }
      
      public function get slider() : SliderWindowController
      {
         return _SafeStr_7515;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6464 = "_-KV"
 * @identifier _SafeCls_6486 = "_-2h"
 * @identifier _SafeStr_7515 = "_-C5"
 */
