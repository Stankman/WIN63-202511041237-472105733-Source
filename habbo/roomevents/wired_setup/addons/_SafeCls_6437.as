package com.sulake.habbo.roomevents.wired_setup.addons
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.common.SliderWindowController;
   import flash.events.Event;
   
   public class _SafeCls_6437 extends DefaultAddonType
   {
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _SafeStr_8373:SliderWindowController;
      
      private var _SafeStr_8640:SliderWindowController;
      
      public function _SafeCls_6437()
      {
         super();
      }
      
      private static function getInputPicks(param1:_SafeCls_5986) : _SafeCls_5986
      {
         return param1.findChildByName("slider_container_picks") as _SafeCls_5986;
      }
      
      private static function getInputSkips(param1:_SafeCls_5986) : _SafeCls_5986
      {
         return param1.findChildByName("slider_container_skips") as _SafeCls_5986;
      }
      
      override public function get code() : int
      {
         return _SafeCls_6474._SafeStr_10247;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(_SafeStr_8640.getValue());
         _loc1_.push(_SafeStr_8373.getValue());
         return _loc1_;
      }
      
      override public function onInit(param1:_SafeCls_5986, param2:_SafeCls_5986, param3:HabboUserDefinedRoomEvents) : void
      {
         super.onInit(param1,param2,param3);
         _roomEvents = param3;
         _SafeStr_8373 = new SliderWindowController(param3,getInputPicks(param1),param3.assets,1,50,1);
         _SafeStr_8373.setValue(0);
         _SafeStr_8373.addEventListener("change",onSliderPicksChange);
         _SafeStr_8640 = new SliderWindowController(param3,getInputSkips(param1),param3.assets,0,50,1);
         _SafeStr_8640.setValue(0);
         _SafeStr_8640.addEventListener("change",onSliderSkipsChange);
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         var _loc2_:int = int(param1.intParams[0]);
         var _loc3_:int = int(param1.intParams[1]);
         _SafeStr_8640.setValue(_loc2_);
         _SafeStr_8373.setValue(_loc3_);
      }
      
      private function onSliderPicksChange(param1:Event) : void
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
               _roomEvents.localization.registerParameter("wiredfurni.params.pickamount","picks","" + _loc3_);
            }
         }
      }
      
      private function onSliderSkipsChange(param1:Event) : void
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
               _roomEvents.localization.registerParameter("wiredfurni.params.skipactions","skips","" + _loc3_);
            }
         }
      }
      
      override public function get legacyInputMode() : Boolean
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
 * @identifier _SafeCls_6437 = "_-J27"
 * @identifier _SafeCls_6474 = "_-wj"
 * @identifier _SafeStr_8373 = "_-A1L"
 * @identifier _SafeStr_8640 = "_-BB"
 * @identifier _SafeStr_10247 = "_-Hv"
 */
