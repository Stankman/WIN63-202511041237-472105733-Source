package com.sulake.habbo.roomevents.wired_setup.actiontypes
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRadioButtonWindow;
   import com.sulake.core.window.components.ISelectorWindow;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   
   public class _SafeCls_6413 extends DefaultActionType
   {
      
      public function _SafeCls_6413()
      {
         super();
      }
      
      private static function getTeamRadio(param1:_SafeCls_5986, param2:int) : IRadioButtonWindow
      {
         return IRadioButtonWindow(param1.findChildByName("team_" + param2 + "_radio"));
      }
      
      private static function getTeamSelector(param1:_SafeCls_5986) : ISelectorWindow
      {
         return ISelectorWindow(param1.findChildByName("team_selector"));
      }
      
      private static function getTypeRadio(param1:_SafeCls_5986, param2:int) : IRadioButtonWindow
      {
         return IRadioButtonWindow(param1.findChildByName("type_" + param2 + "_radio"));
      }
      
      private static function getTypeSelector(param1:_SafeCls_5986) : ISelectorWindow
      {
         return ISelectorWindow(param1.findChildByName("type_selector"));
      }
      
      override public function get code() : int
      {
         return _SafeCls_6467.JOIN_TEAM;
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         var _loc2_:int = int(param1.intParams[0]);
         var _loc3_:int = int(param1.intParams[1]);
         getTeamSelector(cont).setSelected(getTeamRadio(cont,_loc2_));
         getTypeSelector(cont).setSelected(getTypeRadio(cont,_loc3_));
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(getTeamSelector(cont).getSelected().id);
         _loc1_.push(getTypeSelector(cont).getSelected().id);
         return _loc1_;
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
 * @identifier _SafeCls_6413 = "_-c1t"
 * @identifier _SafeCls_6467 = "_-GY"
 */
