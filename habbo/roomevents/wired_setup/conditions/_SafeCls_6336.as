package com.sulake.habbo.roomevents.wired_setup.conditions
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6144;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   
   public class _SafeCls_6336 extends DefaultConditionType
   {
      
      private var _SafeStr_6578:HabboUserDefinedRoomEvents;
      
      private var _cont:_SafeCls_5986;
      
      private var initialHandItems:Array;
      
      public function _SafeCls_6336()
      {
         super();
      }
      
      private static function getCodeInHandItemLoc(param1:String) : int
      {
         return parseInt(param1.substr(10,param1.length - 11));
      }
      
      override public function get code() : int
      {
         return _SafeCls_6492.ACTOR_HAS_HANDITEM;
      }
      
      override public function get negativeCode() : int
      {
         return _SafeCls_6492.NOT_HAS_HANDITEM;
      }
      
      override public function onInit(param1:_SafeCls_5986, param2:_SafeCls_5986, param3:HabboUserDefinedRoomEvents) : void
      {
         super.onInit(param1,param2,param3);
         _SafeStr_6578 = param3;
         _cont = param1;
         initialHandItems = getHandItemMenu().enumerateSelection();
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(getSelectedHandItemCode(cont));
         return _loc1_;
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         setSelectedHandItemByCode(param1.intParams[0]);
         cont.findChildByName("capture_handitem").procedure = captureHanditem;
      }
      
      private function getSelectedHandItemCode(param1:_SafeCls_5986) : int
      {
         var _loc3_:Array = getHandItemMenu().enumerateSelection();
         var _loc2_:int = getHandItemMenu().selection;
         if(_loc2_ == -1)
         {
            return 0;
         }
         return getCodeInHandItemLoc(_loc3_[_loc2_]);
      }
      
      private function setSelectedHandItemByCode(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc2_:Array = null;
         var _loc5_:_SafeCls_6144 = getHandItemMenu();
         _loc5_.populate(initialHandItems);
         var _loc3_:Array = _loc5_.enumerateSelection();
         var _loc6_:* = -1;
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            if(getCodeInHandItemLoc(_loc3_[_loc4_]) == param1)
            {
               _loc6_ = _loc4_;
            }
            _loc4_++;
         }
         if(_loc6_ == -1 && param1 >= 0)
         {
            _loc2_ = initialHandItems.concat();
            _loc2_.push("${handitem" + param1 + "}");
            _loc5_.populate(_loc2_);
            _loc6_ = _loc5_.numMenuItems - 1;
         }
         _loc5_.selection = _loc6_;
      }
      
      override public function get legacyInputMode() : Boolean
      {
         return true;
      }
      
      private function getHandItemMenu() : _SafeCls_6144
      {
         return _SafeCls_6144(_cont.findChildByName("menu_handitem"));
      }
      
      private function captureHanditem(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc3_:int = 0;
         if(param1.type == "WME_CLICK")
         {
            _loc3_ = int(_SafeStr_6578.roomEngine.getRoomObject(this._SafeStr_6578.roomSession.roomId,this._SafeStr_6578.roomSession.ownUserRoomId,100).getModel().getNumber("figure_carry_object"));
            setSelectedHandItemByCode(_loc3_);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6144 = "_-Qo"
 * @identifier _SafeCls_6336 = "_-uy"
 * @identifier _SafeCls_6492 = "_-32x"
 * @identifier _SafeStr_6578 = "_-w1v"
 */
