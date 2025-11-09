package com.sulake.habbo.roomevents.wired_setup.actiontypes
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6016;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   
   public class _SafeCls_6351 extends DefaultActionType
   {
      
      private var _advancedCont:_SafeCls_5986;
      
      public function _SafeCls_6351()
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
      
      private static function getIntState(param1:_SafeCls_6016) : int
      {
         return param1.isSelected ? 1 : 0;
      }
      
      override public function get code() : int
      {
         return _SafeCls_6467.SEND_SIGNAL;
      }
      
      override public function get negativeCode() : int
      {
         return _SafeCls_6467.NEG_SEND_SIGNAL;
      }
      
      override protected function get legacyAdvancedInputMode() : Boolean
      {
         return true;
      }
      
      override public function onInit(param1:_SafeCls_5986, param2:_SafeCls_5986, param3:HabboUserDefinedRoomEvents) : void
      {
         super.onInit(param1,param2,param3);
         _advancedCont = param2;
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         select(getSplitFurniCheckbox(),param1.getBoolean(0));
         select(getSplitUsersCheckbox(),param1.getBoolean(1));
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(getIntState(getSplitFurniCheckbox()));
         _loc1_.push(getIntState(getSplitUsersCheckbox()));
         return _loc1_;
      }
      
      private function getSplitFurniCheckbox() : _SafeCls_6016
      {
         return _SafeCls_6016(_advancedCont.findChildByName("split_furni"));
      }
      
      private function getSplitUsersCheckbox() : _SafeCls_6016
      {
         return _SafeCls_6016(_advancedCont.findChildByName("split_users"));
      }
      
      override public function get usingCustomAdvancedSettings() : Boolean
      {
         return getSplitFurniCheckbox().isSelected || Boolean(getSplitUsersCheckbox().isSelected);
      }
      
      override public function furniSelectionTitle(param1:int) : String
      {
         if(param1 == 0)
         {
            return "wiredfurni.params.sources.furni.title.signal_antenna";
         }
         return "wiredfurni.params.sources.furni.title.signal_forward";
      }
      
      override public function userSelectionTitle(param1:int) : String
      {
         return "wiredfurni.params.sources.users.title.signal_forward";
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6016 = "_-U1v"
 * @identifier _SafeCls_6351 = "_-i1H"
 * @identifier _SafeCls_6467 = "_-GY"
 */
