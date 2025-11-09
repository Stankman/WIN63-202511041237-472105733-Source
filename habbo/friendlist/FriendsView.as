package com.sulake.habbo.friendlist
{
   import _SafePkg_243._SafeCls_606;
   import _SafePkg_166._SafeCls_450;
   import _SafePkg_296._SafeCls_1158;
   import com.sulake.core.utils.ErrorReportStorage;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ILabelWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6112;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.friendlist.domain.Friend;
   import com.sulake.habbo.friendlist.domain.FriendCategory;
   import com.sulake.habbo.utils.HabboWebTools;
   import com.sulake.habbo.utils._SafeCls_6151;
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import flash.utils.getTimer;
   
   public class FriendsView implements ITabView, _SafeCls_5985
   {
      
      public static const BG_NAME:String = "bg";
      
      private static const VIP_ICON_STYLE:int = 14;
      
      public static const ROOM_INVITATION_DELAY:int = 60000;
      
      private static const _SafeStr_10924:int = 5;
      
      private var _friendList:HabboFriendList;
      
      private var _SafeStr_9764:_SafeCls_6112;
      
      private var _SafeStr_9992:_SafeCls_6112;
      
      private var _SafeStr_9482:_SafeCls_6112;
      
      private var _SafeStr_8527:_SafeCls_6112;
      
      private var _SafeStr_7228:ITextFieldWindow;
      
      private var _SafeStr_8904:IRegionWindow;
      
      private var _SafeStr_9499:_SafeCls_6112;
      
      private var _SafeStr_2134:IItemListWindow;
      
      private var _SafeStr_7381:RelationshipStatusSelector;
      
      private var _SafeStr_9940:Boolean;
      
      public function FriendsView()
      {
         super();
      }
      
      public function init(param1:HabboFriendList) : void
      {
         _friendList = param1;
         _SafeStr_9940 = param1.getBoolean("friend_list.select_all.enabled");
      }
      
      public function getEntryCount() : int
      {
         return _friendList.categories.getFriendCount(true);
      }
      
      public function fillFooter(param1:_SafeCls_5986) : void
      {
         _SafeStr_9764 = initButton("open_minimail",onMinimailButtonClick,param1);
         _SafeStr_9992 = initButton("open_homepage",onHomeButtonClick,param1);
         _SafeStr_9482 = initButton("room_invite",onInviteButtonClick,param1);
         _SafeStr_8527 = initButton("search",onSearchButtonClick,param1);
         _SafeStr_9499 = initButton("remove_friend",onRemoveButtonClick,param1);
         _SafeStr_7228 = param1.findChildByName("friend_search") as ITextFieldWindow;
         _SafeStr_8904 = param1.findChildByName("clear_input_region") as IRegionWindow;
         _SafeStr_7228.procedure = searchInputProcedure;
         _SafeStr_8904.procedure = clearInputProcedure;
         refreshButtons();
      }
      
      public function fillList(param1:IItemListWindow) : void
      {
         _SafeStr_2134 = param1;
         this.refreshList();
      }
      
      public function tabClicked(param1:int) : void
      {
         if(_SafeStr_7381)
         {
            _SafeStr_7381.disappear();
         }
      }
      
      public function setNewMessageArrived() : void
      {
         _friendList.tabs.findTab(1).setNewMessageArrived(true);
      }
      
      public function refreshList() : void
      {
         var _loc2_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:* = 0;
         var _loc3_:Boolean = false;
         if(_SafeStr_2134 == null)
         {
            return;
         }
         var _loc1_:String = _SafeStr_7228 != null && Boolean(_SafeStr_7228.visible) ? _SafeStr_7228.text.toLowerCase() : "";
         if(!_SafeStr_7381)
         {
            _SafeStr_7381 = new RelationshipStatusSelector(_friendList);
         }
         _SafeStr_7381.disappear();
         _SafeStr_2134.autoArrangeItems = false;
         var _loc7_:int = 0;
         for each(var _loc5_ in _friendList.categories.getCategories())
         {
            _loc5_.filter = _loc1_;
            refreshEntry(true,_loc7_,_loc5_,null);
            if((++_loc5_).open)
            {
               _loc2_ = _loc5_.getStartFriendIndex();
               _loc6_ = _loc5_.getEndFriendIndex();
               _loc4_ = _loc2_;
               while(_loc4_ < _loc6_)
               {
                  refreshEntry(true,_loc7_,_loc5_,_loc5_.filteredFriends[_loc4_]);
                  _loc7_++;
                  _loc4_++;
               }
            }
         }
         while(true)
         {
            _loc3_ = refreshEntry(false,_loc7_,null,null);
            if(_loc3_)
            {
               break;
            }
            _loc7_++;
         }
         _SafeStr_2134.autoArrangeItems = true;
         refreshButtons();
      }
      
      public function refreshed() : void
      {
         if(_SafeStr_7381)
         {
            _SafeStr_7381.disappear();
         }
      }
      
      private function initButton(param1:String, param2:Function, param3:_SafeCls_5986) : _SafeCls_6112
      {
         var _loc4_:_SafeCls_6112 = _SafeCls_6112(param3.findChildByName("button_" + param1));
         _loc4_.procedure = param2;
         var _loc5_:_SafeCls_6139 = _SafeCls_6139(_loc4_.findChildByName("icon"));
         _loc5_.bitmap = _friendList.getButtonImage(param1);
         _loc5_.width = _loc5_.bitmap.width;
         _loc5_.height = _loc5_.bitmap.height;
         return _loc4_;
      }
      
      private function refreshEntry(param1:Boolean, param2:int, param3:FriendCategory, param4:Friend) : Boolean
      {
         var _loc6_:* = param2 % 2 == 1;
         var _loc5_:_SafeCls_5986 = _SafeStr_2134.getListItemAt(param2) as _SafeCls_5986;
         if(_loc5_ == null)
         {
            if(!param1)
            {
               return true;
            }
            _loc5_ = _SafeCls_5986(_friendList.getXmlWindow("friend_entry"));
            _loc5_.findChildByName("user_info_region").procedure = onUserInfo;
            _SafeStr_2134.addListItem(_loc5_);
         }
         Util.hideChildren(_loc5_);
         if(!param1)
         {
            _loc5_.height = 0;
            _loc5_.visible = false;
            return false;
         }
         _loc5_.height = 20;
         _loc5_.visible = true;
         _loc5_.color = _friendList.laf.getRowShadingColor(1,_loc6_);
         if(param4 == null)
         {
            param3.view = _loc5_;
            this.refreshCategoryEntry(param3,_loc6_);
         }
         else
         {
            param4.view = _loc5_;
            this.refreshFriendEntry(param3,param4,_loc6_);
         }
         return false;
      }
      
      public function refreshCategoryEntry(param1:FriendCategory, param2:Boolean) : void
      {
         if(this._SafeStr_2134 == null)
         {
            return;
         }
         var _loc3_:_SafeCls_5986 = param1.view;
         _loc3_.tags.splice(0,_loc3_.tags.length);
         _loc3_.tags.push(param1.id);
         _friendList.refreshText(_loc3_,"caption",true,param1.name + " (" + param1.filteredFriends.length + ")");
         refreshCatIcon(_loc3_,"arrow_down_black",param1.open,param1.id,6);
         refreshCatIcon(_loc3_,"arrow_right_black",!param1.open,param1.id,9);
         var _loc4_:_SafeCls_5986 = _loc3_.findChildByName("select_all_region") as _SafeCls_5986;
         if(_SafeStr_9940)
         {
            _loc4_.visible = param1.open && param1.filteredFriends.length >= 5 && param1.id == 0;
            if(_loc4_.visible)
            {
               _loc4_.getChildByName("select_all_text").caption = areAllFriendsSelected(param1) ? "${friendlist.unselect_all}" : "${friendlist.select_all}";
            }
            _loc4_.procedure = onSelectAllClick;
         }
         else
         {
            _loc4_.visible = false;
         }
         _loc3_.procedure = onCategoryClick;
         _loc3_.visible = false;
         refreshPager(param1,param2);
         _loc3_.height = Math.max(Util.getLowestPoint(_loc3_),20);
         _loc3_.visible = true;
      }
      
      private function areAllFriendsSelected(param1:FriendCategory) : Boolean
      {
         for each(var _loc2_ in param1.friends)
         {
            if(!_loc2_.selected)
            {
               return false;
            }
         }
         return true;
      }
      
      private function refreshFriendEntry(param1:FriendCategory, param2:Friend, param3:Boolean = false) : void
      {
         if(param1 == null || param2 == null)
         {
            return;
         }
         var _loc4_:_SafeCls_5986 = param2.view;
         if(_loc4_ == null)
         {
            return;
         }
         _loc4_.id = param2.id;
         _loc4_.procedure = onFriendClick;
         _loc4_.visible = true;
         if(param2.selected)
         {
            _loc4_.color = _friendList.laf.getSelectedEntryBgColor();
         }
         else if(param3)
         {
            _loc4_.color = _friendList.laf.getRowShadingColor(1,true);
         }
         ILabelWindow(param2.view.findChildByName("name")).textColor = _friendList.laf.getFriendTextColor(param2.selected);
         var _loc5_:String = param2.name;
         if(param2.realName != null && param2.realName != "")
         {
            _loc5_ = _loc5_ + " (" + param2.realName + ")";
         }
         _friendList.refreshText(_loc4_,"name",true,_loc5_);
         var _loc6_:Boolean = _friendList.isMessagesPersisted() && (param2.persistedMessageUser || param2.pocketHabboUser);
         _friendList.refreshButton(_loc4_,"start_chat",param2.online || _loc6_,onChatButtonClick,param2.id);
         _friendList.refreshButton(_loc4_,"follow_friend",param2.followingAllowed,onFollowButtonClick,param2.id);
         _friendList.refreshRelationshipRegion(_loc4_,"relationship_status",param2.relationshipStatus,onRelationshipStatusRegion,param2.id);
         refreshFigure(_loc4_,param2);
         _loc4_.findChildByName("user_info_region").visible = true;
         _loc4_.findChildByName("user_info_region").id = param2.id;
         _SafeCls_6151.setUserInfoState(false,_loc4_);
      }
      
      private function refreshCatIcon(param1:_SafeCls_5986, param2:String, param3:Boolean, param4:int, param5:int) : void
      {
         _friendList.refreshButton(param1,param2,param3,onCategoryClick,param4);
         if(param3)
         {
            var _loc6_:ILabelWindow = ILabelWindow(param1.findChildByName("caption"));
            var _loc7_:_SafeCls_5959 = param1.findChildByName(param2);
            _loc7_.x = null.textWidth + param5;
         }
      }
      
      private function refreshFigure(param1:_SafeCls_5986, param2:Friend) : void
      {
         var _loc3_:BitmapData = null;
         if(!param1)
         {
            ErrorReportStorage.addDebugData("FriendsView","refreshFigure: e is null!");
         }
         if(!param2)
         {
            ErrorReportStorage.addDebugData("FriendsView","refreshFigure: f is null!");
         }
         var _loc4_:_SafeCls_6139 = param1.getChildByName("face") as _SafeCls_6139;
         if(!_loc4_)
         {
            ErrorReportStorage.addDebugData("FriendsView","refreshFigure: child is null!");
         }
         if(!_friendList)
         {
            ErrorReportStorage.addDebugData("FriendsView","refreshFigure: _friendList is null!");
         }
         if(param2.figure == null || param2.figure == "")
         {
            _loc4_.visible = false;
         }
         else
         {
            if(param2.face == null)
            {
               if(param2.isGroupFriend())
               {
                  param2.face = _friendList.getSmallGroupBadgeBitmap(param2.figure);
               }
               else
               {
                  param2.face = _friendList.getAvatarFaceBitmap(param2.figure);
               }
            }
            if(_loc4_.bitmap == null)
            {
               _loc4_.bitmap = new BitmapData(_loc4_.width,_loc4_.height);
            }
            if(_loc4_.tags[0] != param2.figure)
            {
               _loc4_.tags.splice(0,_loc4_.tags.length);
               _loc4_.tags.push(param2.figure);
               _loc4_.bitmap.fillRect(_loc4_.bitmap.rect,0);
               _loc3_ = param2.face;
               if(_loc3_)
               {
                  _loc4_.bitmap.copyPixels(_loc3_,_loc3_.rect,new Point(0,0),null,null,true);
               }
            }
            else
            {
               _SafeCls_48.log("Figure unchanged: " + _loc4_.tags[0]);
            }
            _loc4_.visible = true;
         }
      }
      
      private function getBgColor(param1:Boolean) : uint
      {
         return _friendList.laf.getRowShadingColor(1,param1);
      }
      
      private function refreshButtons() : void
      {
         var _loc1_:Array = _friendList.categories.getSelectedFriends();
         setEnabled(_SafeStr_9764,isEnableMinimailButton(_loc1_));
         setEnabled(_SafeStr_9992,isEnableHomeButton(_loc1_));
         setEnabled(_SafeStr_9482,isEnableInviteButton(_loc1_));
         setEnabled(_SafeStr_9499,isEnableRemoveButton(_loc1_));
      }
      
      private function setEnabled(param1:_SafeCls_6112, param2:Boolean) : void
      {
         if(param2)
         {
            param1.enable();
         }
         else
         {
            param1.disable();
         }
      }
      
      private function isEnableMinimailButton(param1:Array) : Boolean
      {
         return _friendList.isEmbeddedMinimailEnabled() || param1.length == 1;
      }
      
      private function isEnableHomeButton(param1:Array) : Boolean
      {
         return param1.length == 1;
      }
      
      private function isEnableInviteButton(param1:Array) : Boolean
      {
         if(param1.length < 1)
         {
            return false;
         }
         for each(var _loc2_ in param1)
         {
            if(_loc2_.online)
            {
               return true;
            }
         }
         return true;
      }
      
      private function isEnableRemoveButton(param1:Array) : Boolean
      {
         return param1.length > 0;
      }
      
      private function onSelectAllClick(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc5_:* = null;
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         while(param2.tags.length == 0)
         {
            param2 = param2.parent;
         }
         var _loc3_:int = int(param2.tags[0]);
         var _loc4_:FriendCategory = _friendList.categories.findCategory(_loc3_);
         if(areAllFriendsSelected(_loc4_))
         {
            for each(_loc5_ in _loc4_.filteredFriends)
            {
               _loc5_.selected = false;
            }
         }
         else
         {
            for each(_loc5_ in _loc4_.filteredFriends)
            {
               _loc5_.selected = true;
            }
         }
         this.refreshList();
         this._friendList.view.refresh("Selected/unselected all");
      }
      
      private function onCategoryClick(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeCls_48.log("Category clicked: " + param2.name + ", " + param2.tags[0]);
         if(param2.tags.length == 0)
         {
            param2 = param2.parent;
         }
         _SafeCls_48.log("Category id: " + param2.name + ", " + param2.tags[0]);
         var _loc3_:int = int(param2.tags[0]);
         _SafeCls_48.log("Cat id: " + _loc3_);
         var _loc4_:FriendCategory = _friendList.categories.findCategory(_loc3_);
         _loc4_.setOpen(!_loc4_.open);
         this.refreshList();
         this._friendList.view.refresh("Cat open/closed");
      }
      
      private function onFriendClick(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc3_:Friend = null;
         if(param2 == null)
         {
            return;
         }
         if(param2.id == 0)
         {
            param2 = param2.parent;
            if(param2 == null)
            {
               return;
            }
         }
         if(param1.type == "WME_CLICK" || param1.type == "WME_DOUBLE_CLICK")
         {
            _loc3_ = _friendList.categories.findFriend(param2.id);
            if(_loc3_.id > 0)
            {
               _loc3_.selected = _loc3_ != null && !_loc3_.selected;
               refreshButtons();
               refreshList();
            }
            if(param1.type == "WME_DOUBLE_CLICK" && _loc3_ != null && _loc3_.online)
            {
               _friendList.messenger.startConversation(_loc3_.id);
            }
         }
      }
      
      private function onChatButtonClick(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         _friendList.view.showInfo(param1,"${friendlist.tip.im}");
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeCls_48.log("chat clicked: " + param2.name + ", " + param2.id);
         _friendList.messenger.startConversation(param2.id);
      }
      
      private function onFollowButtonClick(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         _friendList.view.showInfo(param1,"${friendlist.tip.follow}");
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _friendList.send(new _SafeCls_606(param2.id));
         _friendList.send(new _SafeCls_1158("Navigation","Friend List","go.friendlist"));
      }
      
      private function onRelationshipStatusRegion(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param2 == null)
         {
            return;
         }
         if(param2.id == 0)
         {
            param2 = param2.parent;
            if(param2 == null)
            {
               return;
            }
         }
         _friendList.view.showInfo(param1,"${friendlist.tip.relationship}");
         if(param1.type == "WME_CLICK")
         {
            _SafeStr_7381.friendId = param2.id;
            _SafeStr_7381.appearAt(param2,_friendList.view.mainWindow);
         }
      }
      
      private function onUserInfo(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         _friendList.view.showInfo(param1,"${infostand.profile.link.tooltip}");
         if(param1.type == "WME_OVER")
         {
            _SafeCls_6151.setUserInfoState(true,_SafeCls_5986(param2));
         }
         else if(param1.type == "WME_OUT")
         {
            _SafeCls_6151.setUserInfoState(false,_SafeCls_5986(param2));
         }
         else if(param1.type == "WME_CLICK")
         {
            _friendList.trackGoogle("extendedProfile","friendList_friendsView");
            _friendList.send(new _SafeCls_450(param2.parent.id));
         }
      }
      
      private function onMinimailButtonClick(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc5_:int = 0;
         _friendList.view.showInfo(param1,"${friendlist.tip.compose}");
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         var _loc4_:Array = _friendList.categories.getSelectedFriends();
         if(_loc4_.length == 0)
         {
            _SafeCls_48.log("No friend found when minimail clicked");
            if(_friendList.isEmbeddedMinimailEnabled())
            {
               HabboWebTools.openMinimail("#mail/inbox/");
            }
            return;
         }
         var _loc6_:Dictionary = new Dictionary();
         var _loc3_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length && _loc5_ < 50)
         {
            _loc3_.push(_loc4_[_loc5_].id);
            _loc5_++;
         }
         _loc6_["recipientid"] = _loc3_.join(",");
         _loc6_["random"] = "" + Math.round(Math.random() * 100000000);
         var _loc7_:WindowMouseEvent = param1 as WindowMouseEvent;
         if(_friendList.isEmbeddedMinimailEnabled())
         {
            HabboWebTools.openMinimail("#mail/compose/" + _loc6_["recipientid"] + "/" + _loc6_["random"] + "/");
         }
         else
         {
            _friendList.openHabboWebPage("link.format.mail.compose",_loc6_,_loc7_.stageX,_loc7_.stageY);
         }
      }
      
      private function onHomeButtonClick(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         _friendList.view.showInfo(param1,"${friendlist.tip.home}");
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         var _loc3_:Friend = _friendList.categories.getSelectedFriend();
         if(_loc3_ == null)
         {
            _SafeCls_48.log("No friend found when home clicked");
            return;
         }
         var _loc4_:Dictionary = new Dictionary();
         _loc4_["ID"] = "" + _loc3_.id;
         _loc4_["username"] = _loc3_.name;
         var _loc5_:WindowMouseEvent = param1 as WindowMouseEvent;
         _friendList.openHabboWebPage("link.format.userpage",_loc4_,_loc5_.stageX,_loc5_.stageY);
      }
      
      private function onInviteButtonClick(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         _friendList.view.showInfo(param1,"${friendlist.tip.invite}");
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         if(getTimer() - _friendList.lastRoomInvitationTime < 60000)
         {
            _friendList.simpleAlert("${friendlist.invite.frequentalert.title}","${friendlist.invite.frequentalert.text}");
            return;
         }
         new RoomInviteView(_friendList).show();
      }
      
      private function onSearchButtonClick(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(_SafeStr_8527 == null)
         {
            return;
         }
         _friendList.view.showInfo(param1,"${friendlist.tip.search}");
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeStr_8527.visible = false;
         _SafeStr_7228.visible = true;
         _SafeStr_8904.visible = true;
         _SafeStr_7228.focus();
      }
      
      private function searchInputProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(_SafeStr_8527 == null)
         {
            return;
         }
         _friendList.view.showInfo(param1,"${friendlist.tip.search}");
         var _loc5_:WindowKeyboardEvent = param1 as WindowKeyboardEvent;
         if(_loc5_ == null)
         {
            return;
         }
         var _loc4_:* = _loc5_.keyCode == 13;
         var _loc3_:* = _loc5_.keyCode == 27;
         if(_loc3_)
         {
            clearInput();
         }
         else if(_loc4_)
         {
            refreshList();
            _friendList.view.refresh("Apply filter");
            _SafeStr_7228.focus();
         }
      }
      
      private function clearInputProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         clearInput();
      }
      
      private function clearInput() : void
      {
         _SafeStr_7228.text = "";
         _SafeStr_8527.visible = true;
         _SafeStr_7228.visible = false;
         _SafeStr_8904.visible = false;
         refreshList();
         _friendList.view.refresh("Clear filter");
      }
      
      private function onRemoveButtonClick(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         _friendList.view.showInfo(param1,"${friendlist.tip.remove}");
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         new FriendRemoveView(_friendList).show();
      }
      
      private function refreshPager(param1:FriendCategory, param2:Boolean) : void
      {
         var _loc3_:int = 0;
         var _loc4_:_SafeCls_5986 = _SafeCls_5986(param1.view.findChildByName("pager"));
         if(param1.getPageCount() < 2 || !param1.open)
         {
            _SafeCls_48.log("PAGER NOT VISIBLE: " + param1.open + ", " + param1.getPageCount());
            _loc4_.visible = false;
            return;
         }
         _loc4_.visible = true;
         Util.hideChildren(_loc4_);
         _loc3_ = 0;
         while(_loc3_ < param1.getPageCount())
         {
            refreshPageLink(_loc4_,_loc3_,param1.pageIndex,param2);
            _loc3_++;
         }
         Util.layoutChildrenInArea(_loc4_,_loc4_.width,15);
         _loc4_.height = Util.getLowestPoint(_loc4_);
      }
      
      private function refreshPageLink(param1:_SafeCls_5986, param2:int, param3:int, param4:Boolean) : void
      {
         var _loc5_:String = "page." + param2;
         var _loc6_:ITextWindow = ITextWindow(param1.getChildByName(_loc5_));
         if(_loc6_ == null)
         {
            _loc6_ = ITextWindow(_friendList.getXmlWindow("pagelink"));
            _loc6_.name = _loc5_;
            param1.addChild(_loc6_);
         }
         _loc6_.underline = param2 != param3;
         _loc6_.text = "" + (param2 * 100 + 1) + "-" + ("" + (param2 + 1) * 100);
         _loc6_.id = param2;
         _loc6_.procedure = onPageLinkClick;
         _loc6_.width = _loc6_.textWidth + 5;
         _loc6_.color = _friendList.laf.getRowShadingColor(1,param4);
         _loc6_.visible = true;
      }
      
      private function onPageLinkClick(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         var _loc6_:ITextWindow = ITextWindow(param2);
         var _loc3_:int = int(_loc6_.parent.parent.tags[0]);
         var _loc5_:int = int(_loc6_.id);
         _SafeCls_48.log("Page link clicked: " + _loc3_ + ", " + _loc5_);
         var _loc4_:FriendCategory = _friendList.categories.findCategory(_loc3_);
         _loc4_.pageIndex = _loc5_;
         this.refreshList();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_450 = "_-PF"
 * @identifier _SafeCls_606 = "_-o1D"
 * @identifier _SafeCls_1158 = "_-q1Q"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5985 = "_-01z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6112 = "_-B2X"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6151 = "_-D15"
 * @identifier _SafePkg_166 = "_-71J"
 * @identifier _SafePkg_243 = "_-32"
 * @identifier _SafePkg_296 = "_-x1E"
 * @identifier _SafeStr_2134 = "_-q1N"
 * @identifier _SafeStr_7228 = "_-lb"
 * @identifier _SafeStr_7381 = "_-51q"
 * @identifier _SafeStr_8527 = "_-1s"
 * @identifier _SafeStr_8904 = "_-lA"
 * @identifier _SafeStr_9482 = "_-p1D"
 * @identifier _SafeStr_9499 = "_-G1B"
 * @identifier _SafeStr_9764 = "_-92"
 * @identifier _SafeStr_9940 = "_-D1A"
 * @identifier _SafeStr_9992 = "_-uA"
 * @identifier _SafeStr_10924 = "_-6l"
 */
