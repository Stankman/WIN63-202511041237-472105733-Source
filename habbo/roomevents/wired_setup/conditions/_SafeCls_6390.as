package com.sulake.habbo.roomevents.wired_setup.conditions
{
   import _SafePkg_162._SafeCls_766;
   import _SafePkg_162._SafeCls_2071;
   import _SafePkg_166._SafeCls_971;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRadioButtonWindow;
   import com.sulake.core.window.components.ISelectorWindow;
   import com.sulake.core.window.components._SafeCls_6144;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   
   public class _SafeCls_6390 extends DefaultConditionType
   {
      
      private static var REQUEST_TIMEOUT:int = 5;
      
      private var _cont:_SafeCls_5986;
      
      private var _SafeStr_6578:HabboUserDefinedRoomEvents;
      
      private var _SafeStr_2414:Array;
      
      private var _SafeStr_6831:int = -1;
      
      private var _SafeStr_9608:Number = 0;
      
      public function _SafeCls_6390()
      {
         super();
      }
      
      override public function get code() : int
      {
         return _SafeCls_6492.ACTOR_IS_GROUP_MEMBER;
      }
      
      override public function get negativeCode() : int
      {
         return _SafeCls_6492.NOT_ACTOR_IS_GROUP_MEMBER;
      }
      
      override public function readStringParamFromForm() : String
      {
         var _loc1_:int = 0;
         var _loc2_:_SafeCls_2071 = null;
         if(getGroupTypeRadio(1).isSelected)
         {
            _loc1_ = getGroupMenu().selection;
            if(_loc1_ == -1)
            {
               return "";
            }
            _loc2_ = _SafeStr_2414[getGroupMenu().selection];
            return _loc2_.groupId.toString();
         }
         return "";
      }
      
      override public function onInit(param1:_SafeCls_5986, param2:_SafeCls_5986, param3:HabboUserDefinedRoomEvents) : void
      {
         super.onInit(param1,param2,param3);
         _SafeStr_6578 = param3;
         _cont = param1;
         getGroupTypeRadio(1).addEventListener("WE_SELECT",onSpecifyGroupSelect);
         getGroupTypeRadio(1).addEventListener("WE_UNSELECT",onSpecifyGroupUnselect);
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         _SafeStr_6831 = param1.stringParam == "" ? -1 : int(param1.stringParam);
         initGuilds(_SafeStr_2414 == null ? [] : _SafeStr_2414);
         maybeGetGuildMemberships();
         if(param1.stringParam != "")
         {
            getGroupTypeSelector().setSelected(getGroupTypeRadio(1));
            getGroupMenu().visible = true;
         }
         else
         {
            getGroupTypeSelector().setSelected(getGroupTypeRadio(0));
            getGroupMenu().visible = false;
         }
      }
      
      private function maybeGetGuildMemberships() : void
      {
         var _loc1_:Number = new Date().time;
         if(_loc1_ > _SafeStr_9608 + 1000 * REQUEST_TIMEOUT)
         {
            _SafeStr_9608 = _loc1_;
            _SafeStr_6578.send(new _SafeCls_971());
         }
      }
      
      private function initGuilds(param1:Array) : void
      {
         _SafeStr_2414 = param1;
         var _loc4_:Vector.<String> = new Vector.<String>();
         var _loc5_:int = 0;
         while(0 < _SafeStr_2414.length)
         {
            var _loc2_:_SafeCls_2071 = _SafeStr_2414[0];
            _loc4_.push(null.groupName);
            if(null.groupId == _SafeStr_6831)
            {
               var _loc3_:int = 0;
            }
            _loc5_++;
         }
         getGroupMenu().populateWithVector(_loc4_);
      }
      
      override public function onGuildMemberships(param1:_SafeCls_766) : void
      {
         initGuilds(param1.guilds);
      }
      
      private function onSpecifyGroupSelect(param1:_SafeCls_5966) : void
      {
         getGroupMenu().visible = true;
      }
      
      private function onSpecifyGroupUnselect(param1:_SafeCls_5966) : void
      {
         getGroupMenu().visible = false;
      }
      
      private function getGroupMenu() : _SafeCls_6144
      {
         return _SafeCls_6144(_cont.findChildByName("menu_group"));
      }
      
      private function getGroupTypeRadio(param1:int) : IRadioButtonWindow
      {
         return IRadioButtonWindow(_cont.findChildByName("grouptype_" + param1 + "_radio"));
      }
      
      private function getGroupTypeSelector() : ISelectorWindow
      {
         return ISelectorWindow(_cont.findChildByName("grouptype_selector"));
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
 * @identifier _SafeCls_766 = "_-J2e"
 * @identifier _SafeCls_971 = "_-Z1L"
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_2071 = "_-L2D"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6144 = "_-Qo"
 * @identifier _SafeCls_6390 = "_-c1T"
 * @identifier _SafeCls_6492 = "_-32x"
 * @identifier _SafePkg_162 = "_-529"
 * @identifier _SafePkg_166 = "_-71J"
 * @identifier _SafeStr_2414 = "_-C2r"
 * @identifier _SafeStr_6578 = "_-w1v"
 * @identifier _SafeStr_6831 = "_-L2U"
 * @identifier _SafeStr_9608 = "_-J1p"
 */
