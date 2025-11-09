package com.sulake.habbo.groups
{
   import _SafePkg_162._SafeCls_1444;
   import _SafePkg_162._SafeCls_177;
   import _SafePkg_162._SafeCls_1586;
   import _SafePkg_162._SafeCls_333;
   import _SafePkg_162._SafeCls_979;
   import _SafePkg_162._SafeCls_844;
   import _SafePkg_162._SafeCls_324;
   import _SafePkg_162._SafeCls_342;
   import _SafePkg_162._SafeCls_442;
   import _SafePkg_162._SafeCls_1488;
   import _SafePkg_162._SafeCls_245;
   import _SafePkg_162._SafeCls_1269;
   import _SafePkg_162._SafeCls_1107;
   import _SafePkg_162._SafeCls_1025;
   import _SafePkg_162._SafeCls_352;
   import _SafePkg_162._SafeCls_1041;
   import _SafePkg_162._SafeCls_379;
   import _SafePkg_162._SafeCls_1532;
   import _SafePkg_162._SafeCls_593;
   import _SafePkg_162._SafeCls_203;
   import _SafePkg_162._SafeCls_1030;
   import _SafePkg_162._SafeCls_1464;
   import _SafePkg_162._SafeCls_1897;
   import _SafePkg_162._SafeCls_549;
   import _SafePkg_162._SafeCls_161;
   import _SafePkg_162._SafeCls_1200;
   import _SafePkg_162._SafeCls_1466;
   import _SafePkg_166._SafeCls_1111;
   import _SafePkg_166._SafeCls_286;
   import _SafePkg_166._SafeCls_1173;
   import _SafePkg_166._SafeCls_450;
   import _SafePkg_166._SafeCls_191;
   import _SafePkg_1436._SafeCls_1629;
   import _SafePkg_1357._SafeCls_1651;
   import _SafePkg_1364._SafeCls_1548;
   import _SafePkg_164._SafeCls_723;
   import _SafePkg_199._SafeCls_674;
   import _SafePkg_172._SafeCls_816;
   import _SafePkg_1361._SafeCls_1934;
   import _SafePkg_1361._SafeCls_1399;
   import _SafePkg_296._SafeCls_1158;
   import _SafePkg_174._SafeCls_1096;
   import _SafePkg_174._SafeCls_988;
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_6061;
   import com.sulake.core.window.utils._SafeCls_5964;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.friendlist._SafeCls_4501;
   import com.sulake.habbo.groups.events.HabboGroupsEditorData;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.navigator.IHabboNewNavigator;
   import com.sulake.habbo.navigator._SafeCls_4296;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.toolbar.IHabboToolbar;
   import com.sulake.habbo.tracking._SafeCls_4304;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.iid.IIDHabboCatalog;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboFriendList;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboNavigator;
   import com.sulake.iid.IIDHabboNewNavigator;
   import com.sulake.iid.IIDHabboToolbar;
   import com.sulake.iid.IIDHabboTracking;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDSessionDataManager;
   import flash.display.BitmapData;
   
   public class HabboGroupsManager extends _SafeCls_54 implements _SafeCls_4383, ILinkEventTracker
   {
      
      public static const GROUPS_TRACKING_CATEGORY:String = "HabboGroups";
      
      private var _communication:_SafeCls_59;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _localization:_SafeCls_52;
      
      private var _navigator:_SafeCls_4296;
      
      private var _newNavigator:IHabboNewNavigator;
      
      private var _friendlist:_SafeCls_4501;
      
      private var _catalog:IHabboCatalog;
      
      private var _toolbar:IHabboToolbar;
      
      private var _habboTracking:_SafeCls_4304;
      
      private var _sessionDataManager:ISessionDataManager;
      
      private var _SafeStr_7371:DetailsWindowCtrl;
      
      private var _SafeStr_7094:GuildMembersWindowCtrl;
      
      private var _SafeStr_7163:GuildManagementWindowCtrl;
      
      private var _SafeStr_7000:ExtendedProfileWindowCtrl;
      
      private var _SafeStr_7995:HcRequiredWindowCtrl;
      
      private var _SafeStr_8209:GroupCreatedWindowCtrl;
      
      private var _SafeStr_6979:GroupRoomInfoCtrl;
      
      private var _SafeStr_9136:_SafeCls_1586;
      
      private var _SafeStr_3263:int;
      
      private var _SafeStr_2585:int;
      
      private var _SafeStr_9450:Boolean;
      
      private var _SafeStr_7120:GuildKickData;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      public function HabboGroupsManager(param1:_SafeCls_65, param2:uint = 0, param3:_SafeCls_55 = null)
      {
         super(param1,param2,param3);
         _SafeStr_7371 = new DetailsWindowCtrl(this);
         _SafeStr_7094 = new GuildMembersWindowCtrl(this);
         _SafeStr_7163 = new GuildManagementWindowCtrl(this);
         _SafeStr_7000 = new ExtendedProfileWindowCtrl(this);
         _SafeStr_7995 = new HcRequiredWindowCtrl(this);
         _SafeStr_8209 = new GroupCreatedWindowCtrl(this);
         _SafeStr_6979 = new GroupRoomInfoCtrl(this);
         _SafeCls_48.log("HabboGroupsManager initialized: " + param3);
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_4295):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_59):void
         {
            _communication = param1;
         }),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_52):void
         {
            _localization = param1;
         }),new ComponentDependency(new IIDHabboNavigator(),function(param1:_SafeCls_4296):void
         {
            _navigator = param1;
         }),new ComponentDependency(new IIDHabboNewNavigator(),function(param1:IHabboNewNavigator):void
         {
            _newNavigator = param1;
         }),new ComponentDependency(new IIDHabboFriendList(),function(param1:_SafeCls_4501):void
         {
            _friendlist = param1;
         }),new ComponentDependency(new IIDHabboCatalog(),function(param1:IHabboCatalog):void
         {
            _catalog = param1;
         }),new ComponentDependency(new IIDHabboToolbar(),function(param1:IHabboToolbar):void
         {
            _toolbar = param1;
         }),new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionDataManager = param1;
         }),new ComponentDependency(new IIDHabboTracking(),function(param1:_SafeCls_4304):void
         {
            _habboTracking = param1;
         })]);
      }
      
      override protected function initComponent() : void
      {
         _messageEvents = new Vector.<IMessageEvent>(0);
         addMessageEvent(new _SafeCls_333(onJoinFailed));
         addMessageEvent(new _SafeCls_442(_SafeStr_7094.onGuildMembershipUpdated));
         addMessageEvent(new _SafeCls_593(onRelationshipStatusInfo));
         addMessageEvent(new _SafeCls_1107(_SafeStr_7094.onMembershipRequested));
         addMessageEvent(new _SafeCls_245(_SafeStr_7094.onGuildMembershipRejected));
         addMessageEvent(new _SafeCls_988(onFlatCreated));
         addMessageEvent(new _SafeCls_324(_SafeStr_7094.onGuildMembers));
         addMessageEvent(new _SafeCls_203(onGroupDetailsChanged));
         addMessageEvent(new _SafeCls_379(onGuildCreationInfo));
         addMessageEvent(new _SafeCls_674(onRoomEnter));
         addMessageEvent(new _SafeCls_816(onRoomLeave));
         addMessageEvent(new _SafeCls_1025(onGuildEditFailed));
         addMessageEvent(new _SafeCls_352(onGroupDeactivated));
         addMessageEvent(new _SafeCls_1096(onRoomInfo));
         addMessageEvent(new _SafeCls_161(onGuildEditorData));
         addMessageEvent(new _SafeCls_723(onUserObject));
         addMessageEvent(new _SafeCls_844(_SafeStr_7094.onGuildMemberMgmtFailed));
         addMessageEvent(new _SafeCls_549(onKickConfirmation));
         addMessageEvent(new _SafeCls_342(onGuildEditInfo));
         addMessageEvent(new _SafeCls_1030(onGroupDetails));
         addMessageEvent(new _SafeCls_979(onGuildCreated));
         addMessageEvent(new _SafeCls_177(onExtendedProfileChanged));
         addMessageEvent(new _SafeCls_1041(onUserBadgesMessage));
         addMessageEvent(new _SafeCls_1269(onSubscriptionInfo));
         addMessageEvent(new _SafeCls_1200(onExtendedProfile));
         context.addLinkEventTracker(this);
      }
      
      private function addMessageEvent(param1:IMessageEvent) : void
      {
         _messageEvents.push(_communication.addHabboConnectionMessageEvent(param1));
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_messageEvents != null && _communication != null)
         {
            for each(var _loc1_ in _messageEvents)
            {
               _communication.removeHabboConnectionMessageEvent(_loc1_);
            }
            _messageEvents = null;
         }
         if(_SafeStr_7371)
         {
            _SafeStr_7371.dispose();
            _SafeStr_7371 = null;
         }
         if(_SafeStr_7094)
         {
            _SafeStr_7094.dispose();
            _SafeStr_7094 = null;
         }
         if(_SafeStr_7163)
         {
            _SafeStr_7163.dispose();
            _SafeStr_7163 = null;
         }
         if(_SafeStr_7000)
         {
            _SafeStr_7000.dispose();
            _SafeStr_7000 = null;
         }
         if(_SafeStr_7995)
         {
            _SafeStr_7995.dispose();
            _SafeStr_7995 = null;
         }
         if(_SafeStr_8209)
         {
            _SafeStr_8209.dispose();
            _SafeStr_8209 = null;
         }
         if(_SafeStr_6979)
         {
            _SafeStr_6979.dispose();
            _SafeStr_6979 = null;
         }
         super.dispose();
      }
      
      public function get linkPattern() : String
      {
         return "group/";
      }
      
      public function linkReceived(param1:String) : void
      {
         var _loc2_:Array = param1.split("/");
         if(_loc2_.length != 2)
         {
            return;
         }
         var _loc3_:int = int(_loc2_[1]);
         openGroupInfo(_loc3_);
      }
      
      public function showGroupBadgeInfo(param1:Boolean, param2:int) : void
      {
         openGroupInfo(param2);
         send(new _SafeCls_1158("HabboGroups","" + param2,"badge clicked"));
      }
      
      public function openGroupInfo(param1:int) : void
      {
         send(new _SafeCls_286(param1,true));
      }
      
      public function send(param1:IMessageComposer) : void
      {
         _communication.connection.send(param1);
      }
      
      public function getXmlWindow(param1:String) : _SafeCls_5959
      {
         var _loc4_:IAsset = null;
         var _loc2_:XmlAsset = null;
         var _loc3_:_SafeCls_5959 = null;
         try
         {
            _loc4_ = assets.getAssetByName(param1);
            _loc2_ = XmlAsset(_loc4_);
            _loc3_ = _windowManager.buildFromXML(XML(_loc2_.content));
         }
         catch(e:Error)
         {
         }
         return _loc3_;
      }
      
      public function getButtonImage(param1:String) : BitmapData
      {
         var _loc3_:* = param1;
         var _loc6_:IAsset = assets.getAssetByName(_loc3_);
         var _loc4_:BitmapDataAsset = BitmapDataAsset(_loc6_);
         var _loc2_:BitmapData = BitmapData(_loc4_.content);
         var _loc5_:BitmapData = new BitmapData(_loc2_.width,_loc2_.height,true,0);
         _loc5_.draw(_loc2_);
         return _loc5_;
      }
      
      public function openGroupForum(param1:int) : void
      {
         context.createLinkEvent("groupforum/" + param1);
      }
      
      private function onGroupDeactivated(param1:IMessageEvent) : void
      {
         var _loc2_:int = int(_SafeCls_352(param1).groupId);
         _SafeStr_7371.onGroupDeactivated(_loc2_);
         _SafeStr_6979.onGroupDeactivated(_loc2_);
      }
      
      private function onGroupDetails(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1466 = _SafeCls_1030(param1).data;
         _SafeStr_7371.onGroupDetails(_loc2_);
         _SafeStr_7000.onGroupDetails(_loc2_);
         _SafeStr_6979.onGroupDetails(_loc2_);
      }
      
      private function onExtendedProfile(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1897 = _SafeCls_1200(param1).data;
         if(_loc2_.openProfileWindow)
         {
            _SafeStr_7000.badgeUpdateExpected = true;
            _SafeStr_7000.relationshipUpdateExpected = true;
            _SafeStr_7000.onProfile(_loc2_);
         }
      }
      
      private function onExtendedProfileChanged(param1:IMessageEvent) : void
      {
         var _loc2_:int = int(_SafeCls_177(param1).userId);
         _SafeStr_7000.onProfileChanged(_loc2_);
      }
      
      private function onGroupDetailsChanged(param1:IMessageEvent) : void
      {
         var _loc2_:int = int(_SafeCls_203(param1).groupId);
         if(_SafeStr_7371.isDisplayingGroup(_loc2_) || _SafeStr_6979.isDisplayingGroup(_loc2_))
         {
            send(new _SafeCls_286(_loc2_,false));
         }
      }
      
      private function onJoinFailed(param1:IMessageEvent) : void
      {
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc2_:int = int(_SafeCls_333(param1).reason);
         if(_loc2_ == 4)
         {
            _SafeStr_7995.show(false);
         }
         else
         {
            _loc3_ = "group.joinfail." + _loc2_;
            _loc4_ = _localization.getLocalization(_loc3_,_loc3_);
            _windowManager.alert("${group.joinfail.title}",_loc4_,0,onAlertClose);
         }
      }
      
      private function onGuildCreationInfo(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1464 = _SafeCls_379(param1).data;
         _SafeStr_7163.onGuildCreationInfo(_loc2_);
         requestGuildEditorData();
      }
      
      private function onGuildEditInfo(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1444 = _SafeCls_342(param1).data;
         _SafeStr_7163.onGuildEditInfo(_loc2_);
         requestGuildEditorData();
      }
      
      private function onRoomLeave(param1:IMessageEvent) : void
      {
         _SafeStr_7371.close();
         _SafeStr_6979.close();
      }
      
      private function onRoomEnter(param1:IMessageEvent) : void
      {
         _SafeStr_7371.close();
         _SafeStr_6979.close();
         var _loc2_:_SafeCls_1629 = _SafeCls_674(param1).getParser();
         _SafeStr_2585 = _loc2_.guestRoomId;
      }
      
      private function onAlertClose(param1:_SafeCls_5964, param2:_SafeCls_5966) : void
      {
         param1.dispose();
      }
      
      private function onGuildEditorData(param1:IMessageEvent) : void
      {
         _SafeStr_9136 = _SafeCls_161(param1).data;
         events.dispatchEvent(new HabboGroupsEditorData());
      }
      
      private function onGuildEditFailed(param1:IMessageEvent) : void
      {
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc2_:int = int(_SafeCls_1025(param1).reason);
         if(_loc2_ == 2)
         {
            _SafeStr_7995.show(true);
         }
         else
         {
            _loc3_ = "group.edit.fail." + _loc2_;
            _loc4_ = _localization.getLocalization(_loc3_,_loc3_);
            _windowManager.alert("${group.edit.fail.title}",_loc4_,0,onAlertClose);
         }
      }
      
      private function onUserObject(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1548 = _SafeCls_723(param1).getParser();
         _SafeStr_3263 = _loc2_.id;
      }
      
      private function onFlatCreated(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1934 = _SafeCls_988(param1).getParser();
         _SafeStr_7163.onFlatCreated(_loc2_.flatId,_loc2_.flatName);
      }
      
      private function onGuildCreated(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_979 = _SafeCls_979(param1);
         _SafeStr_8209.show(_loc2_.groupId);
         _SafeStr_7163.close();
         _SafeStr_6979.expectedGroupId = _loc2_.groupId;
         if(_SafeStr_2585 != _loc2_.baseRoomId)
         {
            _navigator.goToPrivateRoom(_loc2_.baseRoomId);
         }
      }
      
      private function onKickConfirmation(param1:IMessageEvent) : void
      {
         var _loc4_:int = int(_SafeCls_549(param1).userId());
         var _loc6_:int = int(_SafeCls_549(param1).furniCount());
         var _loc2_:_SafeCls_1488 = _SafeStr_7094.data;
         var _loc3_:String = _SafeStr_7120.targetBlocked ? "group.block" : "group.kick";
         if(_loc6_ > 0)
         {
            if(_loc4_ == _SafeStr_3263)
            {
               localization.registerParameter("group.leaveconfirm.desc","amount",_loc6_.toString());
               _windowManager.confirm("${group.leaveconfirm.title}","${group.leaveconfirm.desc}",0,onKickConfirmationClose);
            }
            else
            {
               var _loc5_:_SafeCls_1532 = _loc2_.getUser(_loc4_);
               localization.registerParameter(_loc3_ + "confirm.desc","amount",_loc6_.toString());
               localization.registerParameter(_loc3_ + "confirm.desc","user",null.userName);
               _windowManager.confirm("${" + _loc3_ + "confirm.title}","${" + _loc3_ + "confirm.desc}",0,onKickConfirmationClose);
            }
         }
         else if(_loc4_ == _SafeStr_3263)
         {
            _windowManager.confirm("${group.leaveconfirm.title}","${group.leaveconfirm_nofurni.desc}",0,onKickConfirmationClose);
         }
         else if(_loc2_)
         {
            _loc5_ = _loc2_.getUser(_loc4_);
            localization.registerParameter(_loc3_ + "confirm_nofurni.desc","user",null.userName);
            _windowManager.confirm("${" + _loc3_ + "confirm.title}","${" + _loc3_ + "confirm_nofurni.desc}",0,onKickConfirmationClose);
         }
      }
      
      private function onKickConfirmationClose(param1:_SafeCls_6061, param2:_SafeCls_5966) : void
      {
         if(param1 == null || Boolean(param1.disposed) || _SafeStr_7120 == null)
         {
            _SafeStr_7120 = null;
            return;
         }
         param1.dispose();
         if(param2.type == "WE_OK")
         {
            send(new _SafeCls_1111(_SafeStr_7120.kickGuildId,_SafeStr_7120.kickTargetId,_SafeStr_7120.targetBlocked));
         }
         _SafeStr_7120 = null;
      }
      
      private function onSubscriptionInfo(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1651 = _SafeCls_1269(param1).getParser();
         _SafeStr_9450 = _loc2_.isVIP && _loc2_.minutesUntilExpiration > 0;
         _SafeStr_7163.onSubscriptionChange();
      }
      
      private function onRoomInfo(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1399 = _SafeCls_1096(param1).getParser();
         if(_loc2_.enterRoom)
         {
            _SafeStr_6979.onRoomInfo(_loc2_.data);
         }
      }
      
      private function onRelationshipStatusInfo(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_593 = _SafeCls_593(param1);
         _SafeStr_7000.onRelationshipStatusInfo(_loc2_.userId,_loc2_.relationshipStatusMap);
      }
      
      private function onUserBadgesMessage(param1:_SafeCls_1041) : void
      {
         _SafeStr_7000.onUserBadges(param1.userId,param1.badges);
      }
      
      private function requestGuildEditorData() : void
      {
         if(_SafeStr_9136 == null)
         {
            send(new _SafeCls_191());
         }
      }
      
      public function get localization() : _SafeCls_52
      {
         return _localization;
      }
      
      public function get windowManager() : _SafeCls_4295
      {
         return _windowManager;
      }
      
      public function get guildManagementWindowCtrl() : GuildManagementWindowCtrl
      {
         return _SafeStr_7163;
      }
      
      public function get groupRoomInfoCtrl() : GroupRoomInfoCtrl
      {
         return _SafeStr_6979;
      }
      
      public function get groupRoomInfoEnabled() : Boolean
      {
         return getBoolean("groupRoomInfo.enabled");
      }
      
      public function get groupDeletionEnabled() : Boolean
      {
         return getBoolean("group.deletion.enabled");
      }
      
      public function get groupRoomInfoBadgeEnabled() : Boolean
      {
         return groupRoomInfoEnabled && getBoolean("groupRoomInfo.badge.enabled");
      }
      
      public function get toolbarAttachEnabled() : Boolean
      {
         return groupRoomInfoEnabled && getBoolean("groupRoomInfo.attach.enabled");
      }
      
      public function get isActivityDisplayEnabled() : Boolean
      {
         return getBoolean("activity.point.display.enabled");
      }
      
      public function get guildEditorData() : _SafeCls_1586
      {
         return _SafeStr_9136;
      }
      
      public function get avatarId() : int
      {
         return _SafeStr_3263;
      }
      
      public function get navigator() : _SafeCls_4296
      {
         return _newNavigator.legacyNavigator;
      }
      
      public function get friendlist() : _SafeCls_4501
      {
         return _friendlist;
      }
      
      public function get guildMembersWindowCtrl() : GuildMembersWindowCtrl
      {
         return _SafeStr_7094;
      }
      
      public function get habboTracking() : _SafeCls_4304
      {
         return _habboTracking;
      }
      
      public function trackGoogle(param1:String, param2:String, param3:int = -1) : void
      {
         if(_habboTracking != null)
         {
            _habboTracking.trackGoogle(param1,param2,param3);
         }
      }
      
      public function get roomId() : int
      {
         return _SafeStr_2585;
      }
      
      public function get toolbar() : IHabboToolbar
      {
         return _toolbar;
      }
      
      public function updateVisibleExtendedProfile(param1:int) : void
      {
         _SafeStr_7000.updateVisibleExtendedProfile(param1);
      }
      
      public function showExtendedProfile(param1:int) : void
      {
         send(new _SafeCls_450(param1));
      }
      
      public function openCatalog(param1:String) : void
      {
         _catalog.openCatalogPage(param1);
      }
      
      public function openVipPurchase(param1:String) : void
      {
         _catalog.openClubCenter();
      }
      
      public function get hasVip() : Boolean
      {
         return _SafeStr_9450;
      }
      
      public function handleUserKick(param1:int, param2:int) : void
      {
         _SafeStr_7120 = new GuildKickData(param1,param2);
         send(new _SafeCls_1173(param2,param1));
      }
      
      public function handleUserBlock(param1:int, param2:int) : void
      {
         _SafeStr_7120 = new GuildKickData(param1,param2,true);
         send(new _SafeCls_1173(param2,param1));
      }
      
      public function get newNavigator() : IHabboNewNavigator
      {
         return _newNavigator;
      }
      
      public function get sessionDataManager() : ISessionDataManager
      {
         return _sessionDataManager;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_65 = "_-g1t"
 * @identifier _SafeCls_161 = "_-sN"
 * @identifier _SafeCls_177 = "_-32e"
 * @identifier _SafeCls_191 = "_-i9"
 * @identifier _SafeCls_203 = "_-i3"
 * @identifier _SafeCls_245 = "_-M2F"
 * @identifier _SafeCls_286 = "_-62b"
 * @identifier _SafeCls_324 = "_-F16"
 * @identifier _SafeCls_333 = "_-82K"
 * @identifier _SafeCls_342 = "_-I2r"
 * @identifier _SafeCls_352 = "_-V1L"
 * @identifier _SafeCls_379 = "_-Z1N"
 * @identifier _SafeCls_442 = "_-Iw"
 * @identifier _SafeCls_450 = "_-PF"
 * @identifier _SafeCls_549 = "_-rA"
 * @identifier _SafeCls_593 = "_-bP"
 * @identifier _SafeCls_674 = "_-f1e"
 * @identifier _SafeCls_723 = "_-51O"
 * @identifier _SafeCls_816 = "_-41H"
 * @identifier _SafeCls_844 = "_-Dg"
 * @identifier _SafeCls_979 = "_-C17"
 * @identifier _SafeCls_988 = "_-K2w"
 * @identifier _SafeCls_1025 = "_-PZ"
 * @identifier _SafeCls_1030 = "_-j1F"
 * @identifier _SafeCls_1041 = "_-X1n"
 * @identifier _SafeCls_1096 = "_-I1A"
 * @identifier _SafeCls_1107 = "_-O1z"
 * @identifier _SafeCls_1111 = "_-11G"
 * @identifier _SafeCls_1158 = "_-q1Q"
 * @identifier _SafeCls_1173 = "_-CX"
 * @identifier _SafeCls_1200 = "_-wp"
 * @identifier _SafeCls_1269 = "_-N1r"
 * @identifier _SafeCls_1399 = "_-V1r"
 * @identifier _SafeCls_1444 = "_-31e"
 * @identifier _SafeCls_1464 = "_-jN"
 * @identifier _SafeCls_1466 = "_-z1X"
 * @identifier _SafeCls_1488 = "_-M16"
 * @identifier _SafeCls_1532 = "_-ZT"
 * @identifier _SafeCls_1548 = "_-K2F"
 * @identifier _SafeCls_1586 = "_-51Y"
 * @identifier _SafeCls_1629 = "_-113"
 * @identifier _SafeCls_1651 = "_-TM"
 * @identifier _SafeCls_1897 = "_-l10"
 * @identifier _SafeCls_1934 = "_-02O"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4296 = "_-I2g"
 * @identifier _SafeCls_4304 = "_-SA"
 * @identifier _SafeCls_4383 = "_-929"
 * @identifier _SafeCls_4501 = "_-b1J"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5964 = "_-H1p"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_6061 = "_-82X"
 * @identifier _SafePkg_162 = "_-529"
 * @identifier _SafePkg_164 = "_-M1b"
 * @identifier _SafePkg_166 = "_-71J"
 * @identifier _SafePkg_172 = "_-l18"
 * @identifier _SafePkg_174 = "_-y1E"
 * @identifier _SafePkg_199 = "_-k1T"
 * @identifier _SafePkg_296 = "_-x1E"
 * @identifier _SafePkg_1357 = "_-HE"
 * @identifier _SafePkg_1361 = "_-sB"
 * @identifier _SafePkg_1364 = "_-K1A"
 * @identifier _SafePkg_1436 = "_-D2E"
 * @identifier _SafeStr_2585 = "_-s1W"
 * @identifier _SafeStr_3263 = "_-82r"
 * @identifier _SafeStr_6979 = "_-I2i"
 * @identifier _SafeStr_7000 = "_-724"
 * @identifier _SafeStr_7094 = "_-V1o"
 * @identifier _SafeStr_7120 = "_-62j"
 * @identifier _SafeStr_7163 = "_-m1q"
 * @identifier _SafeStr_7371 = "_-a1H"
 * @identifier _SafeStr_7995 = "_-I1B"
 * @identifier _SafeStr_8209 = "_-21P"
 * @identifier _SafeStr_9136 = "_-K2B"
 * @identifier _SafeStr_9450 = "_-91P"
 */
