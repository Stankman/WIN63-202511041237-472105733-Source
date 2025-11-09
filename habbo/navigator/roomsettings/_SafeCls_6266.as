package com.sulake.habbo.navigator.roomsettings
{
   import _SafePkg_220._SafeCls_533;
   import _SafePkg_220._SafeCls_574;
   import _SafePkg_220._SafeCls_2033;
   import _SafePkg_1370._SafeCls_1827;
   import _SafePkg_1370._SafeCls_1429;
   import com.sulake.core.communication.messages.IMessageEvent;
   import flash.utils.Dictionary;
   
   public class _SafeCls_6266
   {
      
      private var _SafeStr_8055:Dictionary = new Dictionary();
      
      private var _SafeStr_2134:Array;
      
      public function _SafeCls_6266()
      {
         super();
      }
      
      public function onFriendsListFragment(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1827 = (param1 as _SafeCls_533).getParser();
         if(_loc2_ == null)
         {
            return;
         }
         for each(var _loc3_ in _loc2_.friendFragment)
         {
            _SafeStr_8055[_loc3_.id] = _loc3_.name;
         }
      }
      
      public function onFriendListUpdate(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1429 = (param1 as _SafeCls_574).getParser();
         for each(var _loc3_ in _loc2_.removedFriendIds)
         {
            _SafeStr_8055[_loc3_] = null;
         }
         for each(var _loc4_ in _loc2_.addedFriends)
         {
            _SafeStr_8055[_loc4_.id] = _loc4_.name;
         }
         _SafeStr_2134 = _loc2_.removedFriendIds.length > 0 || _loc2_.addedFriends.length > 0 ? null : _SafeStr_2134;
      }
      
      public function get list() : Array
      {
         if(_SafeStr_2134 == null)
         {
            _SafeStr_2134 = [];
            for(var _loc1_ in _SafeStr_8055)
            {
               var _loc3_:int = int(_loc1_);
               var _loc2_:String = _SafeStr_8055[0];
            }
            _SafeStr_2134.sortOn("userName",1);
         }
         return _SafeStr_2134;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_533 = "_-L16"
 * @identifier _SafeCls_574 = "_-Xg"
 * @identifier _SafeCls_1429 = "_-w1i"
 * @identifier _SafeCls_1827 = "_-D1e"
 * @identifier _SafeCls_2033 = "_-iz"
 * @identifier _SafeCls_6266 = "_-pL"
 * @identifier _SafePkg_220 = "_-9Z"
 * @identifier _SafePkg_1370 = "_-a1e"
 * @identifier _SafeStr_2134 = "_-q1N"
 * @identifier _SafeStr_8055 = "_-u1H"
 */
