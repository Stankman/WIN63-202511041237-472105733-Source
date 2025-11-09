package com.sulake.habbo.friendbar.data
{
   import _SafePkg_243._SafeCls_560;
   import _SafePkg_243._SafeCls_606;
   import _SafePkg_166._SafeCls_286;
   import _SafePkg_166._SafeCls_1260;
   import _SafePkg_166._SafeCls_450;
   import _SafePkg_220._SafeCls_339;
   import _SafePkg_220._SafeCls_1227;
   import _SafePkg_220._SafeCls_533;
   import _SafePkg_220._SafeCls_2085;
   import _SafePkg_220._SafeCls_574;
   import _SafePkg_220._SafeCls_782;
   import _SafePkg_220._SafeCls_2033;
   import _SafePkg_220._SafeCls_964;
   import _SafePkg_220._SafeCls_781;
   import _SafePkg_220._SafeCls_276;
   import _SafePkg_220._SafeCls_1074;
   import _SafePkg_1370._SafeCls_1719;
   import _SafePkg_1370._SafeCls_1447;
   import _SafePkg_1370._SafeCls_1810;
   import _SafePkg_1370._SafeCls_1429;
   import _SafePkg_296._SafeCls_1158;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.friendbar.events.ActiveConversationsCountEvent;
   import com.sulake.habbo.friendbar.events.FindFriendsNotificationEvent;
   import com.sulake.habbo.friendbar.events.FriendBarUpdateEvent;
   import com.sulake.habbo.friendbar.events.FriendRequestUpdateEvent;
   import com.sulake.habbo.friendbar.events.NewMessageEvent;
   import com.sulake.habbo.friendbar.events.NotificationEvent;
   import com.sulake.habbo.friendlist._SafeCls_4501;
   import com.sulake.habbo.friendlist.events.FriendRequestEvent;
   import com.sulake.habbo.messenger._SafeCls_4300;
   import com.sulake.habbo.messenger.events.ActiveConversationEvent;
   import com.sulake.habbo.tracking._SafeCls_4304;
   import com.sulake.habbo.utils.WindowToggle;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboConfigurationManager;
   import com.sulake.iid.IIDHabboFriendList;
   import com.sulake.iid.IIDHabboMessenger;
   import com.sulake.iid.IIDHabboTracking;
   
   public class HabboFriendBarData extends _SafeCls_54 implements _SafeCls_5987
   {
      
      private static const SHOW_OFFLINE_FRIENDS:Boolean = false;
      
      private static const SORT_ALPHABETICALLY:Boolean = false;
      
      private static const TRACKING_EVENT_CATEGORY:String = "Navigation";
      
      private static const TRACKING_EVENT_TYPE:String = "Friend Bar";
      
      private static const TRACKING_EVENT_ACTION_VISIT:String = "go.friendbar";
      
      private static const TRACKING_EVENT_ACTION_CHAT:String = "chat_btn_click";
      
      private static const TRACKING_EVENT_ACTION_FIND_FRIENDS:String = "find_friends_btn_click";
      
      public static const TRACKING_EVENT_ACTION_PLAY_SNOWSTORM_TAB:String = "play_snowstorm_tab_click";
      
      public static const TRACKING_EVENT_ACTION_PLAY_SNOWSTORM_BUTTON:String = "play_snowstorm_btn_click";
      
      private static const _SafeStr_10693:String = "Toolbar";
      
      private static const _SafeStr_10339:String = "open";
      
      private static const _SafeStr_10982:String = "close";
      
      private static const LEGACY_TRACKING_EVENT_TYPE_FRIENDLIST:String = "FRIENDLIST";
      
      private static const LEGACY_TRACKING_EVENT_TYPE_MESSENGER:String = "MESSENGER";
      
      private var _habboCommunicationManager:_SafeCls_59;
      
      private var _habboFriendListComponent:_SafeCls_4501;
      
      private var _habboMessengerComponent:_SafeCls_4300;
      
      private var _tracking:_SafeCls_4304;
      
      private var _SafeStr_6669:Array;
      
      private var _SafeStr_7001:_SafeCls_58;
      
      private var _SafeStr_6680:Array;
      
      private var _SafeStr_7933:int;
      
      public function HabboFriendBarData(param1:_SafeCls_65, param2:uint = 0, param3:_SafeCls_55 = null)
      {
         super(param1,param2,param3);
         _SafeStr_6669 = [];
         _SafeStr_7001 = new _SafeCls_58();
         _SafeStr_6680 = [];
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboConfigurationManager(),null),new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_59):void
         {
            _habboCommunicationManager = param1;
         }),new ComponentDependency(new IIDHabboFriendList(),function(param1:_SafeCls_4501):void
         {
            _habboFriendListComponent = param1;
         }),new ComponentDependency(new IIDHabboMessenger(),function(param1:_SafeCls_4300):void
         {
            _habboMessengerComponent = param1;
         }),new ComponentDependency(new IIDHabboTracking(),function(param1:_SafeCls_4304):void
         {
            _tracking = param1;
         })]);
      }
      
      override protected function initComponent() : void
      {
         _habboCommunicationManager.addHabboConnectionMessageEvent(new _SafeCls_533(onFriendsListFragment));
         _habboCommunicationManager.addHabboConnectionMessageEvent(new _SafeCls_1074(onFriendRequestList));
         _habboCommunicationManager.addHabboConnectionMessageEvent(new _SafeCls_339(onNewFriendRequest));
         _habboCommunicationManager.addHabboConnectionMessageEvent(new _SafeCls_782(onFindFriendProcessResult));
         _habboCommunicationManager.addHabboConnectionMessageEvent(new _SafeCls_1227(onFriendNotification));
         _habboCommunicationManager.addHabboConnectionMessageEvent(new _SafeCls_964(onMessengerInitialized));
         _habboCommunicationManager.addHabboConnectionMessageEvent(new _SafeCls_574(onFriendListUpdate));
         _habboCommunicationManager.addHabboConnectionMessageEvent(new _SafeCls_276(onRoomInvite));
         _habboCommunicationManager.addHabboConnectionMessageEvent(new _SafeCls_781(onNewConsoleMessage));
         _habboFriendListComponent.events.addEventListener("FRE_ACCEPTED",onFriendRequestEvent);
         _habboFriendListComponent.events.addEventListener("FRE_DECLINED",onFriendRequestEvent);
      }
      
      override public function dispose() : void
      {
         if(!disposed)
         {
            if(_habboFriendListComponent != null && !_habboFriendListComponent.disposed)
            {
               _habboFriendListComponent.events.removeEventListener("FRE_ACCEPTED",onFriendRequestEvent);
               _habboFriendListComponent.events.removeEventListener("FRE_DECLINED",onFriendRequestEvent);
            }
            _SafeStr_6669 = null;
            _SafeStr_7001.dispose();
            _SafeStr_7001 = null;
            _SafeStr_6680 = null;
            super.dispose();
         }
      }
      
      public function get numFriends() : int
      {
         return _SafeStr_6669.length;
      }
      
      public function getFriendAt(param1:int) : _SafeCls_6274
      {
         return _SafeStr_6669[param1];
      }
      
      public function getFriendByID(param1:int) : _SafeCls_6274
      {
         return _SafeStr_7001.getValue(param1);
      }
      
      public function getFriendByName(param1:String) : _SafeCls_6274
      {
         for each(var _loc2_ in _SafeStr_6669)
         {
            if(_loc2_.name == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function setFriendAt(param1:_SafeCls_6274, param2:int) : void
      {
         var _loc3_:int = int(_SafeStr_6669.indexOf(param1));
         if(_loc3_ > -1 && _loc3_ != param2)
         {
            _SafeStr_6669.splice(_loc3_,1);
            _SafeStr_6669.splice(param2,0,param1);
            events.dispatchEvent(new FriendBarUpdateEvent());
         }
      }
      
      public function get numFriendRequests() : int
      {
         return _SafeStr_6680 ? _SafeStr_6680.length : 0;
      }
      
      public function getFriendRequestAt(param1:int) : _SafeCls_6263
      {
         return _SafeStr_6680 ? _SafeStr_6680[param1] : null;
      }
      
      public function getFriendRequestByID(param1:int) : _SafeCls_6263
      {
         if(_SafeStr_6680)
         {
            for each(var _loc2_ in _SafeStr_6680)
            {
               if(_loc2_.id == param1)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function getFriendRequestByName(param1:String) : _SafeCls_6263
      {
         if(_SafeStr_6680)
         {
            for each(var _loc2_ in _SafeStr_6680)
            {
               if(_loc2_.name == param1)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function getFriendRequestList() : Array
      {
         return _SafeStr_6680;
      }
      
      public function acceptFriendRequest(param1:int) : void
      {
         removeFriendRequest(param1);
         if(_habboFriendListComponent)
         {
            if(!_habboFriendListComponent.disposed)
            {
               _habboFriendListComponent.acceptFriendRequest(param1);
            }
         }
      }
      
      public function showProfile(param1:int) : void
      {
         if(_habboCommunicationManager)
         {
            if(param1 > 0)
            {
               _habboCommunicationManager.connection.send(new _SafeCls_450(param1));
            }
            else
            {
               _habboCommunicationManager.connection.send(new _SafeCls_286(Math.abs(param1),true));
            }
         }
      }
      
      public function showProfileByName(param1:String) : void
      {
         if(_habboCommunicationManager)
         {
            _habboCommunicationManager.connection.send(new _SafeCls_1260(param1));
         }
      }
      
      public function acceptAllFriendRequests() : void
      {
         _SafeStr_6680 = [];
         _habboFriendListComponent.acceptAllFriendRequests();
         events.dispatchEvent(new FriendRequestUpdateEvent());
      }
      
      public function declineFriendRequest(param1:int) : void
      {
         removeFriendRequest(param1);
         if(_habboFriendListComponent)
         {
            if(!_habboFriendListComponent.disposed)
            {
               _habboFriendListComponent.declineFriendRequest(param1);
            }
         }
      }
      
      public function declineAllFriendRequests() : void
      {
         _SafeStr_6680 = [];
         _habboFriendListComponent.declineAllFriendRequests();
         events.dispatchEvent(new FriendRequestUpdateEvent());
      }
      
      private function removeFriendRequest(param1:int) : void
      {
         if(_SafeStr_6680)
         {
            for each(var _loc2_ in _SafeStr_6680)
            {
               if(_loc2_.id == param1)
               {
                  _SafeStr_6680.splice(_SafeStr_6680.indexOf(_loc2_),1);
                  events.dispatchEvent(new FriendRequestUpdateEvent());
                  return;
               }
            }
         }
      }
      
      public function followToRoom(param1:int) : void
      {
         if(_habboCommunicationManager)
         {
            _habboCommunicationManager.connection.send(new _SafeCls_606(param1));
            _habboCommunicationManager.connection.send(new _SafeCls_1158("Navigation","Friend Bar","go.friendbar"));
         }
      }
      
      public function startConversation(param1:int) : void
      {
         if(_habboMessengerComponent)
         {
            _habboMessengerComponent.startConversation(param1);
            events.dispatchEvent(new NewMessageEvent(false,param1));
            if(_habboCommunicationManager)
            {
               _habboCommunicationManager.connection.send(new _SafeCls_1158("Navigation","Friend Bar","chat_btn_click"));
            }
         }
      }
      
      public function findNewFriends() : void
      {
         if(_habboCommunicationManager)
         {
            _habboCommunicationManager.connection.send(new _SafeCls_560());
            _habboCommunicationManager.connection.send(new _SafeCls_1158("Navigation","Friend Bar","find_friends_btn_click"));
         }
      }
      
      public function openUserTextSearch() : void
      {
         if(_habboFriendListComponent.currentTabId() != 3)
         {
            _habboFriendListComponent.openFriendSearch();
         }
         else
         {
            _habboFriendListComponent.close();
         }
      }
      
      public function sendGameTabTracking(param1:String) : void
      {
         sendEventLogTracking("play_snowstorm_tab_click",param1);
      }
      
      public function sendGameButtonTracking(param1:String) : void
      {
         sendEventLogTracking("play_snowstorm_btn_click",param1);
      }
      
      private function sendEventLogTracking(param1:String, param2:String) : void
      {
         if(_habboCommunicationManager)
         {
            _habboCommunicationManager.connection.send(new _SafeCls_1158("Navigation","Friend Bar",param1,param2,numFriends));
         }
      }
      
      public function toggleFriendList() : void
      {
         var _loc1_:_SafeCls_5986 = null;
         if(_habboFriendListComponent)
         {
            if(!_habboFriendListComponent.disposed)
            {
               if(!_habboFriendListComponent.isOpen())
               {
                  if(_SafeStr_6680.length > 0)
                  {
                     _habboFriendListComponent.openFriendRequests();
                  }
                  else
                  {
                     _habboFriendListComponent.openFriendList();
                  }
               }
               else
               {
                  _loc1_ = _habboFriendListComponent.mainWindow;
                  if(_loc1_ != null && WindowToggle.isHiddenByOtherWindows(_loc1_))
                  {
                     _loc1_.activate();
                     return;
                  }
                  _habboFriendListComponent.close();
               }
               if(_habboCommunicationManager)
               {
                  _habboCommunicationManager.connection.send(new _SafeCls_1158("Toolbar","FRIENDLIST",_habboFriendListComponent.isOpen() ? "open" : "close"));
               }
            }
         }
      }
      
      public function toggleMessenger() : void
      {
         if(_habboMessengerComponent)
         {
            if(!_habboMessengerComponent.disposed)
            {
               _habboMessengerComponent.toggleMessenger();
               if(_habboCommunicationManager)
               {
                  _habboCommunicationManager.connection.send(new _SafeCls_1158("Toolbar","MESSENGER",_habboMessengerComponent.isOpen() ? "open" : "close"));
               }
            }
         }
      }
      
      private function onMessengerInitialized(param1:IMessageEvent) : void
      {
         if(_habboMessengerComponent)
         {
            _habboMessengerComponent.events.addEventListener("ACCE_changed",onUpdateActiveConversationCount);
         }
      }
      
      private function onFriendsListFragment(param1:IMessageEvent) : void
      {
         buildFriendList(_SafeCls_533(param1).getParser().friendFragment);
      }
      
      private function onFriendListUpdate(param1:IMessageEvent) : void
      {
         var _loc2_:FriendEntity = null;
         var _loc6_:* = null;
         var _loc4_:_SafeCls_1429 = _SafeCls_574(param1).getParser();
         var _loc3_:Array = _loc4_.removedFriendIds;
         var _loc8_:Array = _loc4_.updatedFriends;
         var _loc5_:Array = _loc4_.addedFriends;
         for each(var _loc7_ in _loc3_)
         {
            _loc2_ = _SafeStr_7001.getValue(_loc7_);
            if(_loc2_)
            {
               _SafeStr_7001.remove(_loc7_);
               _SafeStr_6669.splice(_SafeStr_6669.indexOf(_loc2_),1);
               _habboMessengerComponent.closeConversation(_loc7_);
            }
         }
         for each(_loc6_ in _loc8_)
         {
            _loc2_ = _SafeStr_7001.getValue(_loc6_.id);
            if(_loc2_)
            {
               if(_loc6_.online)
               {
                  _loc2_.name = _loc6_.name;
                  _loc2_.realName = _loc6_.realName;
                  _loc2_.motto = _loc6_.motto;
                  _loc2_.gender = _loc6_.gender;
                  _loc2_.online = _loc6_.online;
                  _loc2_.allowFollow = _loc6_.followingAllowed;
                  _loc2_.figure = _loc6_.figure;
                  _loc2_.categoryId = _loc6_.categoryId;
                  _loc2_.lastAccess = _loc6_.lastAccess;
               }
               else
               {
                  _SafeStr_7001.remove(_loc6_.id);
                  _SafeStr_6669.splice(_SafeStr_6669.indexOf(_loc2_),1);
               }
            }
            else if(_loc6_.online)
            {
               _loc2_ = new FriendEntity(_loc6_.id,_loc6_.name,_loc6_.realName,_loc6_.motto,_loc6_.gender,_loc6_.online,_loc6_.followingAllowed,_loc6_.figure,_loc6_.categoryId,_loc6_.lastAccess);
               _SafeStr_6669.splice(0,0,_loc2_);
               _SafeStr_7001.add(_loc2_.id,_loc2_);
            }
         }
         for each(_loc6_ in _loc5_)
         {
            if(_loc6_.online)
            {
               if(_SafeStr_7001.getValue(_loc6_.id) == null)
               {
                  _loc2_ = new FriendEntity(_loc6_.id,_loc6_.name,_loc6_.realName,_loc6_.motto,_loc6_.gender,_loc6_.online,_loc6_.followingAllowed,_loc6_.figure,_loc6_.categoryId,_loc6_.lastAccess);
                  _SafeStr_6669.push(_loc2_);
                  _SafeStr_7001.add(_loc2_.id,_loc2_);
               }
            }
            removeFriendRequest(_loc6_.id);
         }
         if(_loc5_.length > 0 || _loc8_.length > 0)
         {
            _SafeStr_6669 = sortByName(_SafeStr_6669);
         }
         events.dispatchEvent(new FriendBarUpdateEvent());
      }
      
      private function onFindFriendProcessResult(param1:_SafeCls_782) : void
      {
         events.dispatchEvent(new FindFriendsNotificationEvent(param1.success));
      }
      
      private function onNewFriendRequest(param1:_SafeCls_339) : void
      {
         var _loc2_:_SafeCls_2085 = null;
         if(showFriendRequests)
         {
            _loc2_ = param1.getParser().req;
            _SafeStr_6680.push(new FriendRequest(_loc2_.requestId,_loc2_.requesterName,_loc2_.figureString));
            events.dispatchEvent(new FriendRequestUpdateEvent());
         }
      }
      
      private function onFriendRequestList(param1:_SafeCls_1074) : void
      {
         var _loc3_:Array = null;
         if(showFriendRequests)
         {
            _loc3_ = param1.getParser().reqs;
            for each(var _loc2_ in _loc3_)
            {
               _SafeStr_6680.push(new FriendRequest(_loc2_.requestId,_loc2_.requesterName,_loc2_.figureString));
            }
            events.dispatchEvent(new FriendRequestUpdateEvent());
         }
      }
      
      private function onFriendRequestEvent(param1:FriendRequestEvent) : void
      {
         removeFriendRequest(param1.requestId);
      }
      
      private function onNewConsoleMessage(param1:_SafeCls_781) : void
      {
         var _loc2_:_SafeCls_1810 = param1.getParser();
         _SafeStr_7933 = _loc2_.chatId;
         var _loc3_:Boolean = true;
         if(_habboMessengerComponent)
         {
            if(_habboMessengerComponent.isOpen())
            {
               _loc3_ = false;
            }
         }
         if(_habboFriendListComponent.hasfriendsListInitialized)
         {
            events.dispatchEvent(new NewMessageEvent(_loc3_,_SafeStr_7933));
         }
         if(_loc3_)
         {
            makeNotification(String(_SafeStr_7933),-1,null,false,false);
         }
      }
      
      private function onUpdateActiveConversationCount(param1:ActiveConversationEvent) : void
      {
         events.dispatchEvent(new ActiveConversationsCountEvent(param1.activeConversationsCount,param1.hasUnread));
      }
      
      private function onRoomInvite(param1:_SafeCls_276) : void
      {
         var _loc2_:_SafeCls_1447 = param1.getParser();
         _SafeStr_7933 = _loc2_.senderId;
         if(_habboMessengerComponent && !_habboMessengerComponent.isOpen())
         {
            events.dispatchEvent(new NewMessageEvent(true,_SafeStr_7933));
            makeNotification(String(_SafeStr_7933),-1,null,true,false);
         }
      }
      
      private function onFriendNotification(param1:_SafeCls_1227) : void
      {
         var _loc4_:_SafeCls_1719 = param1.getParser();
         var _loc2_:* = _loc4_.typeCode != 3;
         var _loc5_:* = _loc4_.typeCode != 4;
         var _loc3_:* = _loc4_.typeCode != 3;
         makeNotification(_loc4_.avatarId,_loc4_.typeCode,_loc4_.message,_loc2_,_loc5_,_loc3_);
      }
      
      private function makeNotification(param1:String, param2:int, param3:String, param4:Boolean, param5:Boolean, param6:Boolean = true) : void
      {
         if(showFriendNotifications)
         {
            var _loc7_:_SafeCls_6274 = getFriendByID(parseInt(param1));
            if(_loc7_)
            {
               var _loc9_:Vector.<_SafeCls_6148> = null.notifications;
               for each(var _loc8_ in undefined)
               {
                  if(_loc8_.typeCode == param2)
                  {
                     null.message = param3;
                     null.viewOnce = param4;
                     break;
                  }
                  _loc8_ = null;
               }
               _loc8_ = new FriendNotification(param2,param3,param4);
               undefined.push(null);
               events.dispatchEvent(new NotificationEvent(null.id,null));
               if(param5)
               {
                  setFriendAt(null,0);
               }
               if(null.logEventId < 0)
               {
                  null.logEventId = null.getNextLogEventId();
               }
               if(_tracking)
               {
                  _tracking.trackEventLog("FriendBar",FriendNotification.typeCodeToString(param2),"notified","",null.logEventId > 0 ? null.logEventId : 0);
               }
            }
         }
      }
      
      private function buildFriendList(param1:Array) : void
      {
         var _loc2_:FriendEntity = null;
         for each(var _loc3_ in param1)
         {
            if(_loc3_.online)
            {
               _loc2_ = new FriendEntity(_loc3_.id,_loc3_.name,_loc3_.realName,_loc3_.motto,_loc3_.gender,_loc3_.online,_loc3_.followingAllowed,_loc3_.figure,_loc3_.categoryId,_loc3_.lastAccess);
               _SafeStr_6669.push(_loc2_);
               _SafeStr_7001.add(_loc2_.id,_loc2_);
            }
         }
         _SafeStr_6669 = sortByName(_SafeStr_6669);
         events.dispatchEvent(new FriendBarUpdateEvent());
      }
      
      private function sortByName(param1:Array) : Array
      {
         return param1;
      }
      
      private function sortByNameAndOnlineStatus(param1:Array) : Array
      {
         var _loc5_:FriendEntity = null;
         var _loc2_:Array = [];
         var _loc3_:Array = [];
         var _loc4_:int = int(param1.length);
         while(_loc4_-- > 0)
         {
            _loc5_ = param1[_loc4_];
            if(_loc5_.online)
            {
               _loc2_.push(_loc5_);
            }
            else
            {
               _loc3_.push(_loc5_);
            }
         }
         _loc4_ = int(_loc3_.length);
         while(_loc4_-- > 0)
         {
            _loc2_.push(_loc3_.pop());
         }
         return _loc2_;
      }
      
      public function get showFriendNotifications() : Boolean
      {
         return getBoolean("friendbar.notifications.enabled");
      }
      
      public function get showFriendRequests() : Boolean
      {
         return getBoolean("friendbar.requests.enabled");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_65 = "_-g1t"
 * @identifier _SafeCls_276 = "_-o1H"
 * @identifier _SafeCls_286 = "_-62b"
 * @identifier _SafeCls_339 = "_-11u"
 * @identifier _SafeCls_450 = "_-PF"
 * @identifier _SafeCls_533 = "_-L16"
 * @identifier _SafeCls_560 = "_-I1G"
 * @identifier _SafeCls_574 = "_-Xg"
 * @identifier _SafeCls_606 = "_-o1D"
 * @identifier _SafeCls_781 = "_-ma"
 * @identifier _SafeCls_782 = "_-h1f"
 * @identifier _SafeCls_964 = "_-l1Y"
 * @identifier _SafeCls_1074 = "_-y1s"
 * @identifier _SafeCls_1158 = "_-q1Q"
 * @identifier _SafeCls_1227 = "_-51v"
 * @identifier _SafeCls_1260 = "_-OU"
 * @identifier _SafeCls_1429 = "_-w1i"
 * @identifier _SafeCls_1447 = "_-81q"
 * @identifier _SafeCls_1719 = "_-2H"
 * @identifier _SafeCls_1810 = "_-H1O"
 * @identifier _SafeCls_2033 = "_-iz"
 * @identifier _SafeCls_2085 = "_-P1i"
 * @identifier _SafeCls_4300 = "_-d1Z"
 * @identifier _SafeCls_4304 = "_-SA"
 * @identifier _SafeCls_4501 = "_-b1J"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5987 = "_-y1Q"
 * @identifier _SafeCls_6148 = "_-w1I"
 * @identifier _SafeCls_6263 = "_-Tb"
 * @identifier _SafeCls_6274 = "_-ez"
 * @identifier _SafePkg_166 = "_-71J"
 * @identifier _SafePkg_220 = "_-9Z"
 * @identifier _SafePkg_243 = "_-32"
 * @identifier _SafePkg_296 = "_-x1E"
 * @identifier _SafePkg_1370 = "_-a1e"
 * @identifier _SafeStr_6669 = "_-2k"
 * @identifier _SafeStr_6680 = "_-620"
 * @identifier _SafeStr_7001 = "_-Yi"
 * @identifier _SafeStr_7933 = "_-lj"
 * @identifier _SafeStr_10339 = "_-eB"
 * @identifier _SafeStr_10693 = "_-C1U"
 * @identifier _SafeStr_10982 = "_-zW"
 */
