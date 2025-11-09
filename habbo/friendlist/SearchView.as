package com.sulake.habbo.friendlist
{
   import _SafePkg_243._SafeCls_1036;
   import _SafePkg_166._SafeCls_450;
   import _SafePkg_220._SafeCls_2036;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events.*;
   import com.sulake.habbo.friendlist.domain.AvatarSearchResults;
   import com.sulake.habbo.utils._SafeCls_6151;
   
   public class SearchView implements ITabView, ISearchView
   {
      
      private var _friendList:HabboFriendList;
      
      private var _SafeStr_7595:ITextFieldWindow;
      
      private var _SafeStr_2134:IItemListWindow;
      
      public function SearchView()
      {
         super();
      }
      
      public function init(param1:HabboFriendList) : void
      {
         _friendList = param1;
      }
      
      public function getEntryCount() : int
      {
         if(_friendList.searchResults.friends == null)
         {
            return 0;
         }
         return _friendList.searchResults.friends.length + _friendList.searchResults.others.length;
      }
      
      public function fillList(param1:IItemListWindow) : void
      {
         _SafeStr_2134 = param1;
      }
      
      public function fillFooter(param1:_SafeCls_5986) : void
      {
         _SafeStr_7595 = ITextFieldWindow(param1.findChildByName("search_str"));
         _SafeStr_7595.procedure = onSearchInput;
         _SafeStr_7595.addEventListener("WKE_KEY_DOWN",onSearchStrInput);
         param1.findChildByName("search_but").procedure = onSearchButtonClick;
         _friendList.refreshButton(param1,"search",true,null,0);
      }
      
      public function tabClicked(param1:int) : void
      {
      }
      
      public function refreshList() : void
      {
         var _loc4_:int = 0;
         var _loc5_:Boolean = false;
         var _loc1_:Boolean = false;
         _SafeStr_2134.autoArrangeItems = false;
         var _loc2_:AvatarSearchResults = _friendList.searchResults;
         _loc4_ = 0;
         while(true)
         {
            _loc5_ = _friendList.isMessagesPersisted();
            if(_loc4_ == 0)
            {
               refreshEntry(true,_loc4_,null,null,getFriendsCaption(),false,false,0);
            }
            else if(_loc4_ <= _loc2_.friends.length)
            {
               var _loc3_:_SafeCls_2036 = _loc2_.friends[_loc4_ - 1];
               refreshEntry(true,_loc4_,null.avatarFigure,null.avatarName,null,null.isAvatarOnline || _loc5_,false,null.avatarId);
            }
            else if(_loc4_ == _loc2_.friends.length + 1)
            {
               refreshEntry(true,_loc4_,null,null,getOthersCaption(),false,false,0);
            }
            else if(_loc4_ <= _loc2_.friends.length + _loc2_.others.length + 1)
            {
               var _loc6_:_SafeCls_2036 = _loc2_.others[_loc4_ - 2 - _loc2_.friends.length];
               refreshEntry(true,_loc4_,null.avatarFigure,null.avatarName,null,false,null.avatarId != _friendList.avatarId && !_friendList.searchResults.isFriendRequestSent(null.avatarId),null.avatarId);
            }
            else
            {
               _loc1_ = refreshEntry(false,_loc4_,null,null,null,false,false,0);
               if(_loc1_)
               {
                  break;
               }
            }
            _loc4_++;
         }
         refreshShading();
         _SafeStr_2134.autoArrangeItems = true;
      }
      
      private function refreshShading() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _SafeStr_2134.numListItems)
         {
            _SafeStr_2134.getListItemAt(_loc1_).color = _friendList.laf.getRowShadingColor(3,_loc1_ % 2 == 1);
            _loc1_++;
         }
      }
      
      public function setSearchStr(param1:String) : void
      {
         this._SafeStr_7595.text = param1;
      }
      
      public function focus() : void
      {
         this._SafeStr_7595.focus();
      }
      
      private function getFriendsCaption() : String
      {
         if(_friendList.searchResults.friends.length == 0)
         {
            return "${friendlist.search.nofriendsfound}";
         }
         _friendList.registerParameter("friendlist.search.friendscaption","cnt","" + _friendList.searchResults.friends.length);
         return "${friendlist.search.friendscaption}";
      }
      
      private function getOthersCaption() : String
      {
         if(_friendList.searchResults.others.length == 0)
         {
            return "${friendlist.search.noothersfound}";
         }
         _friendList.registerParameter("friendlist.search.otherscaption","cnt","" + _friendList.searchResults.others.length);
         return "${friendlist.search.otherscaption}";
      }
      
      private function refreshEntry(param1:Boolean, param2:int, param3:String, param4:String, param5:String, param6:Boolean, param7:Boolean, param8:int) : Boolean
      {
         var _loc9_:_SafeCls_5986 = _SafeStr_2134.getListItemAt(param2) as _SafeCls_5986;
         if(_loc9_ == null)
         {
            if(!param1)
            {
               return true;
            }
            _loc9_ = _SafeCls_5986(_friendList.getXmlWindow("search_entry"));
            _loc9_.findChildByName("bg_region").procedure = onSearchEntry;
            _SafeStr_2134.addListItem(_loc9_);
         }
         if(param1)
         {
            _loc9_.height = 20;
            _loc9_.visible = true;
         }
         else
         {
            _loc9_.height = 0;
            _loc9_.visible = false;
         }
         _loc9_.id = param8;
         _loc9_.findChildByName("bg_region").id = param8;
         refreshFigure(_loc9_,param3,param8 < 0);
         _friendList.refreshText(_loc9_,"name",param4 != null,param4);
         _friendList.refreshText(_loc9_,"caption",param5 != null,param5);
         _friendList.refreshButton(_loc9_,"start_chat",param6,onChatButtonClick,param8);
         _friendList.refreshButton(_loc9_,"ask_for_friend",param7,onAskForFriendButtonClick,param8);
         _SafeCls_6151.setUserInfoState(false,_loc9_);
         _loc9_.findChildByName("user_info_region").visible = param8 > 0;
         return false;
      }
      
      private function refreshFigure(param1:_SafeCls_5986, param2:String, param3:Boolean = false) : void
      {
         var _loc4_:_SafeCls_6139 = param1.getChildByName("face") as _SafeCls_6139;
         if(param2 == null || param2 == "")
         {
            _loc4_.visible = false;
         }
         else
         {
            if(param3)
            {
               _loc4_.bitmap = _friendList.getSmallGroupBadgeBitmap(param2);
            }
            else
            {
               _loc4_.bitmap = _friendList.getAvatarFaceBitmap(param2);
            }
            _loc4_.width = _loc4_.bitmap.width;
            _loc4_.height = _loc4_.bitmap.height;
            _loc4_.visible = true;
         }
      }
      
      private function onSearchEntry(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param2.id < 1)
         {
            return;
         }
         _friendList.view.showInfo(param1,"${infostand.profile.link.tooltip}");
         if(param1.type == "WME_OVER")
         {
            _SafeCls_6151.setUserInfoState(true,_SafeCls_5986(param2.parent));
         }
         else if(param1.type == "WME_OUT")
         {
            _SafeCls_6151.setUserInfoState(false,_SafeCls_5986(param2.parent));
         }
         else if(param1.type == "WME_CLICK")
         {
            _friendList.trackGoogle("extendedProfile","friendList_friendsSearch");
            _friendList.send(new _SafeCls_450(param2.id));
         }
      }
      
      private function onSearchButtonClick(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         _friendList.view.showInfo(param1,"${friendlist.tip.search}");
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeCls_48.log("Search clicked: " + param2.name);
         searchAvatar();
      }
      
      private function onAskForFriendButtonClick(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         _friendList.view.showInfo(param1,"${friendlist.tip.addfriend}");
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeCls_48.log("Ask for friend clicked: " + param2.id);
         var _loc3_:_SafeCls_2036 = this._friendList.searchResults.getResult(param2.id);
         if(_loc3_ == null)
         {
            _SafeCls_48.log("No search result found with id: " + param2.id);
            return;
         }
         _SafeCls_48.log("Search result found: " + _loc3_.avatarName);
         var _loc4_:Boolean = this._friendList.askForAFriend(_loc3_.avatarId,_loc3_.avatarName);
         if(!_loc4_)
         {
            _friendList.showLimitReachedAlert();
         }
         else
         {
            _friendList.showFriendRequestSentAlert(_loc3_.avatarName);
            refreshEntry(true,findIndexFor(_loc3_.avatarId),_loc3_.avatarFigure,_loc3_.avatarName,null,false,false,_loc3_.avatarId);
         }
      }
      
      private function findIndexFor(param1:int) : int
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _SafeStr_2134.numListItems)
         {
            if(_SafeStr_2134.getListItemAt(_loc2_).id == param1)
            {
               return _loc2_;
            }
            _loc2_++;
         }
         return -1;
      }
      
      private function onChatButtonClick(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         _friendList.view.showInfo(param1,"${friendlist.tip.im}");
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         var _loc3_:_SafeCls_2036 = this._friendList.searchResults.getResult(param2.id);
         if(_loc3_ == null)
         {
            _SafeCls_48.log("No search result found with id: " + param2.id);
            return;
         }
         _friendList.messenger.startConversation(_loc3_.avatarId);
      }
      
      private function onSearchInput(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         _friendList.view.showInfo(param1,"${friendlist.tip.searchstr}");
      }
      
      private function onSearchStrInput(param1:WindowKeyboardEvent) : void
      {
         var _loc2_:int = 0;
         var _loc4_:String = null;
         var _loc5_:_SafeCls_5959 = _SafeCls_5959(param1.target);
         _SafeCls_48.log("Test key event " + param1 + ", " + param1.type + " " + _loc5_.name);
         if(param1.charCode == 13)
         {
            searchAvatar();
         }
         else
         {
            _loc2_ = 25;
            _loc4_ = _SafeStr_7595.text;
            if(_loc4_.length > _loc2_)
            {
               _SafeStr_7595.text = _loc4_.substring(0,_loc2_);
            }
         }
      }
      
      private function searchAvatar() : void
      {
         var _loc1_:String = _SafeStr_7595.text;
         _SafeCls_48.log("Search avatar: " + _loc1_);
         if(_loc1_ == "")
         {
            _SafeCls_48.log("No text...");
            return;
         }
         _friendList.send(new _SafeCls_1036(_loc1_));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_450 = "_-PF"
 * @identifier _SafeCls_1036 = "_-Kb"
 * @identifier _SafeCls_2036 = "_-72m"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6151 = "_-D15"
 * @identifier _SafePkg_166 = "_-71J"
 * @identifier _SafePkg_220 = "_-9Z"
 * @identifier _SafePkg_243 = "_-32"
 * @identifier _SafeStr_2134 = "_-q1N"
 * @identifier _SafeStr_7595 = "_-82L"
 */
