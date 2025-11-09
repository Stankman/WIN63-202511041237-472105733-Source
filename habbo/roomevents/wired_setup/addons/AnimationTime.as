package com.sulake.habbo.roomevents.wired_setup.addons
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.common.SliderWindowController;
   import flash.events.Event;
   
   public class AnimationTime extends DefaultAddonType
   {
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _SafeStr_7515:SliderWindowController;
      
      public function AnimationTime()
      {
         super();
      }
      
      private static function getInput(param1:_SafeCls_5986) : _SafeCls_5986
      {
         return param1.findChildByName("slider_container") as _SafeCls_5986;
      }
      
      override public function get code() : int
      {
         return _SafeCls_6474.ANIMATION_TIME;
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
         _SafeStr_7515 = new SliderWindowController(param3,getInput(param1),param3.assets,50,2000,50);
         _SafeStr_7515.setValue(500);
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
               _loc3_ = (int(_loc4_)) + "";
               _roomEvents.localization.registerParameter("wiredfurni.params.setanimationtime","ms",_loc3_);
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
 * @identifier _SafeCls_6474 = "_-wj"
 * @identifier _SafeStr_7515 = "_-C5"
 */
