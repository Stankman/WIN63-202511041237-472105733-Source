package com.sulake.habbo.session
{
   import _SafePkg_162._SafeCls_846;
   import _SafePkg_162._SafeCls_710;
   import _SafePkg_166._SafeCls_487;
   import _SafePkg_166._SafeCls_472;
   import _SafePkg_166._SafeCls_899;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_47;
   
   public class IgnoredUsersManager implements _SafeCls_47
   {
      
      private var _sessionDataManager:SessionDataManager;
      
      private var _SafeStr_9043:IMessageEvent;
      
      private var _SafeStr_9070:IMessageEvent;
      
      private var _SafeStr_7394:Array = [];
      
      public function IgnoredUsersManager(param1:SessionDataManager)
      {
         super();
         _sessionDataManager = param1;
         if(_sessionDataManager.communication)
         {
            _SafeStr_9043 = _sessionDataManager.communication.addHabboConnectionMessageEvent(new _SafeCls_710(onIgnoreResult));
            _SafeStr_9070 = _sessionDataManager.communication.addHabboConnectionMessageEvent(new _SafeCls_846(onIgnoreList));
         }
      }
      
      public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_sessionDataManager.communication)
         {
            _sessionDataManager.communication.removeHabboConnectionMessageEvent(_SafeStr_9043);
            _sessionDataManager.communication.removeHabboConnectionMessageEvent(_SafeStr_9070);
         }
         _SafeStr_9043 = null;
         _SafeStr_9070 = null;
         _sessionDataManager = null;
      }
      
      public function initIgnoreList() : void
      {
         _sessionDataManager.send(new _SafeCls_899());
      }
      
      private function onIgnoreList(param1:_SafeCls_846) : void
      {
         _SafeStr_7394 = param1.ignoredUserIds;
      }
      
      private function onIgnoreResult(param1:_SafeCls_710) : void
      {
         var _loc2_:int = param1.userId;
         switch(param1.result)
         {
            case 1:
               addUserToIgnoreList(_loc2_);
               break;
            case 2:
               addUserToIgnoreList(_loc2_);
               _SafeStr_7394.shift();
               break;
            case 3:
               removeUserFromIgnoreList(_loc2_);
         }
      }
      
      private function addUserToIgnoreList(param1:int) : void
      {
         if(_SafeStr_7394.indexOf(param1) < 0)
         {
            _SafeStr_7394.push(param1);
         }
      }
      
      private function removeUserFromIgnoreList(param1:int) : void
      {
         var _loc2_:int = int(_SafeStr_7394.indexOf(param1));
         if(_loc2_ >= 0)
         {
            _SafeStr_7394.splice(_loc2_,1);
         }
      }
      
      public function ignoreUser(param1:int) : void
      {
         _sessionDataManager.send(new _SafeCls_487(param1));
      }
      
      public function unignoreUser(param1:int) : void
      {
         _sessionDataManager.send(new _SafeCls_472(param1));
      }
      
      public function isIgnored(param1:int) : Boolean
      {
         return _SafeStr_7394.indexOf(param1) >= 0;
      }
      
      public function get disposed() : Boolean
      {
         return _sessionDataManager == null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_472 = "_-D2M"
 * @identifier _SafeCls_487 = "_-D29"
 * @identifier _SafeCls_710 = "_-YB"
 * @identifier _SafeCls_846 = "_-NU"
 * @identifier _SafeCls_899 = "_-G5"
 * @identifier _SafePkg_162 = "_-529"
 * @identifier _SafePkg_166 = "_-71J"
 * @identifier _SafeStr_7394 = "_-jY"
 * @identifier _SafeStr_9043 = "_-71g"
 * @identifier _SafeStr_9070 = "_-Ae"
 */
