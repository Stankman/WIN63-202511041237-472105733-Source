package com.sulake.habbo.roomevents.wired_setup.actiontypes
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6144;
   import com.sulake.core.window.components._SafeCls_6016;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   
   public class _SafeCls_6398 extends DefaultActionType
   {
      
      private var _cont:_SafeCls_5986;
      
      public function _SafeCls_6398()
      {
         super();
      }
      
      private static function getFreezeEffectId(param1:String) : int
      {
         var _loc2_:Array = param1.split(".");
         return parseInt(_loc2_[4]);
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
         return _SafeCls_6467.FREEZE_USER;
      }
      
      override public function onInit(param1:_SafeCls_5986, param2:_SafeCls_5986, param3:HabboUserDefinedRoomEvents) : void
      {
         super.onInit(param1,param2,param3);
         _cont = param1;
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         setSelectedFreezeEffectByCode(param1.intParams[0]);
         select(getTeleportCancelInput(),param1.getBoolean(1));
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(getSelectedFreezeEffectId());
         _loc1_.push(getTeleportCancelInput().isSelected ? 1 : 0);
         return _loc1_;
      }
      
      override public function get legacyInputMode() : Boolean
      {
         return true;
      }
      
      private function getFreezeEffectMenu() : _SafeCls_6144
      {
         return _SafeCls_6144(_cont.findChildByName("menu_freezeeffect"));
      }
      
      private function getSelectedFreezeEffectId() : int
      {
         var _loc2_:Array = getFreezeEffectMenu().enumerateSelection();
         var _loc1_:int = getFreezeEffectMenu().selection;
         if(_loc1_ == -1)
         {
            return 0;
         }
         return getFreezeEffectId(_loc2_[_loc1_]);
      }
      
      private function setSelectedFreezeEffectByCode(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:_SafeCls_6144 = getFreezeEffectMenu();
         var _loc2_:Array = _loc4_.enumerateSelection();
         var _loc5_:* = -1;
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(getFreezeEffectId(_loc2_[_loc3_]) == param1)
            {
               _loc5_ = _loc3_;
            }
            _loc3_++;
         }
         _loc4_.selection = _loc5_;
      }
      
      private function getTeleportCancelInput() : _SafeCls_6016
      {
         return _SafeCls_6016(_cont.findChildByName("cancel_on_teleport_checkbox"));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6016 = "_-U1v"
 * @identifier _SafeCls_6144 = "_-Qo"
 * @identifier _SafeCls_6398 = "_-F24"
 * @identifier _SafeCls_6467 = "_-GY"
 */
