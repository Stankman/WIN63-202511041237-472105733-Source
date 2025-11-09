package com.sulake.habbo.roomevents.wired_setup.actiontypes
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRadioButtonWindow;
   import com.sulake.core.window.components.ISelectorWindow;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   
   public class _SafeCls_6401 extends DefaultActionType
   {
      
      public function _SafeCls_6401()
      {
         super();
      }
      
      override public function get code() : int
      {
         return _SafeCls_6467.MOVE_USER;
      }
      
      override public function onInit(param1:_SafeCls_5986, param2:_SafeCls_5986, param3:HabboUserDefinedRoomEvents) : void
      {
         super.onInit(param1,param2,param3);
         var _loc5_:_SafeCls_5986 = moveContainer;
         param3.refreshButton(_loc5_,"move_0",true,null,0);
         param3.refreshButton(_loc5_,"move_1",true,null,0);
         param3.refreshButton(_loc5_,"move_2",true,null,0);
         param3.refreshButton(_loc5_,"move_3",true,null,0);
         param3.refreshButton(_loc5_,"move_4",true,null,0);
         param3.refreshButton(_loc5_,"move_5",true,null,0);
         param3.refreshButton(_loc5_,"move_6",true,null,0);
         param3.refreshButton(_loc5_,"move_7",true,null,0);
         var _loc4_:_SafeCls_5986 = rotateContainer;
         param3.refreshButton(_loc4_,"move_0",true,null,0);
         param3.refreshButton(_loc4_,"move_1",true,null,0);
         param3.refreshButton(_loc4_,"move_2",true,null,0);
         param3.refreshButton(_loc4_,"move_3",true,null,0);
         param3.refreshButton(_loc4_,"move_4",true,null,0);
         param3.refreshButton(_loc4_,"move_5",true,null,0);
         param3.refreshButton(_loc4_,"move_6",true,null,0);
         param3.refreshButton(_loc4_,"move_7",true,null,0);
         param3.refreshButton(_loc4_,"rotate_ccw",true,null,0);
         param3.refreshButton(_loc4_,"rotate_cw",true,null,0);
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         var _loc2_:int = int(param1.intParams[0]);
         var _loc3_:int = int(param1.intParams[1]);
         moveSelector.setSelected(getMoveRadio(_loc2_));
         rotateSelector.setSelected(getRotateRadio(_loc3_));
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         var _loc3_:int = int(moveSelector.getSelected().id);
         var _loc2_:int = int(rotateSelector.getSelected().id);
         _loc1_.push(_loc3_);
         _loc1_.push(_loc2_);
         return _loc1_;
      }
      
      override public function get legacyInputMode() : Boolean
      {
         return true;
      }
      
      private function getMoveRadio(param1:int) : IRadioButtonWindow
      {
         return IRadioButtonWindow(cont.findChildByName("move_" + param1 + "_radio"));
      }
      
      private function getRotateRadio(param1:int) : IRadioButtonWindow
      {
         return IRadioButtonWindow(cont.findChildByName("rotate_" + param1 + "_radio"));
      }
      
      private function get moveSelector() : ISelectorWindow
      {
         return ISelectorWindow(cont.findChildByName("move_selector"));
      }
      
      private function get rotateSelector() : ISelectorWindow
      {
         return ISelectorWindow(cont.findChildByName("rotate_selector"));
      }
      
      private function get moveContainer() : _SafeCls_5986
      {
         return _SafeCls_5986(cont.findChildByName("move_container"));
      }
      
      private function get rotateContainer() : _SafeCls_5986
      {
         return _SafeCls_5986(cont.findChildByName("rotate_container"));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6401 = "_-M1q"
 * @identifier _SafeCls_6467 = "_-GY"
 */
