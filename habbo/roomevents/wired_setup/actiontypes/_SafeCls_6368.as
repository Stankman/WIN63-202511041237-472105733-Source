package com.sulake.habbo.roomevents.wired_setup.actiontypes
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRadioButtonWindow;
   import com.sulake.core.window.components.ISelectorWindow;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   
   public class _SafeCls_6368 extends DefaultActionType
   {
      
      public function _SafeCls_6368()
      {
         super();
      }
      
      override public function get code() : int
      {
         return _SafeCls_6467.MOVE_FURNI;
      }
      
      override public function onInit(param1:_SafeCls_5986, param2:_SafeCls_5986, param3:HabboUserDefinedRoomEvents) : void
      {
         super.onInit(param1,param2,param3);
         param3.refreshButton(param1,"move_0",true,null,0);
         param3.refreshButton(param1,"move_2",true,null,0);
         param3.refreshButton(param1,"move_4",true,null,0);
         param3.refreshButton(param1,"move_6",true,null,0);
         param3.refreshButton(param1,"move_diag",true,null,0);
         param3.refreshButton(param1,"move_rnd",true,null,0);
         param3.refreshButton(param1,"move_vrt",true,null,0);
         param3.refreshButton(param1,"rotate_ccw",true,null,0);
         param3.refreshButton(param1,"rotate_cw",true,null,0);
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         var _loc2_:int = int(param1.intParams[0]);
         var _loc3_:int = int(param1.intParams[1]);
         getMoveSelector(cont).setSelected(getMoveRadio(cont,_loc2_));
         getRotateSelector(cont).setSelected(getRotateRadio(cont,_loc3_));
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         var _loc3_:int = int(getMoveSelector(cont).getSelected().id);
         var _loc2_:int = int(getRotateSelector(cont).getSelected().id);
         _loc1_.push(_loc3_);
         _loc1_.push(_loc2_);
         return _loc1_;
      }
      
      override public function get legacyInputMode() : Boolean
      {
         return true;
      }
      
      private function getMoveRadio(param1:_SafeCls_5986, param2:int) : IRadioButtonWindow
      {
         return IRadioButtonWindow(param1.findChildByName("move_" + param2 + "_radio"));
      }
      
      private function getRotateRadio(param1:_SafeCls_5986, param2:int) : IRadioButtonWindow
      {
         return IRadioButtonWindow(param1.findChildByName("rotate_" + param2 + "_radio"));
      }
      
      private function getMoveSelector(param1:_SafeCls_5986) : ISelectorWindow
      {
         return ISelectorWindow(param1.findChildByName("move_selector"));
      }
      
      private function getRotateSelector(param1:_SafeCls_5986) : ISelectorWindow
      {
         return ISelectorWindow(param1.findChildByName("rotate_selector"));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6368 = "_-bs"
 * @identifier _SafeCls_6467 = "_-GY"
 */
