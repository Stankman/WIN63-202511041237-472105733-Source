package com.sulake.habbo.roomevents.wired_setup.conditions
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRadioButtonWindow;
   import com.sulake.core.window.components.ISelectorWindow;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   
   public class _SafeCls_6402 extends DefaultConditionType
   {
      
      private var _cont:_SafeCls_5986;
      
      public function _SafeCls_6402()
      {
         super();
      }
      
      override public function get code() : int
      {
         return _SafeCls_6492.TEAM_IS_WINNING;
      }
      
      override public function get legacyInputMode() : Boolean
      {
         return true;
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         _cont = cont;
         var _loc3_:int = int(param1.intParams[0]);
         var _loc2_:int = int(param1.intParams[1]);
         getTeamSelector().setSelected(getTeamRadio(_loc3_));
         getPlacementSelector().setSelected(getPlacementRadio(_loc2_));
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(getTeamSelector().getSelected().id);
         _loc1_.push(getPlacementSelector().getSelected().id);
         return _loc1_;
      }
      
      private function getTeamRadio(param1:int) : IRadioButtonWindow
      {
         return IRadioButtonWindow(_cont.findChildByName("team_" + param1 + "_radio"));
      }
      
      private function getTeamSelector() : ISelectorWindow
      {
         return ISelectorWindow(_cont.findChildByName("team_selector"));
      }
      
      private function getPlacementRadio(param1:int) : IRadioButtonWindow
      {
         return IRadioButtonWindow(_cont.findChildByName("placement_" + param1 + "_radio"));
      }
      
      private function getPlacementSelector() : ISelectorWindow
      {
         return ISelectorWindow(_cont.findChildByName("placement_selector"));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6402 = "_-N2U"
 * @identifier _SafeCls_6492 = "_-32x"
 */
