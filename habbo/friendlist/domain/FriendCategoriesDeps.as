package com.sulake.habbo.friendlist.domain
{
   import com.sulake.habbo.avatar._SafeCls_4301;
   import com.sulake.habbo.friendlist.HabboFriendList;
   import com.sulake.habbo.friendlist._SafeCls_5985;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.messenger._SafeCls_4300;
   import com.sulake.habbo.notifications._SafeCls_4763;
   
   public class FriendCategoriesDeps implements _SafeCls_5997
   {
      
      private var _friendList:HabboFriendList;
      
      public function FriendCategoriesDeps(param1:HabboFriendList)
      {
         super();
         this._friendList = param1;
      }
      
      public function get view() : _SafeCls_5985
      {
         return _friendList.tabs.findTab(1).tabView as _SafeCls_5985;
      }
      
      public function get messenger() : _SafeCls_4300
      {
         return this._friendList.messenger;
      }
      
      public function get notifications() : _SafeCls_4763
      {
         return this._friendList.notifications;
      }
      
      public function get avatarManager() : _SafeCls_4301
      {
         return this._friendList.avatarManager;
      }
      
      public function get localizations() : _SafeCls_52
      {
         return this._friendList.localization;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_4300 = "_-d1Z"
 * @identifier _SafeCls_4301 = "_-82z"
 * @identifier _SafeCls_4763 = "_-N21"
 * @identifier _SafeCls_5985 = "_-01z"
 * @identifier _SafeCls_5997 = "_-f11"
 */
