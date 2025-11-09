package com.sulake.habbo.session
{
   import _SafePkg_162._SafeCls_783;
   import _SafePkg_166._SafeCls_744;
   import _SafePkg_172._SafeCls_1097;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_58;
   
   public class HabboGroupInfoManager implements _SafeCls_47
   {
      
      private var _sessionDataManager:SessionDataManager;
      
      private var _SafeStr_2223:_SafeCls_58;
      
      private var _SafeStr_9453:IMessageEvent;
      
      private var _SafeStr_7780:IMessageEvent;
      
      public function HabboGroupInfoManager(param1:SessionDataManager)
      {
         super();
         _sessionDataManager = param1;
         _SafeStr_2223 = new _SafeCls_58();
         if(_sessionDataManager.communication)
         {
            _SafeStr_9453 = _sessionDataManager.communication.addHabboConnectionMessageEvent(new _SafeCls_1097(onRoomReady));
            _SafeStr_7780 = _sessionDataManager.communication.addHabboConnectionMessageEvent(new _SafeCls_783(onHabboGroupBadges));
         }
      }
      
      public function get disposed() : Boolean
      {
         return _sessionDataManager == null;
      }
      
      public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_sessionDataManager.communication)
         {
            _sessionDataManager.communication.removeHabboConnectionMessageEvent(_SafeStr_9453);
            _sessionDataManager.communication.removeHabboConnectionMessageEvent(_SafeStr_7780);
         }
         _SafeStr_2223 = null;
         _sessionDataManager = null;
      }
      
      private function onRoomReady(param1:IMessageEvent) : void
      {
         _sessionDataManager.send(new _SafeCls_744());
      }
      
      private function onHabboGroupBadges(param1:_SafeCls_783) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:_SafeCls_58 = param1.badges;
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_.getKey(_loc4_);
            _SafeStr_2223.remove(_loc3_);
            _SafeStr_2223.add(_loc3_,_loc2_.getWithIndex(_loc4_));
            _loc4_++;
         }
      }
      
      public function getBadgeId(param1:int) : String
      {
         return _SafeStr_2223.getValue(param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_744 = "_-61"
 * @identifier _SafeCls_783 = "_-oe"
 * @identifier _SafeCls_1097 = "_-Y13"
 * @identifier _SafePkg_162 = "_-529"
 * @identifier _SafePkg_166 = "_-71J"
 * @identifier _SafePkg_172 = "_-l18"
 * @identifier _SafeStr_2223 = "_-LQ"
 * @identifier _SafeStr_7780 = "_-Vk"
 * @identifier _SafeStr_9453 = "_-s"
 */
