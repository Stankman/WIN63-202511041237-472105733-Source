package com.sulake.habbo.groups
{
   import _SafePkg_162._SafeCls_2071;
   import _SafePkg_162._SafeCls_2084;
   import _SafePkg_162._SafeCls_1897;
   import _SafePkg_162._SafeCls_1466;
   import _SafePkg_166._SafeCls_1000;
   import _SafePkg_166._SafeCls_286;
   import _SafePkg_166._SafeCls_918;
   import _SafePkg_166._SafeCls_450;
   import _SafePkg_166._SafeCls_1094;
   import _SafePkg_166._SafeCls_280;
   import _SafePkg_296._SafeCls_1158;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_5964;
   import com.sulake.habbo.friendlist._SafeCls_6134;
   import com.sulake.habbo.utils.FriendlyTime;
   import com.sulake.habbo.window.widgets._SafeCls_6167;
   import com.sulake.habbo.window.widgets._SafeCls_6241;
   
   public class ExtendedProfileWindowCtrl implements _SafeCls_47
   {
      
      private var _SafeStr_2590:HabboGroupsManager;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_7617:IItemListWindow;
      
      private var _SafeStr_9306:_SafeCls_5986;
      
      private var _SafeStr_6831:int;
      
      private var _SafeStr_8118:GroupDetailsCtrl;
      
      private var _SafeStr_8294:_SafeCls_5986;
      
      private var _SafeStr_2158:_SafeCls_1897;
      
      private var _SafeStr_8872:Boolean;
      
      private var _SafeStr_9732:Boolean = false;
      
      private var _SafeStr_2300:_SafeCls_58 = new _SafeCls_58();
      
      private var _SafeStr_9872:Boolean = false;
      
      public function ExtendedProfileWindowCtrl(param1:HabboGroupsManager)
      {
         super();
         _SafeStr_2590 = param1;
         _SafeStr_8118 = new GroupDetailsCtrl(param1,false);
      }
      
      public function dispose() : void
      {
         _SafeStr_2590 = null;
         _SafeStr_7617 = null;
         _SafeStr_2158 = null;
         if(_SafeStr_2300)
         {
            _SafeStr_2300.dispose();
            _SafeStr_2300 = null;
         }
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_8118)
         {
            _SafeStr_8118.dispose();
            _SafeStr_8118 = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2590 == null;
      }
      
      private function prepareWindow() : void
      {
         if(_window != null)
         {
            return;
         }
         if(_SafeStr_9306 == null)
         {
            _SafeStr_9306 = _SafeCls_5986(_SafeStr_2590.getXmlWindow("group_entry"));
         }
         if(_SafeStr_8294 == null)
         {
            _SafeStr_8294 = _SafeCls_5986(_SafeStr_2590.getXmlWindow("no_groups"));
            _SafeStr_8294.findChildByName("view_groups_button").procedure = onViewGroups;
         }
         _window = _SafeCls_6138(_SafeStr_2590.getXmlWindow("new_extended_profile"));
         _window.findChildByTag("close").procedure = onClose;
         _window.findChildByName("addasfriend_button").procedure = onAddAsFriend;
         _window.findChildByName("rooms_button").procedure = onRooms;
         _SafeStr_7617 = IItemListWindow(_window.findChildByName("groups_list"));
         _window.center();
         _window.findChildByName("change_looks").procedure = onChangeLooks;
         _window.findChildByName("change_badges").procedure = onChangeBadges;
         _window.findChildByName("user_activity_points").visible = _SafeStr_2590.isActivityDisplayEnabled;
         for each(var _loc1_ in _SafeCls_6134.displayableStatuses)
         {
            _window.findChildByName(_SafeCls_6134.statusAsString(_loc1_) + "_friend_name_link_region").procedure = onRelationshipLink;
         }
      }
      
      public function onProfileChanged(param1:int) : void
      {
         if(_SafeStr_2158 != null && _SafeStr_2158.userId == param1 && _window != null && Boolean(_window.visible))
         {
            _SafeStr_2590.send(new _SafeCls_450(param1));
            _SafeStr_8872 = true;
         }
      }
      
      public function onProfile(param1:_SafeCls_1897) : void
      {
         _SafeStr_2158 = param1;
         var _loc2_:_SafeCls_2071 = getSelectedGroup();
         if(_loc2_ == null)
         {
            if(_SafeStr_2158.guilds.length > 0)
            {
               _SafeStr_6831 = _SafeStr_2158.guilds[0].groupId;
               _loc2_ = _SafeStr_2158.guilds[0];
            }
            else
            {
               _SafeStr_6831 = 0;
            }
         }
         if(_SafeStr_6831 > 0)
         {
            _SafeStr_2590.send(new _SafeCls_286(_SafeStr_6831,false));
         }
         refresh();
         _window.visible = true;
         if(!_SafeStr_8872)
         {
            _window.activate();
         }
         _SafeStr_8872 = false;
      }
      
      private function getSelectedGroup() : _SafeCls_2071
      {
         for each(var _loc1_ in _SafeStr_2158.guilds)
         {
            if(_loc1_.groupId == _SafeStr_6831)
            {
               return _loc1_;
            }
         }
         return null;
      }
      
      private function refresh() : void
      {
         _SafeStr_2590.send(new _SafeCls_918(_SafeStr_2158.userId));
         _SafeStr_2590.send(new _SafeCls_1094(_SafeStr_2158.userId));
         prepareWindow();
         refreshHeader();
         refreshGroupList();
      }
      
      private function refreshGroupList() : void
      {
         var _loc1_:_SafeCls_5986 = null;
         var _loc2_:_SafeCls_6241 = null;
         var _loc4_:_SafeCls_5986 = null;
         var _loc3_:* = _SafeStr_2158.userId == _SafeStr_2590.avatarId;
         _SafeStr_7617.visible = _SafeStr_2158.guilds.length > 0;
         _SafeStr_7617.destroyListItems();
         for each(var _loc5_ in _SafeStr_2158.guilds)
         {
            _loc1_ = _SafeCls_5986(_SafeStr_9306.clone());
            _loc1_.id = _loc5_.groupId;
            _loc1_.findChildByName("bg_region").procedure = onSelectGroup;
            _loc1_.findChildByName("bg_region").id = _loc5_.groupId;
            _loc1_.findChildByName("clear_favourite").procedure = onClearFavourite;
            _loc1_.findChildByName("clear_favourite").visible = _loc5_.favourite && _loc3_;
            _loc1_.findChildByName("clear_favourite").id = _loc5_.groupId;
            _loc1_.findChildByName("make_favourite").procedure = onMakeFavourite;
            _loc1_.findChildByName("make_favourite").visible = !_loc5_.favourite && _loc3_;
            _loc1_.findChildByName("make_favourite").id = _loc5_.groupId;
            _loc2_ = _SafeCls_6241(_SafeCls_6062(_loc1_.findChildByName("group_pic_bitmap")).widget);
            _loc2_.type = "group";
            _loc2_.badgeId = _loc5_.badgeCode;
            _loc2_.groupId = _loc5_.groupId;
            _SafeStr_7617.addListItem(_loc1_);
         }
         refreshGroupListSelection();
         _SafeStr_2590.localization.registerParameter("extendedprofile.groups.count","count",_SafeStr_2158.guilds.length.toString());
         if(_SafeStr_2158.guilds.length < 1)
         {
            _loc4_ = _SafeCls_5986(_window.findChildByName("group_cont"));
            _loc4_.removeChildAt(0);
            _loc4_.addChild(_SafeStr_8294);
            _SafeStr_8294.findChildByName("no_groups_caption").caption = _SafeStr_2590.localization.getLocalization(_loc3_ ? "extendedprofile.nogroups.me" : "extendedprofile.nogroups.user");
            _SafeStr_8294.findChildByName("view_groups_button").visible = true;
         }
      }
      
      private function refreshGroupListSelection() : void
      {
         var _loc2_:int = 0;
         var _loc1_:_SafeCls_5986 = null;
         _loc2_ = 0;
         while(_loc2_ < _SafeStr_7617.numListItems)
         {
            _loc1_ = _SafeCls_5986(_SafeStr_7617.getListItemAt(_loc2_));
            _loc1_.findChildByName("bg_selected_bitmap").visible = _SafeStr_6831 == _loc1_.id;
            _loc1_.findChildByName("bg_unselected_bitmap").visible = _SafeStr_6831 != _loc1_.id;
            _loc2_++;
         }
      }
      
      private function refreshHeader() : void
      {
         var _loc1_:* = _SafeStr_2158.userId == _SafeStr_2590.avatarId;
         var _loc2_:Boolean = _SafeStr_2158.isHidden && !_loc1_;
         _window.findChildByName("motto_txt").caption = _SafeStr_2158.motto;
         _window.findChildByName("status_txt").visible = _SafeStr_2158.isFriend || _loc1_;
         _window.findChildByName("friend_request_sent_txt").visible = _SafeStr_2158.isFriendRequestSent;
         _window.findChildByName("online_icon").visible = _SafeStr_2158.isOnline;
         _window.findChildByName("offline_icon").visible = !_SafeStr_2158.isOnline && !_SafeStr_2158.isHidden;
         _window.findChildByName("hidden_icon").visible = !_SafeStr_2158.isOnline && _SafeStr_2158.isHidden;
         _window.findChildByName("status").invalidate();
         _SafeStr_2590.localization.registerParameter("extendedprofile.username","username",_SafeStr_2158.userName);
         _SafeStr_2590.localization.registerParameter("extendedprofile.created","created",_SafeStr_2158.creationDate);
         _SafeStr_2590.localization.registerParameter("extendedprofile.activitypoints","activitypoints",_SafeStr_2158.achievementScore.toString());
         _SafeStr_2590.localization.registerParameter("extendedprofile.last.login","lastlogin",_SafeStr_2158.lastAccessSinceInSeconds == -1 ? "-" : FriendlyTime.getFriendlyTime(_SafeStr_2590.localization,_SafeStr_2158.lastAccessSinceInSeconds,".ago"));
         _SafeStr_2590.localization.registerParameter("extendedprofile.friends.count","count",_SafeStr_2158.friendCount == -1 ? "-" : _SafeStr_2158.friendCount.toString());
         _window.findChildByName("bottom").visible = !_loc2_;
         _window.findChildByName("full_profile_hidden").visible = _loc2_;
         refreshAvatarImage();
         var _loc3_:Boolean = _SafeStr_2158.isFriend || _loc1_;
         _window.findChildByName("addasfriend_button").visible = !_SafeStr_2158.isFriend && !_SafeStr_2158.isFriendRequestSent && !_loc1_ && _SafeStr_2590.friendlist.canBeAskedForAFriend(_SafeStr_2158.userId);
         _window.findChildByName("ok_icon").visible = _loc3_;
         _window.findChildByName("status_txt").visible = _loc3_;
         _window.findChildByName("status_txt").caption = _SafeStr_2590.localization.getLocalization(_SafeStr_2158.isFriend ? "extendedprofile.friend" : "extendedprofile.me");
         _window.findChildByName("change_own_attributes").visible = _loc1_;
         _window.findChildByName("levelValue").caption = _SafeStr_2158.accountLevel.toString();
         _window.findChildByName("starGemCount").caption = _SafeStr_2158.starGemCount.toString();
      }
      
      private function refreshRelationships() : void
      {
         var _loc1_:Boolean = _SafeStr_2590.getBoolean("relationship.status.enabled");
         if(_loc1_ && _window)
         {
            _window.findChildByName("rel_status_label_txt").visible = true;
            for each(var _loc2_ in _SafeCls_6134.displayableStatuses)
            {
               setRelationshipDetails(_loc2_);
            }
         }
      }
      
      private function setRelationshipDetails(param1:int) : void
      {
         var _loc4_:_SafeCls_2084 = _SafeStr_2300.getValue(param1);
         var _loc5_:String = _SafeCls_6134.statusAsString(param1);
         var _loc6_:_SafeCls_5959 = _window.findChildByName(_loc5_ + "_txt");
         var _loc3_:_SafeCls_5959 = _window.findChildByName(_loc5_ + "_friend_name_link_text");
         var _loc2_:_SafeCls_6062 = _SafeCls_6062(_window.findChildByName(_loc5_ + "_head"));
         if(_loc4_ && _loc4_.friendCount > 0)
         {
            _loc3_.caption = _loc4_.randomFriendName;
            _loc2_.visible = true;
            _SafeCls_6167(_loc2_.widget).figure = _loc4_.randomFriendFigure;
            if(_loc4_.friendCount > 1)
            {
               _loc6_.visible = true;
               _loc6_.invalidate();
               _loc6_.caption = _SafeStr_2590.localization.getLocalizationWithParams("extendedprofile.relstatus.others." + _loc5_,"","count","" + (_loc4_.friendCount - 1));
            }
            else
            {
               _loc6_.visible = false;
            }
         }
         else
         {
            _loc2_.visible = false;
            _loc3_.caption = "${extendedprofile.add.friends}";
            _loc6_.caption = "${extendedprofile.no.friends.in.this.category}";
            _loc6_.visible = true;
         }
      }
      
      public function onGroupDetails(param1:_SafeCls_1466) : void
      {
         var _loc2_:_SafeCls_5986 = null;
         if(_SafeStr_6831 == param1.groupId)
         {
            _loc2_ = _SafeCls_5986(_window.findChildByName("group_cont"));
            _loc2_.removeChildAt(0);
            _loc2_.invalidate();
            _SafeStr_8118.onGroupDetails(_loc2_,param1);
         }
      }
      
      public function onRelationshipStatusInfo(param1:int, param2:_SafeCls_58) : void
      {
         if(_SafeStr_2158 && relationshipUpdateExpected)
         {
            _SafeStr_2300 = param2.clone();
            refreshRelationships();
            relationshipUpdateExpected = false;
         }
      }
      
      public function onUserBadges(param1:int, param2:Array) : void
      {
         var _loc4_:int = 0;
         var _loc3_:_SafeCls_6241 = null;
         if(_SafeStr_2158 && badgeUpdateExpected && _window != null)
         {
            _loc4_ = 0;
            while(_loc4_ < 5)
            {
               _loc3_ = _SafeCls_6241(_SafeCls_6062(_window.findChildByName("badge_" + _loc4_)).widget);
               _loc3_.type = "normal";
               _loc3_.badgeId = _loc4_ < param2.length ? param2[_loc4_] : "";
               _loc4_++;
            }
            badgeUpdateExpected = false;
         }
      }
      
      private function setProc(param1:String, param2:Function) : void
      {
         var _loc3_:_SafeCls_5959 = _window.findChildByName(param1);
         _loc3_.mouseThreshold = 0;
         _loc3_.procedure = param2;
      }
      
      private function onAddAsFriend(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeStr_2590.friendlist.askForAFriend(_SafeStr_2158.userId,_SafeStr_2158.userName);
         _SafeStr_2158.isFriendRequestSent = true;
         refresh();
      }
      
      private function onRooms(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeStr_2590.newNavigator.performSearch("hotel_view","owner:" + _SafeStr_2158.userName);
      }
      
      private function onRelationshipLink(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc4_:String = null;
         var _loc3_:_SafeCls_2084 = null;
         var _loc5_:int = 0;
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         if(param1.target != null && param2.name != null && _SafeStr_2300 != null)
         {
            _loc4_ = param2.name.substr(0,param2.name.indexOf("_"));
            _loc3_ = _SafeStr_2300.getValue(_SafeCls_6134.stringAsStatus(_loc4_));
            if(_loc3_ != null)
            {
               _loc5_ = _loc3_.randomFriendId;
               if(_loc5_)
               {
                  _SafeStr_2590.showExtendedProfile(_loc5_);
               }
            }
            else
            {
               _SafeStr_2590.windowManager.alert("${extendedprofile.add.friends.alert.title}","${extendedprofile.add.friends.alert.body}",0,addFriendsAlertCallback);
            }
         }
      }
      
      private function onViewGroups(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeStr_2590.navigator.performGuildBaseSearch();
      }
      
      private function onSelectGroup(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeStr_6831 = param2.id;
         _SafeStr_2590.send(new _SafeCls_286(_SafeStr_6831,false));
         _SafeStr_2590.send(new _SafeCls_1158("HabboGroups","" + param2.id,"select"));
         this.refreshGroupListSelection();
      }
      
      private function onMakeFavourite(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeStr_2590.send(new _SafeCls_280(param2.id));
         _SafeStr_2590.send(new _SafeCls_1158("HabboGroups","" + param2.parent.id,"make favourite"));
         _SafeStr_6831 = param2.id;
      }
      
      private function onClearFavourite(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeStr_2590.send(new _SafeCls_1000(param2.id));
         _SafeStr_2590.send(new _SafeCls_1158("HabboGroups","" + param2.parent.id,"clear favourite"));
         _SafeStr_6831 = param2.id;
      }
      
      private function onClose(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         close();
      }
      
      private function onChangeLooks(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeStr_2590.context.createLinkEvent("avatareditor/open");
      }
      
      private function onChangeBadges(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeStr_2590.context.createLinkEvent("inventory/open/badges");
      }
      
      public function close() : void
      {
         if(_window != null)
         {
            _window.visible = false;
         }
      }
      
      private function refreshAvatarImage(param1:Boolean = false) : void
      {
         var _loc2_:_SafeCls_6062 = _SafeCls_6062(_window.findChildByName("avatar_image"));
         var _loc3_:_SafeCls_6167 = _SafeCls_6167(_loc2_.widget);
         _loc3_.figure = _SafeStr_2158.figure;
      }
      
      public function updateVisibleExtendedProfile(param1:int) : void
      {
         if(_window != null && Boolean(_window.visible) && _SafeStr_2158 != null && _SafeStr_2158.userId != param1)
         {
            _SafeStr_2590.send(new _SafeCls_450(param1));
         }
      }
      
      public function get badgeUpdateExpected() : Boolean
      {
         return _SafeStr_9732;
      }
      
      public function set badgeUpdateExpected(param1:Boolean) : void
      {
         _SafeStr_9732 = param1;
      }
      
      public function set relationshipUpdateExpected(param1:Boolean) : void
      {
         _SafeStr_9872 = param1;
      }
      
      public function get relationshipUpdateExpected() : Boolean
      {
         return _SafeStr_9872;
      }
      
      private function addFriendsAlertCallback(param1:_SafeCls_5964, param2:_SafeCls_5966) : void
      {
         if(param2.type == "WE_OK")
         {
            _SafeStr_2590.context.createLinkEvent("friendbar/findfriends");
            close();
         }
         param1.dispose();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_280 = "_-d1E"
 * @identifier _SafeCls_286 = "_-62b"
 * @identifier _SafeCls_450 = "_-PF"
 * @identifier _SafeCls_918 = "_-A1e"
 * @identifier _SafeCls_1000 = "_-51t"
 * @identifier _SafeCls_1094 = "_-Pa"
 * @identifier _SafeCls_1158 = "_-q1Q"
 * @identifier _SafeCls_1466 = "_-z1X"
 * @identifier _SafeCls_1897 = "_-l10"
 * @identifier _SafeCls_2071 = "_-L2D"
 * @identifier _SafeCls_2084 = "_-a1D"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5964 = "_-H1p"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6134 = "_-4A"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6167 = "_-AY"
 * @identifier _SafeCls_6241 = "_-aM"
 * @identifier _SafePkg_162 = "_-529"
 * @identifier _SafePkg_166 = "_-71J"
 * @identifier _SafePkg_296 = "_-x1E"
 * @identifier _SafeStr_2158 = "_-G1A"
 * @identifier _SafeStr_2300 = "_-t0"
 * @identifier _SafeStr_2590 = "_-H1t"
 * @identifier _SafeStr_6831 = "_-L2U"
 * @identifier _SafeStr_7617 = "_-F23"
 * @identifier _SafeStr_8118 = "_-R1s"
 * @identifier _SafeStr_8294 = "_-I1Q"
 * @identifier _SafeStr_8872 = "_-v5"
 * @identifier _SafeStr_9306 = "_-L1t"
 * @identifier _SafeStr_9732 = "_-NQ"
 * @identifier _SafeStr_9872 = "_-jy"
 */
