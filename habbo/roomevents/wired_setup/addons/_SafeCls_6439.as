package com.sulake.habbo.roomevents.wired_setup.addons
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.common.SliderWindowController;
   import com.sulake.habbo.roomevents.wired_setup.triggerconfs._SafeCls_6394;
   import flash.events.Event;
   
   public class _SafeCls_6439 extends DefaultAddonType
   {
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _cont:_SafeCls_5986;
      
      private var _SafeStr_8598:SliderWindowController;
      
      private var _SafeStr_8479:SliderWindowController;
      
      public function _SafeCls_6439()
      {
         super();
      }
      
      override public function get code() : int
      {
         return _SafeCls_6474._SafeStr_10253;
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
         _SafeStr_8598 = new SliderWindowController(param3,getExecutionsSlider(),param3.assets,1,100,1);
         _SafeStr_8598.setValue(100);
         _SafeStr_8598.addEventListener("change",onExecutionsChange);
         _SafeStr_8479 = new SliderWindowController(param3,getTimeWindowSlider(),param3.assets,1,20,1);
         _SafeStr_8479.setValue(1);
         _SafeStr_8479.addEventListener("change",onTimeWindowChange);
      }
      
      private function getExecutionsSlider() : _SafeCls_5986
      {
         return _cont.findChildByName("execution_slider_cont") as _SafeCls_5986;
      }
      
      private function getTimeWindowSlider() : _SafeCls_5986
      {
         return _cont.findChildByName("timewindow_slider_cont") as _SafeCls_5986;
      }
      
      private function onExecutionsChange(param1:Event) : void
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
               _roomEvents.localization.registerParameter("wiredfurni.params.setexecutions","amount","" + _loc3_);
            }
         }
      }
      
      private function onTimeWindowChange(param1:Event) : void
      {
         var _loc2_:SliderWindowController = null;
         var _loc5_:Number = NaN;
         var _loc3_:int = 0;
         var _loc4_:String = null;
         if(param1.type == "change")
         {
            _loc2_ = param1.target as SliderWindowController;
            if(_loc2_)
            {
               _loc3_ = _loc5_ = _loc2_.getValue();
               _loc4_ = _SafeCls_6394.getSecsFromPulses(_loc3_);
               _roomEvents.localization.registerParameter("wiredfurni.params.settimewindow","timewindow","" + _loc4_);
            }
         }
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         var _loc3_:int = int(param1.intParams[0]);
         var _loc2_:int = int(param1.intParams[1]);
         _SafeStr_8598.setValue(_loc3_);
         _SafeStr_8479.setValue(_loc2_);
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(_SafeStr_8598.getValue());
         _loc1_.push(_SafeStr_8479.getValue());
         return _loc1_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6394 = "_-R1e"
 * @identifier _SafeCls_6439 = "_-a1J"
 * @identifier _SafeCls_6474 = "_-wj"
 * @identifier _SafeStr_8479 = "_-C2s"
 * @identifier _SafeStr_8598 = "_-82k"
 * @identifier _SafeStr_10253 = "_-Mn"
 */
