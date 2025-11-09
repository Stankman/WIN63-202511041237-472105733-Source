package com.sulake.habbo.roomevents.wired_setup.conditions
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRadioButtonWindow;
   import com.sulake.core.window.components.ISelectorWindow;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.common.SliderWindowController;
   import flash.events.Event;
   
   public class _SafeCls_6353 extends DefaultConditionType
   {
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _SafeStr_7515:SliderWindowController;
      
      public function _SafeCls_6353()
      {
         super();
      }
      
      override public function get code() : int
      {
         return _SafeCls_6492.STUFFS_IN_FORMATION;
      }
      
      override public function get negativeCode() : int
      {
         return _SafeCls_6492.NOT_STUFFS_IN_FORMATION;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(int(_SafeStr_7515.getValue()));
         _loc1_.push(getFormationSelector(cont).getSelected().id);
         return _loc1_;
      }
      
      override public function onInit(param1:_SafeCls_5986, param2:_SafeCls_5986, param3:HabboUserDefinedRoomEvents) : void
      {
         super.onInit(param1,param2,param3);
         _roomEvents = param3;
         _SafeStr_7515 = new SliderWindowController(param3,getInput(param1),param3.assets,2,10,1);
         _SafeStr_7515.setValue(3);
         _SafeStr_7515.addEventListener("change",onSliderChange);
         param3.refreshButton(param1,"move_diag",true,null,0);
         param3.refreshButton(param1,"move_vrt",true,null,0);
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         _SafeStr_7515.setValue(param1.intParams[0]);
         var _loc2_:int = int(param1.intParams[1]);
         getFormationSelector(cont).setSelected(getFormationRadio(cont,_loc2_));
      }
      
      override public function get legacyInputMode() : Boolean
      {
         return true;
      }
      
      private function getInput(param1:_SafeCls_5986) : _SafeCls_5986
      {
         return param1.findChildByName("slider_container") as _SafeCls_5986;
      }
      
      private function onSliderChange(param1:Event) : void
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
               _roomEvents.localization.registerParameter("wiredfurni.params.requiredformationsize","furnis","" + _loc3_);
            }
         }
      }
      
      private function getFormationRadio(param1:_SafeCls_5986, param2:int) : IRadioButtonWindow
      {
         return IRadioButtonWindow(param1.findChildByName("formation_" + param2 + "_radio"));
      }
      
      private function getFormationSelector(param1:_SafeCls_5986) : ISelectorWindow
      {
         return ISelectorWindow(param1.findChildByName("formation_selector"));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6353 = "_-K16"
 * @identifier _SafeCls_6492 = "_-32x"
 * @identifier _SafeStr_7515 = "_-C5"
 */
