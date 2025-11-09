package com.sulake.habbo.session
{
   import _SafePkg_368._SafeCls_1023;
   import _SafePkg_1754._SafeCls_2016;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.session.events.PerksUpdatedEvent;
   import flash.utils.Dictionary;
   
   public class PerkManager implements _SafeCls_47
   {
      
      private var _SafeStr_2296:Boolean = false;
      
      private var _sessionDataManager:SessionDataManager;
      
      private var _perkAllowancesMessageEvent:IMessageEvent;
      
      private var _SafeStr_2341:Dictionary = new Dictionary();
      
      public function PerkManager(param1:SessionDataManager)
      {
         super();
         _sessionDataManager = param1;
         if(_sessionDataManager.communication)
         {
            _perkAllowancesMessageEvent = _sessionDataManager.communication.addHabboConnectionMessageEvent(new _SafeCls_1023(onPerkAllowances));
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
         if(_SafeStr_2341)
         {
            for(var _loc1_ in _SafeStr_2341)
            {
               delete _SafeStr_2341[_loc1_];
            }
            _SafeStr_2341 = null;
         }
         if(_sessionDataManager.communication)
         {
            _sessionDataManager.communication.removeHabboConnectionMessageEvent(_perkAllowancesMessageEvent);
         }
         _perkAllowancesMessageEvent = null;
         _sessionDataManager = null;
      }
      
      public function get isReady() : Boolean
      {
         return _SafeStr_2296;
      }
      
      public function isPerkAllowed(param1:String) : Boolean
      {
         return param1 in _SafeStr_2341 && _SafeStr_2341[param1].isAllowed;
      }
      
      public function getPerkErrorMessage(param1:String) : String
      {
         var _loc2_:_SafeCls_2016 = _SafeStr_2341[param1];
         return _loc2_ != null ? _loc2_.errorMessage : "";
      }
      
      private function onPerkAllowances(param1:_SafeCls_1023) : void
      {
         for each(var _loc2_ in param1.getParser().getPerks())
         {
            _SafeStr_2341[_loc2_.code] = _loc2_;
         }
         _SafeStr_2296 = true;
         _sessionDataManager.events.dispatchEvent(new PerksUpdatedEvent());
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_1023 = "_-4h"
 * @identifier _SafeCls_2016 = "_-513"
 * @identifier _SafePkg_368 = "_-6r"
 * @identifier _SafePkg_1754 = "_-xd"
 * @identifier _SafeStr_2296 = "_-3U"
 * @identifier _SafeStr_2341 = "_-jl"
 */
