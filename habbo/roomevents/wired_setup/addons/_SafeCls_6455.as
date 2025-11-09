package com.sulake.habbo.roomevents.wired_setup.addons
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6016;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   
   public class _SafeCls_6455 extends DefaultAddonType
   {
      
      private var _cont:_SafeCls_5986;
      
      public function _SafeCls_6455()
      {
         super();
      }
      
      private static function getIntState(param1:_SafeCls_6016) : int
      {
         return param1.isSelected ? 1 : 0;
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
         return _SafeCls_6474._SafeStr_10246;
      }
      
      override public function get legacyInputMode() : Boolean
      {
         return true;
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         _cont = cont;
         select(getKeepAltitudeInput(),param1.getBoolean(0));
         select(getMoveThroughFurniCheckbox(),param1.getBoolean(1));
         select(getMoveThroughUsersCheckbox(),param1.getBoolean(2));
         select(getBlockByFurniCheckbox(),param1.getBoolean(3));
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(getIntState(getKeepAltitudeInput()));
         _loc1_.push(getIntState(getMoveThroughFurniCheckbox()));
         _loc1_.push(getIntState(getMoveThroughUsersCheckbox()));
         _loc1_.push(getIntState(getBlockByFurniCheckbox()));
         return _loc1_;
      }
      
      private function getKeepAltitudeInput() : _SafeCls_6016
      {
         return _SafeCls_6016(_cont.findChildByName("keep_altitude_checkbox"));
      }
      
      private function getMoveThroughFurniCheckbox() : _SafeCls_6016
      {
         return _SafeCls_6016(_cont.findChildByName("move_through_furni_checkbox"));
      }
      
      private function getMoveThroughUsersCheckbox() : _SafeCls_6016
      {
         return _SafeCls_6016(_cont.findChildByName("move_through_users_checkbox"));
      }
      
      private function getBlockByFurniCheckbox() : _SafeCls_6016
      {
         return _SafeCls_6016(_cont.findChildByName("block_by_furni_checkbox"));
      }
      
      override public function furniSelectionTitle(param1:int) : String
      {
         return "wiredfurni.params.sources.furni.title.physics." + param1;
      }
      
      override public function userSelectionTitle(param1:int) : String
      {
         return "wiredfurni.params.sources.users.title.physics." + param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6016 = "_-U1v"
 * @identifier _SafeCls_6455 = "_-v1T"
 * @identifier _SafeCls_6474 = "_-wj"
 * @identifier _SafeStr_10246 = "_-s9"
 */
