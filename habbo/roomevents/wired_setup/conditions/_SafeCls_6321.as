package com.sulake.habbo.roomevents.wired_setup.conditions
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6016;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   
   public class _SafeCls_6321 extends DefaultConditionType
   {
      
      public function _SafeCls_6321()
      {
         super();
      }
      
      override public function get code() : int
      {
         return _SafeCls_6492.STATES_MATCH;
      }
      
      override public function get negativeCode() : int
      {
         return _SafeCls_6492.NOT_STATES_MATCH;
      }
      
      override public function get hasStateSnapshot() : Boolean
      {
         return true;
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         select(getStateInput(cont),param1.getBoolean(0));
         select(getRotationInput(cont),param1.getBoolean(1));
         select(getLocationInput(cont),param1.getBoolean(2));
         select(getAltitudeInput(cont),param1.getBoolean(3));
      }
      
      private function select(param1:_SafeCls_6016, param2:Boolean) : void
      {
         if(param2)
         {
            param1.select();
         }
         else
         {
            param1.unselect();
         }
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(getIntState(getStateInput(cont)));
         _loc1_.push(getIntState(getRotationInput(cont)));
         _loc1_.push(getIntState(getLocationInput(cont)));
         _loc1_.push(getIntState(getAltitudeInput(cont)));
         return _loc1_;
      }
      
      override public function get legacyInputMode() : Boolean
      {
         return true;
      }
      
      private function getStateInput(param1:_SafeCls_5986) : _SafeCls_6016
      {
         return _SafeCls_6016(param1.findChildByName("include_state_checkbox"));
      }
      
      private function getRotationInput(param1:_SafeCls_5986) : _SafeCls_6016
      {
         return _SafeCls_6016(param1.findChildByName("include_rotation_checkbox"));
      }
      
      private function getLocationInput(param1:_SafeCls_5986) : _SafeCls_6016
      {
         return _SafeCls_6016(param1.findChildByName("include_location_checkbox"));
      }
      
      private function getAltitudeInput(param1:_SafeCls_5986) : _SafeCls_6016
      {
         return _SafeCls_6016(param1.findChildByName("include_altitude_checkbox"));
      }
      
      private function getIntState(param1:_SafeCls_6016) : int
      {
         return param1.isSelected ? 1 : 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6016 = "_-U1v"
 * @identifier _SafeCls_6321 = "_-12F"
 * @identifier _SafeCls_6492 = "_-32x"
 */
