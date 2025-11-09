package com.sulake.habbo.friendlist.domain
{
   import com.sulake.habbo.friendlist.*;
   
   public class FriendListTabs
   {
      
      private var _SafeStr_7089:_SafeCls_6132;
      
      private var _SafeStr_7189:Array = [];
      
      private var _SafeStr_9288:FriendListTab;
      
      private var _SafeStr_7807:int = 200;
      
      private var _SafeStr_9429:int = 200;
      
      private var _windowWidth:int = 230;
      
      public function FriendListTabs(param1:_SafeCls_6132)
      {
         super();
         _SafeStr_7089 = param1;
         _SafeStr_7189.push(new FriendListTab(_SafeStr_7089.getFriendList(),1,new FriendsView(),"${friendlist.friends}","friends_footer","hdr_friends"));
         _SafeStr_7189.push(new FriendListTab(_SafeStr_7089.getFriendList(),2,new _SafeCls_6267(),"${friendlist.tab.friendrequests}","friend_requests_footer","hdr_friend_requests"));
         _SafeStr_7189.push(new FriendListTab(_SafeStr_7089.getFriendList(),3,new SearchView(),"${generic.search}","search_footer","hdr_search"));
         toggleSelected(null);
      }
      
      public function getTabs() : Array
      {
         return _SafeStr_7189;
      }
      
      public function findTab(param1:int) : FriendListTab
      {
         for each(var _loc2_ in _SafeStr_7189)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function clearSelections() : void
      {
         for each(var _loc1_ in _SafeStr_7189)
         {
            _loc1_.setSelected(false);
         }
      }
      
      public function findSelectedTab() : FriendListTab
      {
         for each(var _loc1_ in _SafeStr_7189)
         {
            if(_loc1_.selected)
            {
               return _loc1_;
            }
         }
         return null;
      }
      
      public function toggleSelected(param1:FriendListTab) : void
      {
         var _loc2_:FriendListTab = findSelectedTab();
         if(_loc2_ == null)
         {
            _SafeStr_7807 = _SafeStr_9429;
            setSelected(determineDisplayedTab(param1),true);
         }
         else if(_loc2_ == param1 || param1 == null)
         {
            _SafeStr_9429 = _SafeStr_7807;
            _SafeStr_7807 = 0;
            clearSelections();
         }
         else
         {
            setSelected(determineDisplayedTab(param1),true);
         }
      }
      
      private function setSelected(param1:FriendListTab, param2:Boolean) : void
      {
         var _loc3_:FriendListTab = findSelectedTab();
         clearSelections();
         param1.setSelected(param2);
         if(param2)
         {
            _SafeStr_9288 = param1;
         }
      }
      
      private function determineDisplayedTab(param1:FriendListTab) : FriendListTab
      {
         if(param1 != null)
         {
            return param1;
         }
         if(_SafeStr_9288 != null)
         {
            return _SafeStr_9288;
         }
         return _SafeStr_7189[0];
      }
      
      public function get tabContentHeight() : int
      {
         return _SafeStr_7807;
      }
      
      public function get windowWidth() : int
      {
         return _windowWidth;
      }
      
      public function get tabContentWidth() : int
      {
         return _windowWidth - 2;
      }
      
      public function set tabContentHeight(param1:int) : void
      {
         _SafeStr_7807 = param1;
      }
      
      public function set windowWidth(param1:int) : void
      {
         _windowWidth = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6132 = "_-V1"
 * @identifier _SafeCls_6267 = "_-L1a"
 * @identifier _SafeStr_7089 = "_-7C"
 * @identifier _SafeStr_7189 = "_-Yz"
 * @identifier _SafeStr_7807 = "_-H1x"
 * @identifier _SafeStr_9288 = "_-ku"
 * @identifier _SafeStr_9429 = "_-7y"
 */
