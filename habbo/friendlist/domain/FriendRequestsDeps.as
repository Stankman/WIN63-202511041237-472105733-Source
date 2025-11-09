package com.sulake.habbo.friendlist.domain
{
   import com.sulake.habbo.friendlist.HabboFriendList;
   import com.sulake.habbo.friendlist._SafeCls_5962;
   
   public class FriendRequestsDeps implements _SafeCls_6001
   {
      
      private var _friendList:HabboFriendList;
      
      public function FriendRequestsDeps(param1:HabboFriendList)
      {
         super();
         _friendList = param1;
      }
      
      public function get view() : _SafeCls_5962
      {
         return _friendList.tabs.findTab(2).tabView as _SafeCls_5962;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5962 = "_-Xl"
 * @identifier _SafeCls_6001 = "_-po"
 */
