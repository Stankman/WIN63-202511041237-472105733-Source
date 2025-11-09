package com.sulake.habbo.groups
{
   import _SafePkg_162._SafeCls_1466;
   import _SafePkg_166._SafeCls_176;
   import _SafePkg_166._SafeCls_1247;
   import _SafePkg_166._SafeCls_448;
   import _SafePkg_296._SafeCls_1158;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_6061;
   import com.sulake.core.window.utils._SafeCls_5964;
   import com.sulake.habbo.utils.HabboWebTools;
   import com.sulake.habbo.window.widgets._SafeCls_6241;
   
   public class GroupDetailsCtrl implements _SafeCls_47
   {
      
      private var _SafeStr_2590:HabboGroupsManager;
      
      private var _window:_SafeCls_5986;
      
      private var _selectedGroup:_SafeCls_1466;
      
      public function GroupDetailsCtrl(param1:HabboGroupsManager, param2:Boolean)
      {
         super();
         _SafeStr_2590 = param1;
      }
      
      public function dispose() : void
      {
         _SafeStr_2590 = null;
         _selectedGroup = null;
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2590 == null;
      }
      
      private function prepareWindow(param1:_SafeCls_5986) : void
      {
         if(_window != null)
         {
            return;
         }
         _window = _SafeCls_5986(_SafeStr_2590.getXmlWindow("group"));
         setProc("group_room_link_region",onRoomLink);
         setProc("manage_guild_region",onManageGuild);
         setProc("delete_guild_region",onDeleteGuild);
         setProc("members_region",onMembers);
         setProc("pending_members_region",onPendingMembers);
         setProc("show_groups_link_region",onShowGroups);
         setProc("buy_furni_link_region",onBuyFurni);
         _window.findChildByName("leave_button").procedure = onLeave;
         _window.findChildByName("join_button").procedure = onJoin;
         _window.findChildByName("request_membership_button").procedure = onJoin;
      }
      
      private function attachWindow(param1:_SafeCls_5986) : void
      {
         if(param1.getChildIndex(_window) == -1)
         {
            param1.addChild(_window);
         }
      }
      
      public function onGroupDetails(param1:_SafeCls_5986, param2:_SafeCls_1466) : void
      {
         _selectedGroup = param2;
         prepareWindow(param1);
         attachWindow(param1);
         var _loc10_:_SafeCls_5959 = _window.findChildByName("group_decorate_icon_region");
         var _loc9_:_SafeCls_5959 = _window.findChildByName("group_name");
         _loc9_.caption = param2.groupName;
         _loc10_.visible = param2.membersCanDecorate;
         _loc9_.x = param2.membersCanDecorate ? _loc10_.x + _loc10_.width : _loc10_.x;
         var _loc6_:ITextWindow = ITextWindow(_window.findChildByName("group_description"));
         _loc6_.caption = param2.description;
         _loc6_.height = _loc6_.textHeight + 5;
         _window.findChildByName("group_description_scrollbar").visible = _loc6_.height > _window.findChildByName("group_description_item_list").height;
         var _loc8_:Boolean = _selectedGroup.hasBoard;
         _window.findChildByName("show_forum_link_region").visible = _loc8_;
         _window.findChildByName("show_forum_link").visible = _loc8_;
         if(_loc8_)
         {
            setProc("show_forum_link_region",onForumLink);
         }
         _SafeStr_2590.windowManager.registerLocalizationParameter("group.created","date","" + param2.creationDate);
         _SafeStr_2590.windowManager.registerLocalizationParameter("group.created","owner","" + param2.ownerName);
         _window.findChildByName("created_txt").caption = _SafeStr_2590.localization.getLocalization("group.created");
         _SafeStr_2590.windowManager.registerLocalizationParameter("group.membercount","totalMembers","" + param2.totalMembers);
         _window.findChildByName("members_txt").caption = _SafeStr_2590.localization.getLocalization("group.membercount");
         _window.findChildByName("group_room_link_region").visible = param2.roomId > -1;
         _SafeStr_2590.windowManager.registerLocalizationParameter("group.linktobase","room_name",param2.roomName);
         _window.findChildByName("group_room_link").caption = _SafeStr_2590.localization.getLocalization("group.linktobase");
         var _loc4_:_SafeCls_6241 = _SafeCls_6062(_window.findChildByName("group_logo")).widget as _SafeCls_6241;
         _loc4_.badgeId = _selectedGroup.badgeCode;
         _loc4_.groupId = _selectedGroup.groupId;
         _window.findChildByName("join_button").visible = param2.joiningAllowed;
         _window.findChildByName("join_button").enable();
         _window.findChildByName("request_membership_button").visible = param2.requestMembershipAllowed;
         _window.findChildByName("leave_button").visible = param2.leaveAllowed;
         _window.findChildByName("membership_pending_txt").visible = param2.status == 2;
         _window.findChildByName("youaremember_txt").visible = !_selectedGroup.isGuild && param2.status == 1;
         _window.findChildByName("youaremember_icon").visible = !_selectedGroup.isGuild && param2.status == 1;
         var _loc5_:_SafeCls_5959 = _window.findChildByName("pending_members_region");
         _loc5_.visible = _selectedGroup.pendingMemberCount > 0;
         if(_selectedGroup.pendingMemberCount > 0)
         {
            _SafeStr_2590.windowManager.registerLocalizationParameter("group.pendingmembercount","amount","" + param2.pendingMemberCount);
            _window.findChildByName("pending_members_txt").caption = _SafeStr_2590.localization.getLocalization("group.pendingmembercount");
         }
         var _loc3_:_SafeCls_5959 = _window.findChildByName("manage_guild_region");
         _loc3_.visible = _selectedGroup.isOwner && _selectedGroup.isGuild;
         _loc3_.y = _loc5_.visible ? _loc5_.y + 16 : _loc5_.y;
         var _loc7_:_SafeCls_5959 = _window.findChildByName("delete_guild_region");
         _loc7_.visible = _selectedGroup.isGuild && _SafeStr_2590.groupDeletionEnabled && (_selectedGroup.isOwner || _SafeStr_2590.sessionDataManager.hasSecurity(5));
         _loc7_.y = _loc3_.visible ? _loc3_.y + 16 : _loc5_.y;
         _window.findChildByName("you_are_owner_region").visible = _selectedGroup.isGuild && _selectedGroup.isOwner;
         _window.findChildByName("you_are_admin_region").visible = _selectedGroup.isGuild && _selectedGroup.isAdmin && !_selectedGroup.isOwner;
         _window.findChildByName("you_are_member_region").visible = _selectedGroup.isGuild && (_selectedGroup.status == 1 && !(_selectedGroup.isAdmin || _selectedGroup.isOwner));
         getGroupTypeRegion(0).visible = false;
         getGroupTypeRegion(1).visible = false;
         getGroupTypeRegion(2).visible = false;
         if(getGroupTypeRegion(param2.type) != null)
         {
            getGroupTypeRegion(param2.type).visible = true;
         }
      }
      
      private function getGroupTypeRegion(param1:int) : _SafeCls_5959
      {
         return _window.findChildByName("grouptype_region_" + param1);
      }
      
      private function getGroupTypeIcon(param1:int) : _SafeCls_5959
      {
         return _window.findChildByName("grouptype_icon_" + param1);
      }
      
      private function setProc(param1:String, param2:Function) : void
      {
         var _loc3_:_SafeCls_5959 = _window.findChildByName(param1);
         _loc3_.mouseThreshold = 0;
         _loc3_.procedure = param2;
      }
      
      private function onLeave(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeStr_2590.trackGoogle("groupDetails","leaveGroup");
         _SafeStr_2590.handleUserKick(_SafeStr_2590.avatarId,_selectedGroup.groupId);
      }
      
      private function onJoin(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeStr_2590.trackGoogle("groupDetails","joinGroup");
         _window.findChildByName("join_button").disable();
         _SafeStr_2590.send(new _SafeCls_448(_selectedGroup.groupId));
         _SafeStr_2590.send(new _SafeCls_1158("HabboGroups","" + _selectedGroup.groupId,"join"));
      }
      
      private function onRoomLink(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeStr_2590.trackGoogle("groupDetails","groupBaseRoom");
         _SafeStr_2590.navigator.goToPrivateRoom(_selectedGroup.roomId);
         _SafeStr_2590.send(new _SafeCls_1158("HabboGroups","" + _selectedGroup.groupId,"base"));
      }
      
      private function onForumLink(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeStr_2590.openGroupForum(_selectedGroup.groupId);
      }
      
      private function openExternalLink(param1:String) : void
      {
         if(param1 != "")
         {
            _SafeStr_2590.windowManager.alert("${catalog.alert.external.link.title}","${catalog.alert.external.link.desc}",0,onExternalLink);
            HabboWebTools.navigateToURL(param1,"_empty");
         }
      }
      
      private function onExternalLink(param1:_SafeCls_5964, param2:_SafeCls_5966) : void
      {
         param1.dispose();
      }
      
      private function onManageGuild(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeStr_2590.trackGoogle("groupDetails","groupManage");
         _SafeStr_2590.send(new _SafeCls_176(_selectedGroup.groupId));
      }
      
      private function onDeleteGuild(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeStr_2590.windowManager.confirm("${group.deleteconfirm.title}","${group.deleteconfirm.desc}",0,onDeleteGuildConfirmation);
      }
      
      private function onDeleteGuildConfirmation(param1:_SafeCls_6061, param2:_SafeCls_5966) : void
      {
         param1.dispose();
         if(param2.type == "WE_OK")
         {
            _SafeStr_2590.trackGoogle("groupDetails","groupDelete");
            _SafeStr_2590.send(new _SafeCls_1247(_selectedGroup.groupId));
         }
      }
      
      private function onMembers(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeStr_2590.trackGoogle("groupDetails","groupMembers");
         _SafeStr_2590.guildMembersWindowCtrl.onMembersClick(_selectedGroup.groupId,0);
      }
      
      private function onPendingMembers(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeStr_2590.trackGoogle("groupDetails","groupPendingMembers");
         _SafeStr_2590.guildMembersWindowCtrl.onMembersClick(_selectedGroup.groupId,2);
      }
      
      private function onShowGroups(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeStr_2590.trackGoogle("groupDetails","hottestGroups");
         _SafeStr_2590.navigator.performGuildBaseSearch();
      }
      
      private function onBuyFurni(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeStr_2590.trackGoogle("groupDetails","groupFurni");
         _SafeStr_2590.openCatalog("guild_custom_furni");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_176 = "_-J1e"
 * @identifier _SafeCls_448 = "_-op"
 * @identifier _SafeCls_1158 = "_-q1Q"
 * @identifier _SafeCls_1247 = "_-cL"
 * @identifier _SafeCls_1466 = "_-z1X"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5964 = "_-H1p"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6061 = "_-82X"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6241 = "_-aM"
 * @identifier _SafePkg_162 = "_-529"
 * @identifier _SafePkg_166 = "_-71J"
 * @identifier _SafePkg_296 = "_-x1E"
 * @identifier _SafeStr_2590 = "_-H1t"
 */
