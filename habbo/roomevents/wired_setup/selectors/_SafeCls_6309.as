package com.sulake.habbo.roomevents.wired_setup.selectors
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6016;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   
   public class _SafeCls_6309 extends DefaultSelectorType
   {
      
      private var _cont:_SafeCls_5986;
      
      public function _SafeCls_6309()
      {
         super();
      }
      
      private static function select(param1:_SafeCls_6016, param2:Boolean) : void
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
      
      override public function get code() : int
      {
         return SelectorCodes.FURNI_BY_TYPE;
      }
      
      override public function onInit(param1:_SafeCls_5986, param2:_SafeCls_5986, param3:HabboUserDefinedRoomEvents) : void
      {
         super.onInit(param1,param2,param3);
         _cont = param1;
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         select(getStateInput(),param1.getBoolean(0));
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(getStateInput().isSelected ? 1 : 0);
         return _loc1_;
      }
      
      override public function get legacyInputMode() : Boolean
      {
         return true;
      }
      
      private function getStateInput() : _SafeCls_6016
      {
         return _SafeCls_6016(_cont.findChildByName("state_checkbox"));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6016 = "_-U1v"
 * @identifier _SafeCls_6309 = "_-I15"
 */
