package com.sulake.habbo.groups
{
   import _SafePkg_162._SafeCls_844;
   import _SafePkg_162._SafeCls_324;
   import _SafePkg_162._SafeCls_442;
   import _SafePkg_162._SafeCls_1488;
   import _SafePkg_162._SafeCls_245;
   import _SafePkg_162._SafeCls_1107;
   import _SafePkg_162._SafeCls_1532;
   import _SafePkg_166._SafeCls_322;
   import _SafePkg_166._SafeCls_165;
   import _SafePkg_166._SafeCls_1315;
   import _SafePkg_166._SafeCls_438;
   import _SafePkg_166._SafeCls_450;
   import _SafePkg_166._SafeCls_1259;
   import _SafePkg_166._SafeCls_1116;
   import _SafePkg_166._SafeCls_754;
   import _SafePkg_1357._SafeCls_1950;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IIconWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6144;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.utils.InfoText;
   import com.sulake.habbo.utils.LoadingIcon;
   import com.sulake.habbo.window.widgets._SafeCls_6167;
   import com.sulake.habbo.window.widgets._SafeCls_6241;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.utils.Timer;
   
   public class GuildMembersWindowCtrl implements _SafeCls_47
   {
      
      private static const MEMBER_SPACING:Point = new Point(5,5);
      
      private var _SafeStr_2590:HabboGroupsManager;
      
      private var _window:_SafeCls_6138;
      
      private var _groupId:int;
      
      private var _SafeStr_7100:Timer = new Timer(1000,1);
      
      private var _SafeStr_2158:_SafeCls_1488;
      
      private var _SafeStr_3378:InfoText;
      
      private var _loadingIcon:LoadingIcon;
      
      public function GuildMembersWindowCtrl(param1:HabboGroupsManager)
      {
         super();
         _SafeStr_2590 = param1;
         _SafeStr_7100.addEventListener("timer",onSearchTimer);
         _loadingIcon = new LoadingIcon();
      }
      
      public function dispose() : void
      {
         _SafeStr_2590 = null;
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_3378 != null)
         {
            _SafeStr_3378.dispose();
            _SafeStr_3378 = null;
         }
         if(_SafeStr_7100)
         {
            _SafeStr_7100.removeEventListener("timer",onSearchTimer);
            _SafeStr_7100.stop();
            _SafeStr_7100 = null;
         }
         if(_loadingIcon)
         {
            _loadingIcon.dispose();
            _loadingIcon = null;
         }
      }
      
      private function setSearchingIcon(param1:Boolean) : void
      {
         if(_window)
         {
            _loadingIcon.setVisible(IIconWindow(_window.findChildByName("searching_icon")),param1);
         }
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2590 == null;
      }
      
      public function onGuildMembers(param1:IMessageEvent) : void
      {
         _SafeStr_2158 = _SafeCls_324(param1).data;
         show();
         populateSearchTypes();
         populateUserNameFilter();
      }
      
      public function onGuildMembershipUpdated(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_442 = _SafeCls_442(param1);
         if(_SafeStr_2158 != null && _SafeStr_2158.groupId == _loc2_.guildId)
         {
            _SafeStr_2158.update(_loc2_.data);
            reload();
         }
      }
      
      public function onGuildMemberMgmtFailed(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_844 = _SafeCls_844(param1);
         var _loc3_:int = _loc2_.reason;
         var _loc4_:String = "group.membermgmt.fail." + _loc3_;
         var _loc5_:String = _SafeStr_2590.localization.getLocalization(_loc4_,_loc4_);
         _SafeStr_2590.windowManager.alert("${group.membermgmt.fail.title}",_loc5_,0,null);
         if(_SafeStr_2158 != null && _SafeStr_2158.groupId == _loc2_.guildId && _window != null && Boolean(_window.visible))
         {
            doSearch(_SafeStr_2158.pageIndex);
         }
      }
      
      public function onGuildMembershipRejected(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_245 = _SafeCls_245(param1);
         if(_window && _window.visible && _SafeStr_2158 != null && _SafeStr_2158.groupId == _loc2_.getParser().guildId)
         {
            doSearch(_SafeStr_2158.pageIndex);
         }
      }
      
      public function onMembershipRequested(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1950 = _SafeCls_1107(param1).getParser();
         if(_window && _window.visible && _SafeStr_2158 != null && _SafeStr_2158.groupId == _loc2_.groupId)
         {
            doSearch(_SafeStr_2158.pageIndex);
         }
      }
      
      public function onMembersClick(param1:int, param2:int) : void
      {
         if(!_SafeStr_2590.getBoolean("groupMembers.enabled"))
         {
            return;
         }
         if(_window != null && Boolean(_window.visible) && _groupId == param1)
         {
            close();
         }
         else
         {
            if(_SafeStr_3378)
            {
               _SafeStr_3378.goBackToInitialState();
            }
            _groupId = param1;
            _SafeStr_2590.send(new _SafeCls_1315(param1,0,"",param2));
         }
      }
      
      public function show() : void
      {
         prepareWindow();
         refresh();
         _window.visible = true;
         _window.activate();
      }
      
      public function reload() : void
      {
         if(_window != null && Boolean(_window.visible))
         {
            refresh();
         }
      }
      
      private function refresh() : void
      {
         var _loc4_:int = 0;
         var _loc5_:String = null;
         var _loc6_:String = null;
         _SafeStr_2590.localization.registerParameter("group.members.title","groupName",_SafeStr_2158.groupName);
         var _loc7_:_SafeCls_5986 = _SafeCls_5986(_window.findChildByName("members_cont"));
         var _loc8_:Array = _SafeStr_2158.entries;
         _loc4_ = 0;
         while(_loc4_ < _SafeStr_2158.pageSize)
         {
            refreshEntry(_loc7_,_loc4_,_loc8_[_loc4_]);
            _loc4_++;
         }
         var _loc1_:_SafeCls_6241 = _SafeCls_6062(_window.findChildByName("group_logo")).widget as _SafeCls_6241;
         _loc1_.badgeId = _SafeStr_2158.badgeCode;
         _loc1_.groupId = _SafeStr_2158.groupId;
         var _loc3_:String = _SafeStr_2590.localization.getLocalization("group.members.pageinfo");
         var _loc2_:Array = _loc3_.split("%page%");
         if(_loc2_.length == 2)
         {
            _loc5_ = _loc2_[0];
            _loc6_ = _loc2_[1];
            pageTextStart.text = _loc5_.replace("%amount%",_SafeStr_2158.totalEntries);
            pageTextEnd.text = _loc6_.replace("%totalPages%",_SafeStr_2158.totalPages);
            pageNumberInput.text = _SafeStr_2158.pageIndex + 1 + "";
         }
         _window.findChildByName("previous_page_button").visible = hasPreviousPage();
         _window.findChildByName("next_page_button").visible = hasNextPage();
      }
      
      private function onPageInputClickAway(param1:WindowMouseEvent) : void
      {
         navigateToInputPage();
      }
      
      private function onPageInputDown(param1:WindowKeyboardEvent) : void
      {
         var _loc2_:WindowKeyboardEvent = param1 as WindowKeyboardEvent;
         if(_loc2_ == null)
         {
            return;
         }
         if(_loc2_.keyCode == 13)
         {
            navigateToInputPage();
         }
      }
      
      private function navigateToInputPage() : void
      {
         var _loc2_:int = int(pageNumberInput.text);
         var _loc1_:int = limitPageIndex(_loc2_ - 1) + 1;
         if(_loc1_ != _loc2_)
         {
            pageNumberInput.text = String(_loc1_);
         }
         doSearch(_loc1_ - 1);
      }
      
      private function prepareWindow() : void
      {
         if(_window != null)
         {
            return;
         }
         _window = _SafeCls_6138(_SafeStr_2590.getXmlWindow("guild_members_window"));
         _window.findChildByTag("close").procedure = onClose;
         _window.findChildByName("previous_page_button").procedure = onPreviousPage;
         _window.findChildByName("next_page_button").procedure = onNextPage;
         _SafeStr_3378 = new InfoText(ITextFieldWindow(_window.findChildByName("filter_members_input")),_SafeStr_2590.localization.getLocalization("group.members.searchinfo"));
         pageNumberInput.restrict = "0-9";
         pageNumberInput.addEventListener("WKE_KEY_DOWN",onPageInputDown);
         pageNumberInput.addEventListener("WME_CLICK_AWAY",onPageInputClickAway);
         _window.center();
      }
      
      private function onClose(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         close();
      }
      
      public function close() : void
      {
         if(_window != null)
         {
            _groupId = 0;
            _window.visible = false;
         }
      }
      
      private function refreshEntry(param1:_SafeCls_5986, param2:int, param3:_SafeCls_1532) : void
      {
         var _loc4_:_SafeCls_5986 = _SafeCls_5986(param1.getChildAt(param2));
         if(_loc4_ == null)
         {
            if(param3 == null)
            {
               return;
            }
            _loc4_ = getListEntry();
            _loc4_.tags[0] = "" + param2;
            param1.addChild(_loc4_);
            _loc4_.x = param2 % 2 == 0 ? 0 : _loc4_.width + MEMBER_SPACING.x;
            _loc4_.y = Math.floor(param2 / 2) * (_loc4_.height + MEMBER_SPACING.y);
         }
         if(param3 != null)
         {
            refreshUserEntry(_loc4_,param3);
            _loc4_.visible = true;
         }
         else
         {
            _loc4_.visible = false;
         }
      }
      
      public function refreshUserEntry(param1:_SafeCls_5986, param2:_SafeCls_1532) : void
      {
         var _loc8_:* = false;
         param1.findChildByName("user_name_txt").caption = param2.userName;
         param1.findChildByName("icon_owner").visible = param2.owner;
         this.setAdminState(param2.member,param2.admin,param1);
         var _loc5_:_SafeCls_5959 = param1.findChildByName("admin_container");
         _loc5_.visible = !_loc8_ && (param2.admin || _SafeStr_2158.allowedToManage);
         var _loc9_:IRegionWindow = IRegionWindow(param1.findChildByName("bg_region"));
         _loc9_.id = param2.userId;
         this.setRemoveState(false,param1);
         this.setActionLinkState(false,param1);
         _loc8_ = param2.userId == _SafeStr_2590.avatarId;
         var _loc11_:IRegionWindow = IRegionWindow(param1.findChildByName("remove_region"));
         _loc11_.toolTipCaption = _SafeStr_2590.localization.getLocalization(param2.member ? "group.members.kick" : "group.members.reject");
         _loc11_.visible = !param2.owner && !_loc8_ && _SafeStr_2158.allowedToManage && !param2.blocked;
         _loc11_.id = param2.userId;
         var _loc6_:Boolean = param2.member && !param2.owner && !_loc8_ && _SafeStr_2158.allowedToManage && _SafeStr_2590.getBoolean("group.blocking.enabled") && !param2.blocked;
         var _loc3_:IRegionWindow = IRegionWindow(param1.findChildByName("block_region"));
         _loc3_.toolTipCaption = _SafeStr_2590.localization.getLocalization("group.members.block");
         _loc3_.visible = _loc6_;
         _loc3_.id = param2.userId;
         var _loc4_:Boolean = !_loc8_ && _SafeStr_2158.allowedToManage;
         var _loc10_:IRegionWindow = IRegionWindow(param1.findChildByName("action_link_region"));
         _loc10_.visible = _loc4_;
         _loc10_.id = param2.userId;
         var _loc7_:ITextWindow = ITextWindow(param1.findChildByName("member_since_txt"));
         _loc7_.visible = !_loc4_ && param2.memberSince != "";
         _SafeStr_2590.localization.registerParameter("group.members.since","date",param2.memberSince);
         _loc7_.caption = _SafeStr_2590.localization.getLocalization("group.members.since");
         _SafeCls_6167(_SafeCls_6062(param1.findChildByName("avatar_image")).widget).figure = param2.figure;
         if(param2.blocked)
         {
            setActionLink(param1,"group.members.unblock",false);
         }
         else if(param2.owner)
         {
            setActionLink(param1,"group.members.owner",false);
         }
         else if(param2.admin)
         {
            setActionLink(param1,"group.members.removerights",true);
         }
         else if(param2.member)
         {
            setActionLink(param1,"group.members.giverights",true);
         }
         else
         {
            setActionLink(param1,"group.members.accept",true);
         }
      }
      
      public function getListEntry() : _SafeCls_5986
      {
         var _loc1_:_SafeCls_5986 = _SafeCls_5986(_SafeStr_2590.getXmlWindow("member_entry"));
         var _loc3_:IRegionWindow = IRegionWindow(_loc1_.findChildByName("bg_region"));
         _loc3_.procedure = onBg;
         var _loc2_:IRegionWindow = IRegionWindow(_loc1_.findChildByName("block_region"));
         _loc2_.addEventListener("WME_OVER",onRemoveMouseOver);
         _loc2_.addEventListener("WME_OUT",onRemoveMouseOut);
         _loc2_.addEventListener("WME_CLICK",onBlockMouseClick);
         var _loc5_:IRegionWindow = IRegionWindow(_loc1_.findChildByName("remove_region"));
         _loc5_.addEventListener("WME_OVER",onRemoveMouseOver);
         _loc5_.addEventListener("WME_OUT",onRemoveMouseOut);
         _loc5_.addEventListener("WME_CLICK",onRemoveMouseClick);
         var _loc4_:IRegionWindow = IRegionWindow(_loc1_.findChildByName("action_link_region"));
         _loc4_.addEventListener("WME_OVER",onActionLinkMouseOver);
         _loc4_.addEventListener("WME_OUT",onActionLinkMouseOut);
         _loc4_.addEventListener("WME_CLICK",onActionLinkClick);
         return _loc1_;
      }
      
      private function onRemoveMouseOver(param1:_SafeCls_5966) : void
      {
         var _loc2_:IRegionWindow = IRegionWindow(param1.target);
         setRemoveState(true,_loc2_);
      }
      
      private function onRemoveMouseOut(param1:_SafeCls_5966) : void
      {
         var _loc2_:IRegionWindow = IRegionWindow(param1.target);
         setRemoveState(false,_loc2_);
      }
      
      private function onRemoveMouseClick(param1:_SafeCls_5966) : void
      {
         var _loc3_:_SafeCls_5959 = param1.target;
         var _loc2_:_SafeCls_1532 = _SafeStr_2158.getUser(_loc3_.id);
         if(_loc2_ == null || _loc2_.owner)
         {
            return;
         }
         if(_loc2_.member)
         {
            _SafeStr_2590.handleUserKick(_loc3_.id,_SafeStr_2158.groupId);
         }
         else
         {
            _SafeStr_2590.send(new _SafeCls_1259(_SafeStr_2158.groupId,_loc2_.userId));
         }
      }
      
      private function onBlockMouseClick(param1:_SafeCls_5966) : void
      {
         var _loc3_:_SafeCls_5959 = param1.target;
         var _loc2_:_SafeCls_1532 = _SafeStr_2158.getUser(_loc3_.id);
         if(_loc2_ == null || _loc2_.owner)
         {
            return;
         }
         if(_loc2_.member)
         {
            _SafeStr_2590.handleUserBlock(_loc3_.id,_SafeStr_2158.groupId);
         }
      }
      
      private function setActionLink(param1:_SafeCls_5986, param2:String, param3:Boolean) : void
      {
         var _loc4_:ITextWindow = ITextWindow(param1.findChildByName("action_link"));
         _loc4_.text = _SafeStr_2590.localization.getLocalization(param2,param2);
         _loc4_.underline = param3;
      }
      
      private function setRemoveState(param1:Boolean, param2:_SafeCls_5986) : void
      {
         param2.findChildByName("icon_close_off").visible = !param1;
         param2.findChildByName("icon_close_over").visible = param1;
         param2.findChildByName("icon_close_down").visible = false;
      }
      
      private function setActionLinkState(param1:Boolean, param2:_SafeCls_5986) : void
      {
         var _loc3_:ITextWindow = ITextWindow(param2.findChildByName("action_link"));
         _loc3_.textColor = param1 ? 4280984060 : 4285492837;
      }
      
      private function onActionLinkMouseOver(param1:_SafeCls_5966) : void
      {
         var _loc3_:IRegionWindow = IRegionWindow(param1.target);
         var _loc2_:_SafeCls_1532 = _SafeStr_2158.getUser(param1.target.id);
         if(_loc2_ == null || _loc2_.owner)
         {
            return;
         }
         setActionLinkState(true,_loc3_);
         setAdminState(_loc2_.member,!_loc2_.admin,_SafeCls_5986(_loc3_.parent));
      }
      
      private function onActionLinkMouseOut(param1:_SafeCls_5966) : void
      {
         var _loc3_:IRegionWindow = IRegionWindow(param1.target);
         setActionLinkState(false,_loc3_);
         var _loc2_:_SafeCls_1532 = _SafeStr_2158.getUser(param1.target.id);
         if(_loc2_ != null)
         {
            setAdminState(_loc2_.member,_loc2_.admin,_SafeCls_5986(_loc3_.parent));
         }
      }
      
      private function onActionLinkClick(param1:_SafeCls_5966) : void
      {
         var _loc2_:_SafeCls_1532 = _SafeStr_2158.getUser(param1.target.id);
         if(_loc2_ == null || _loc2_.owner)
         {
            return;
         }
         if(_loc2_.blocked)
         {
            _SafeStr_2590.send(new _SafeCls_1116(_SafeStr_2158.groupId,_loc2_.userId));
         }
         else if(_loc2_.admin)
         {
            _SafeStr_2590.send(new _SafeCls_754(_SafeStr_2158.groupId,_loc2_.userId));
         }
         else if(_loc2_.member)
         {
            _SafeStr_2590.send(new _SafeCls_165(_SafeStr_2158.groupId,_loc2_.userId));
         }
         else
         {
            _SafeStr_2590.send(new _SafeCls_322(_SafeStr_2158.groupId,_loc2_.userId));
         }
      }
      
      private function setAdminState(param1:Boolean, param2:Boolean, param3:_SafeCls_5986) : void
      {
         param3.findChildByName("icon_admin_off").visible = param1 && param2;
         param3.findChildByName("icon_admin_over").visible = param1 && !param2;
      }
      
      private function onBg(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _SafeStr_2590.send(new _SafeCls_450(param2.id));
         }
      }
      
      private function onFilterMembers(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WE_CHANGE")
         {
            _SafeStr_7100.reset();
            _SafeStr_7100.start();
            setSearchingIcon(true);
         }
      }
      
      private function onTypeDropmenu(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WE_SELECTED")
         {
            doSearch(0);
         }
      }
      
      private function doSearch(param1:int) : void
      {
         _SafeStr_7100.stop();
         _SafeStr_7100.reset();
         setSearchingIcon(true);
         var _loc2_:_SafeCls_1488 = _SafeStr_2158;
         var _loc3_:String = _SafeStr_3378.getText();
         var _loc4_:int = getTypeDropMenu().selection;
         _SafeStr_2590.send(new _SafeCls_1315(_loc2_.groupId,param1,_loc3_,_loc4_));
      }
      
      private function onAcceptAll(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeStr_2590.send(new _SafeCls_438(_SafeStr_2158.groupId));
      }
      
      private function getTypeDropMenu() : _SafeCls_6144
      {
         return _SafeCls_6144(_window.findChildByName("type_drop_menu"));
      }
      
      private function onSearchTimer(param1:Event) : void
      {
         if(_window != null && Boolean(_window.visible))
         {
            doSearch(0);
         }
      }
      
      private function onNextPage(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         doSearch(limitPageIndex(_SafeStr_2158.pageIndex + 1));
      }
      
      private function onPreviousPage(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         doSearch(limitPageIndex(_SafeStr_2158.pageIndex - 1));
      }
      
      private function hasPreviousPage() : Boolean
      {
         return _SafeStr_2158.pageIndex != limitPageIndex(_SafeStr_2158.pageIndex - 1);
      }
      
      private function hasNextPage() : Boolean
      {
         return _SafeStr_2158.pageIndex != limitPageIndex(_SafeStr_2158.pageIndex + 1);
      }
      
      private function limitPageIndex(param1:int) : int
      {
         var _loc2_:int = Math.ceil(_SafeStr_2158.totalEntries / _SafeStr_2158.pageSize);
         return Math.max(0,Math.min(param1,_loc2_ - 1));
      }
      
      public function get data() : _SafeCls_1488
      {
         return _SafeStr_2158;
      }
      
      private function populateSearchTypes() : void
      {
         var _loc2_:Array = [];
         _loc2_.push("${group.members.search.all}");
         _loc2_.push("${group.members.search.admins}");
         if(_SafeStr_2158.allowedToManage)
         {
            _loc2_.push("${group.members.search.pending}");
            if(_SafeStr_2590.getBoolean("group.blocking.enabled"))
            {
               _loc2_.push("${group.members.search.blocked}");
            }
         }
         var _loc1_:_SafeCls_6144 = getTypeDropMenu();
         _loc1_.procedure = null;
         _loc1_.populate(_loc2_);
         _loc1_.selection = _SafeStr_2158.allowedToManage ? _SafeStr_2158.searchType : Math.min(_SafeStr_2158.searchType,1);
         _loc1_.procedure = onTypeDropmenu;
      }
      
      private function populateUserNameFilter() : void
      {
         var _loc1_:ITextFieldWindow = _SafeStr_3378.input;
         _loc1_.procedure = null;
         if(_SafeStr_3378.getText() != _SafeStr_2158.userNameFilter)
         {
            _SafeStr_3378.setText(_SafeStr_2158.userNameFilter);
         }
         _loc1_.procedure = onFilterMembers;
         _SafeStr_7100.stop();
         setSearchingIcon(false);
      }
      
      private function get pageTextStart() : ITextWindow
      {
         return _window.findChildByName("pagina_text_start") as ITextWindow;
      }
      
      private function get pageNumberInput() : ITextFieldWindow
      {
         return _window.findChildByName("pagina_number_input") as ITextFieldWindow;
      }
      
      private function get pageTextEnd() : ITextWindow
      {
         return _window.findChildByName("pagina_text_end") as ITextWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_165 = "_-5D"
 * @identifier _SafeCls_245 = "_-M2F"
 * @identifier _SafeCls_322 = "_-02v"
 * @identifier _SafeCls_324 = "_-F16"
 * @identifier _SafeCls_438 = "_-I2v"
 * @identifier _SafeCls_442 = "_-Iw"
 * @identifier _SafeCls_450 = "_-PF"
 * @identifier _SafeCls_754 = "_-dG"
 * @identifier _SafeCls_844 = "_-Dg"
 * @identifier _SafeCls_1107 = "_-O1z"
 * @identifier _SafeCls_1116 = "_-ZQ"
 * @identifier _SafeCls_1259 = "_-Q1Q"
 * @identifier _SafeCls_1315 = "_-B2b"
 * @identifier _SafeCls_1488 = "_-M16"
 * @identifier _SafeCls_1532 = "_-ZT"
 * @identifier _SafeCls_1950 = "_-py"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6144 = "_-Qo"
 * @identifier _SafeCls_6167 = "_-AY"
 * @identifier _SafeCls_6241 = "_-aM"
 * @identifier _SafePkg_162 = "_-529"
 * @identifier _SafePkg_166 = "_-71J"
 * @identifier _SafePkg_1357 = "_-HE"
 * @identifier _SafeStr_2158 = "_-G1A"
 * @identifier _SafeStr_2590 = "_-H1t"
 * @identifier _SafeStr_3378 = "_-N1m"
 * @identifier _SafeStr_7100 = "_-S1x"
 */
