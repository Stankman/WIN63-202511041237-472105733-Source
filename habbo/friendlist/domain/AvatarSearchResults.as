package com.sulake.habbo.friendlist.domain
{
   import _SafePkg_220._SafeCls_2036;
   import flash.utils.Dictionary;
   
   public class AvatarSearchResults
   {
      
      private var _SafeStr_7089:_SafeCls_5983;
      
      private var _SafeStr_3559:Array;
      
      private var _others:Array;
      
      private var _SafeStr_9115:Dictionary = new Dictionary();
      
      public function AvatarSearchResults(param1:_SafeCls_5983)
      {
         super();
         _SafeStr_7089 = param1;
      }
      
      public function getResult(param1:int) : _SafeCls_2036
      {
         for each(var _loc3_ in _SafeStr_3559)
         {
            if(_loc3_.avatarId == param1)
            {
               return _loc3_;
            }
         }
         for each(var _loc2_ in _others)
         {
            if(_loc2_.avatarId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function searchReceived(param1:Array, param2:Array) : void
      {
         _SafeStr_3559 = param1;
         _others = param2;
         _SafeStr_7089.view.refreshList();
      }
      
      public function get friends() : Array
      {
         return _SafeStr_3559;
      }
      
      public function get others() : Array
      {
         return _others;
      }
      
      public function setFriendRequestSent(param1:int) : void
      {
         _SafeStr_9115[param1] = "yes";
      }
      
      public function isFriendRequestSent(param1:int) : Boolean
      {
         return _SafeStr_9115[param1] != null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2036 = "_-72m"
 * @identifier _SafeCls_5983 = "_-f1L"
 * @identifier _SafePkg_220 = "_-9Z"
 * @identifier _SafeStr_3559 = "_-sa"
 * @identifier _SafeStr_7089 = "_-7C"
 * @identifier _SafeStr_9115 = "_-Me"
 */
