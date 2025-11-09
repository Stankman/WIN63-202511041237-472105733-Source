package com.sulake.habbo.groups
{
   import _SafePkg_162._SafeCls_1466;
   import _SafePkg_166._SafeCls_286;
   import _SafePkg_166._SafeCls_176;
   import _SafePkg_166._SafeCls_448;
   import _SafePkg_296._SafeCls_1158;
   import _SafePkg_174._SafeCls_1994;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.toolbar.events.HabboToolbarEvent;
   import com.sulake.habbo.window.widgets._SafeCls_6241;
   
   public class GroupRoomInfoCtrl implements _SafeCls_47
   {
      
      private static const TOOLBAR_EXTENSION_ID:String = "room_group_info";
      
      private var _SafeStr_2590:HabboGroupsManager;
      
      private var _window:_SafeCls_5986;
      
      private var _expanded:Boolean = true;
      
      private var _group:_SafeCls_1466;
      
      private var _SafeStr_7448:int;
      
      public function GroupRoomInfoCtrl(param1:HabboGroupsManager)
      {
         super();
         _SafeStr_2590 = param1;
      }
      
      public function dispose() : void
      {
         if(toolbarAttachAllowed())
         {
            _SafeStr_2590.toolbar.extensionView.detachExtension("room_group_info");
         }
         _SafeStr_2590 = null;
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
      
      public function onRoomInfo(param1:_SafeCls_1994) : void
      {
         if(!_SafeStr_2590.groupRoomInfoEnabled)
         {
            return;
         }
         if(param1.habboGroupId > 0)
         {
            _SafeStr_7448 = param1.habboGroupId;
            _SafeStr_2590.send(new _SafeCls_286(param1.habboGroupId,false));
         }
         else
         {
            _SafeStr_7448 = 0;
            close();
         }
      }
      
      public function onGroupDeactivated(param1:int) : void
      {
         if(param1 == _group.groupId || param1 == _SafeStr_7448)
         {
            expectedGroupId = 0;
            close();
         }
      }
      
      public function onGroupDetails(param1:_SafeCls_1466) : void
      {
         if(!_SafeStr_2590.groupRoomInfoEnabled)
         {
            return;
         }
         if(param1.groupId == _SafeStr_7448)
         {
            _expanded = true;
            _group = param1;
            refresh();
         }
      }
      
      public function isDisplayingGroup(param1:int) : Boolean
      {
         return _window != null && _group != null && param1 == _group.groupId;
      }
      
      private function refresh() : void
      {
         if(!_group.isGuild)
         {
            return;
         }
         prepareWindow();
         _window.findChildByName("bg_expanded").visible = _expanded;
         _window.findChildByName("bg_contracted").visible = !_expanded;
         _window.findChildByName("group_name_txt").visible = _expanded;
         _window.findChildByName("join_button").visible = _expanded && _group.joiningAllowed;
         _window.findChildByName("join_button").enable();
         _window.findChildByName("request_membership_button").visible = _expanded && _group.requestMembershipAllowed;
         _window.findChildByName("manage_button").visible = _expanded && _group.isOwner;
         _window.findChildByName("group_logo").visible = _expanded;
         _window.findChildByName("group_name_txt").caption = _group.groupName;
         _window.findChildByName("info_region").visible = _expanded;
         var _loc1_:_SafeCls_6241 = _SafeCls_6062(_window.findChildByName("group_logo")).widget as _SafeCls_6241;
         _loc1_.badgeId = _group.badgeCode;
         _loc1_.groupId = _group.groupId;
         _window.x = 0;
         _window.y = 0;
         _window.height = _expanded ? _window.findChildByName("bg_expanded").height : int(_window.findChildByName("bg_contracted").height);
         if(toolbarAttachAllowed())
         {
            _SafeStr_2590.toolbar.extensionView.attachExtension("room_group_info",_window,-1,["next_quest_timer","quest_tracker","event_info_window"]);
         }
      }
      
      private function prepareWindow() : void
      {
         if(this._window != null)
         {
            return;
         }
         _window = _SafeCls_5986(_SafeStr_2590.getXmlWindow("group_room_info"));
         _window.findChildByName("join_button").procedure = onJoin;
         _window.findChildByName("request_membership_button").procedure = onJoin;
         _window.findChildByName("manage_button").procedure = onManage;
         _window.findChildByName("title_region").procedure = onTitleClick;
         _window.findChildByName("info_region").procedure = onInfoClick;
      }
      
      public function close() : void
      {
         if(_window != null)
         {
            if(toolbarAttachAllowed())
            {
               _SafeStr_2590.toolbar.extensionView.detachExtension("room_group_info");
            }
            _SafeStr_7448 = 0;
            _group = null;
         }
      }
      
      private function onTitleClick(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _expanded = !_expanded;
         refresh();
         _SafeStr_2590.toolbar.events.dispatchEvent(new HabboToolbarEvent("HTE_GROUP_ROOM_INFO_CLICK"));
      }
      
      private function onInfoClick(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _SafeStr_2590.trackGoogle("groupRoomInfo","groupInfo");
            _SafeStr_2590.send(new _SafeCls_286(_group.groupId,true));
            _SafeStr_2590.toolbar.events.dispatchEvent(new HabboToolbarEvent("HTE_GROUP_ROOM_INFO_CLICK"));
         }
      }
      
      private function onManage(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _SafeStr_2590.trackGoogle("groupRoomInfo","manageGroup");
            _SafeStr_2590.send(new _SafeCls_176(_group.groupId));
            _SafeStr_2590.toolbar.events.dispatchEvent(new HabboToolbarEvent("HTE_GROUP_ROOM_INFO_CLICK"));
         }
      }
      
      private function onJoin(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _SafeStr_2590.trackGoogle("groupRoomInfo","joinGroup");
            _window.findChildByName("join_button").disable();
            _SafeStr_2590.send(new _SafeCls_448(_group.groupId));
            _SafeStr_2590.send(new _SafeCls_1158("HabboGroups","" + _group.groupId,"join"));
            _SafeStr_2590.toolbar.events.dispatchEvent(new HabboToolbarEvent("HTE_GROUP_ROOM_INFO_CLICK"));
         }
      }
      
      public function set expectedGroupId(param1:int) : void
      {
         _SafeStr_7448 = param1;
      }
      
      private function toolbarAttachAllowed() : Boolean
      {
         return _SafeStr_2590 != null && _SafeStr_2590.toolbar != null && _SafeStr_2590.toolbar.extensionView != null && _SafeStr_2590.toolbarAttachEnabled;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_176 = "_-J1e"
 * @identifier _SafeCls_286 = "_-62b"
 * @identifier _SafeCls_448 = "_-op"
 * @identifier _SafeCls_1158 = "_-q1Q"
 * @identifier _SafeCls_1466 = "_-z1X"
 * @identifier _SafeCls_1994 = "_-I17"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6241 = "_-aM"
 * @identifier _SafePkg_162 = "_-529"
 * @identifier _SafePkg_166 = "_-71J"
 * @identifier _SafePkg_174 = "_-y1E"
 * @identifier _SafePkg_296 = "_-x1E"
 * @identifier _SafeStr_2590 = "_-H1t"
 * @identifier _SafeStr_7448 = "_-71t"
 */
