package com.sulake.habbo.friendbar.groupforums
{
   import _SafePkg_209._SafeCls_244;
   import _SafePkg_209._SafeCls_826;
   import _SafePkg_209._SafeCls_208;
   import _SafePkg_209._SafeCls_1207;
   import _SafePkg_209._SafeCls_1246;
   import _SafePkg_209._SafeCls_736;
   import _SafePkg_209._SafeCls_631;
   import _SafePkg_209._SafeCls_1119;
   import _SafePkg_209._SafeCls_1219;
   import _SafePkg_209._SafeCls_706;
   import _SafePkg_209._SafeCls_907;
   import _SafePkg_209._SafeCls_786;
   import _SafePkg_166._SafeCls_450;
   import _SafePkg_1450._SafeCls_1985;
   import _SafePkg_1450._SafeCls_2081;
   import _SafePkg_1450._SafeCls_1946;
   import _SafePkg_1450._SafeCls_2066;
   import _SafePkg_1450._SafeCls_1564;
   import _SafePkg_1450._SafeCls_2080;
   import _SafePkg_1450._SafeCls_1790;
   import _SafePkg_1450._SafeCls_1739;
   import _SafePkg_1450._SafeCls_1821;
   import _SafePkg_1450._SafeCls_1791;
   import _SafePkg_1450._SafeCls_1878;
   import _SafePkg_399._SafeCls_469;
   import _SafePkg_399._SafeCls_798;
   import _SafePkg_399._SafeCls_463;
   import _SafePkg_399._SafeCls_658;
   import _SafePkg_399._SafeCls_1192;
   import _SafePkg_399._SafeCls_421;
   import _SafePkg_399._SafeCls_398;
   import _SafePkg_399._SafeCls_742;
   import _SafePkg_399._SafeCls_974;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_53;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.help.IHabboHelp;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.notifications._SafeCls_4763;
   import com.sulake.habbo.sound._SafeCls_4770;
   import com.sulake.habbo.tracking._SafeCls_4304;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboConfigurationManager;
   import com.sulake.iid.IIDHabboHelp;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboNotifications;
   import com.sulake.iid.IIDHabboSoundManager;
   import com.sulake.iid.IIDHabboToolbar;
   import com.sulake.iid.IIDHabboTracking;
   import com.sulake.iid.IIDHabboWindowManager;
   import flash.events.TimerEvent;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   public class GroupForumController extends _SafeCls_54 implements _SafeCls_6129, ILinkEventTracker
   {
      
      public static const FORUMS_LIST_CODE_ACTIVE:int = 0;
      
      public static const FORUMS_LIST_CODE_POPULAR:int = 1;
      
      public static const FORUMS_LIST_CODE_MY_FORUMS:int = 2;
      
      public static const NO_ID:int = -1;
      
      private var _configurationManager:_SafeCls_53;
      
      private var _communicationManager:_SafeCls_59;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _localizationManager:_SafeCls_52;
      
      private var _help:IHabboHelp;
      
      private var _notifications:_SafeCls_4763;
      
      private var _soundManager:_SafeCls_4770;
      
      private var _habboTracking:_SafeCls_4304;
      
      private var _SafeStr_6663:GroupForumView;
      
      private var _SafeStr_8326:ComposeMessageView;
      
      private var _SafeStr_10060:ForumSettingsView;
      
      private var _SafeStr_8142:int = -1;
      
      private var _SafeStr_7632:int = -1;
      
      private var _SafeStr_2784:_SafeCls_2081;
      
      private var _SafeStr_8300:int;
      
      private var _SafeStr_6938:int = 0;
      
      private var _SafeStr_6835:ForumsListData;
      
      private var _SafeStr_7140:ThreadsListData;
      
      private var _SafeStr_7652:MessagesListData;
      
      private var _lastReadMessageIndexByThread:Dictionary = new Dictionary();
      
      private var _SafeStr_8785:int = -1;
      
      private var _SafeStr_8947:int;
      
      private var _lastPostTime:int = -30000;
      
      private var _SafeStr_3542:int = 0;
      
      private var _SafeStr_7941:Timer;
      
      public function GroupForumController(param1:_SafeCls_65, param2:uint = 0, param3:_SafeCls_55 = null)
      {
         super(param1,param2,param3);
      }
      
      public function get composeMessageView() : ComposeMessageView
      {
         return _SafeStr_8326;
      }
      
      public function set composeMessageView(param1:ComposeMessageView) : void
      {
         _SafeStr_8326 = param1;
      }
      
      public function get forumSettingsView() : ForumSettingsView
      {
         return _SafeStr_10060;
      }
      
      public function set forumSettingsView(param1:ForumSettingsView) : void
      {
         _SafeStr_10060 = param1;
      }
      
      public function get notifications() : _SafeCls_4763
      {
         return _notifications;
      }
      
      public function get windowManager() : _SafeCls_4295
      {
         return _windowManager;
      }
      
      public function get localizationManager() : _SafeCls_52
      {
         return _localizationManager;
      }
      
      public function get lastPostTime() : int
      {
         return _lastPostTime;
      }
      
      public function get unreadForumsCount() : int
      {
         return _SafeStr_3542;
      }
      
      public function get tracking() : _SafeCls_4304
      {
         return _habboTracking;
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboConfigurationManager(),function(param1:_SafeCls_53):void
         {
            _configurationManager = param1;
         }),new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_59):void
         {
            _communicationManager = param1;
         }),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_52):void
         {
            _localizationManager = param1;
         }),new ComponentDependency(new IIDHabboHelp(),function(param1:IHabboHelp):void
         {
            _help = param1;
         }),new ComponentDependency(new IIDHabboNotifications(),function(param1:_SafeCls_4763):void
         {
            _notifications = param1;
         }),new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_4295):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDHabboSoundManager(),function(param1:_SafeCls_4770):void
         {
            _soundManager = param1;
         }),new ComponentDependency(new IIDHabboTracking(),function(param1:_SafeCls_4304):void
         {
            _habboTracking = param1;
         }),new ComponentDependency(new IIDHabboToolbar(),null)]);
      }
      
      override protected function initComponent() : void
      {
         _communicationManager.addHabboConnectionMessageEvent(new _SafeCls_1192(onPostMessageMessage));
         _communicationManager.addHabboConnectionMessageEvent(new _SafeCls_974(onPostThreadMessage));
         _communicationManager.addHabboConnectionMessageEvent(new _SafeCls_463(onUpdateMessage));
         _communicationManager.addHabboConnectionMessageEvent(new _SafeCls_421(onUpdateThread));
         _communicationManager.addHabboConnectionMessageEvent(new _SafeCls_742(onThreadList));
         _communicationManager.addHabboConnectionMessageEvent(new _SafeCls_798(onUnreadForumsCountMessage));
         _communicationManager.addHabboConnectionMessageEvent(new _SafeCls_469(onForumsList));
         _communicationManager.addHabboConnectionMessageEvent(new _SafeCls_398(onThreadMessageList));
         _communicationManager.addHabboConnectionMessageEvent(new _SafeCls_658(onForumData));
         context.addLinkEventTracker(this);
         startPollingForUnreadForumsCount();
      }
      
      override public function dispose() : void
      {
         if(_SafeStr_7941 != null)
         {
            _SafeStr_7941.stop();
            _SafeStr_7941 = null;
         }
         super.dispose();
      }
      
      private function startPollingForUnreadForumsCount() : void
      {
         var _loc1_:int = int(_configurationManager.getInteger("groupforum.poll.period",300));
         _SafeStr_7941 = new Timer(_loc1_ * 1000,0);
         _SafeStr_7941.addEventListener("timer",onUnreadForumsCountUpdateTimerEvent);
         _SafeStr_7941.start();
         onUnreadForumsCountUpdateTimerEvent(null);
      }
      
      public function openGroupForum(param1:int) : void
      {
         if(!_communicationManager)
         {
            return;
         }
         initForum(param1);
         requestThreadList(param1,0);
      }
      
      public function get linkPattern() : String
      {
         return "groupforum/";
      }
      
      public function linkReceived(param1:String) : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         if(!_communicationManager)
         {
            return;
         }
         var _loc3_:Array = param1.split("/");
         if(_loc3_.length < 2)
         {
            return;
         }
         if(_loc3_[1] == "list")
         {
            if(_loc3_.length == 3)
            {
               switch(_loc3_[2])
               {
                  case "active":
                     _loc5_ = 0;
                     break;
                  case "popular":
                     _loc5_ = 1;
                     break;
                  case "my":
                     _loc5_ = 2;
                     break;
                  default:
                     return;
               }
               openForumsList(_loc5_);
            }
         }
         else
         {
            _loc6_ = int(_loc3_[1]);
            if(_loc6_ == 0)
            {
               return;
            }
            _SafeStr_6835 = null;
            if(_loc3_.length == 2)
            {
               openGroupForum(_loc6_);
            }
            else
            {
               var _loc2_:int = int(_loc3_[2]);
               var _loc4_:int = 0;
               if(_loc3_.length > 3)
               {
                  _loc4_ = int(_loc3_[3]);
               }
               initForum(_loc6_);
               _communicationManager.connection.send(new _SafeCls_1119(_loc6_,0));
               goToMessageIndex(_loc6_,0,0);
            }
         }
      }
      
      public function openForumsList(param1:int, param2:int = 0) : void
      {
         markForumAsRead();
         _SafeStr_8142 = param1;
         _SafeStr_7632 = -1;
         _communicationManager.connection.send(new _SafeCls_706(param1,param2,20));
      }
      
      private function onForumsList(param1:_SafeCls_469) : void
      {
         var _loc3_:_SafeCls_1878 = param1.getParser();
         var _loc2_:ForumsListData = new ForumsListData(_loc3_);
         if(_SafeStr_2784 != null && _SafeStr_6938 > 0)
         {
            _loc2_.updateUnreadMessages(_SafeStr_2784,_SafeStr_6938);
         }
         if(_loc2_.listCode == 2)
         {
            updateUnreadForumsCount(_loc2_.unreadForumsCount);
         }
         if(_SafeStr_8142 != _loc2_.listCode)
         {
            return;
         }
         _SafeStr_6835 = _loc2_;
         if(!_SafeStr_6663)
         {
            _SafeStr_6663 = new GroupForumView(this);
         }
         _SafeStr_6663.openForumsList(_SafeStr_6835);
      }
      
      private function initForum(param1:int) : void
      {
         markForumAsRead();
         _SafeStr_8142 = -1;
         _SafeStr_7632 = param1;
         _SafeStr_6938 = 0;
         _communicationManager.connection.send(new _SafeCls_1207(param1));
      }
      
      private function onForumData(param1:_SafeCls_658) : void
      {
         var _loc4_:_SafeCls_2081 = param1.getParser().forumData;
         if(_SafeStr_7632 != _loc4_.groupId)
         {
            return;
         }
         if(!_loc4_.canRead)
         {
            if(_SafeStr_6663 != null)
            {
               _SafeStr_6663.dispose();
            }
            _SafeStr_2784 = null;
            _SafeStr_7632 = 0;
            var _loc2_:_SafeCls_58 = new _SafeCls_58();
            var _loc3_:String = localizationManager.getLocalization("groupforum.view.error.operation_read");
            null.add("message",localizationManager.getLocalizationWithParams("groupforum.view.error." + _loc4_.readPermissionError,"","operation",null));
            notifications.showNotification("forums.error.access_denied",null);
            return;
         }
         _SafeStr_2784 = _loc4_;
         _SafeStr_6938 = _loc4_.lastReadMessageId;
      }
      
      public function requestThreadList(param1:int, param2:int) : void
      {
         if(_communicationManager)
         {
            _communicationManager.connection.send(new _SafeCls_208(param1,param2,20));
         }
      }
      
      private function onThreadList(param1:_SafeCls_742) : void
      {
         var _loc2_:_SafeCls_1739 = param1.getParser();
         if(_SafeStr_2784 == null || _SafeStr_2784.groupId != _loc2_.groupId)
         {
            return;
         }
         _SafeStr_7140 = new ThreadsListData(_SafeStr_2784.totalThreads,_loc2_.startIndex,_loc2_.threads);
         if(!_SafeStr_6663)
         {
            _SafeStr_6663 = new GroupForumView(this);
         }
         _SafeStr_6663.openThreadList(_SafeStr_6835,_SafeStr_2784,_SafeStr_7140);
      }
      
      public function requestThreadMessageList(param1:int, param2:int, param3:int) : void
      {
         if(_communicationManager)
         {
            _communicationManager.connection.send(new _SafeCls_1219(param1,param2,param3,20));
         }
      }
      
      private function onThreadMessageList(param1:_SafeCls_398) : void
      {
         var _loc3_:_SafeCls_1821 = param1.getParser();
         if(_SafeStr_2784 == null || _SafeStr_2784.groupId != _loc3_.groupId || _SafeStr_7140 == null)
         {
            return;
         }
         _SafeStr_8300 = _loc3_.threadId;
         var _loc2_:_SafeCls_2066 = _SafeStr_7140.threadsById[_SafeStr_8300];
         if(_loc2_ == null)
         {
            return;
         }
         var _loc4_:int = _loc3_.startIndex;
         var _loc5_:int = _loc2_.nMessages;
         _SafeStr_7652 = new MessagesListData(_SafeStr_8300,_loc5_,_loc4_,_loc3_.messages);
         if(!_SafeStr_6663)
         {
            _SafeStr_6663 = new GroupForumView(this);
         }
         _SafeStr_6663.openMessagesList(_SafeStr_6835,_SafeStr_2784,_SafeStr_7140,_SafeStr_7652);
         if(_loc3_.messages.length > 0)
         {
            var _loc6_:_SafeCls_1985 = _SafeCls_1985(_loc3_.messages[_loc3_.messages.length - 1]);
            if(_loc6_)
            {
               updateUnreadMessageCounts(null.messageId,null.threadId,null.messageIndex);
            }
         }
      }
      
      public function updateForumSettings(param1:int, param2:int, param3:int, param4:int, param5:int) : void
      {
         if(_communicationManager)
         {
            _communicationManager.connection.send(new _SafeCls_907(param1,param2,param3,param4,param5));
         }
      }
      
      public function postNewThread(param1:int, param2:String, param3:String) : void
      {
         if(_communicationManager)
         {
            _communicationManager.connection.send(new _SafeCls_631(param1,0,param2,param3));
            _lastPostTime = getTimer();
         }
      }
      
      private function onPostThreadMessage(param1:_SafeCls_974) : void
      {
         var _loc3_:_SafeCls_2080 = null;
         var _loc2_:_SafeCls_1790 = _SafeCls_1790(param1.getParser());
         if(_SafeStr_8326)
         {
            _SafeStr_8326.dispose();
         }
         if(_SafeStr_2784 != null && _SafeStr_2784.groupId == _loc2_.groupId)
         {
            updateUnreadMessageCounts(_loc2_.thread.lastMessageId,_loc2_.thread.threadId,_loc2_.thread.nMessages - 1);
         }
         if(_SafeStr_6835 != null)
         {
            _loc3_ = _SafeStr_6835.getForumData(_loc2_.groupId);
            if(_loc3_ != null)
            {
               _loc3_.addNewThread(_loc2_.thread);
            }
         }
         if(_SafeStr_6663 == null)
         {
            return;
         }
         if(_SafeStr_2784 == null || _loc2_.groupId != _SafeStr_2784.groupId)
         {
            return;
         }
         requestThreadList(_SafeStr_2784.groupId,0);
      }
      
      public function postNewMessage(param1:int, param2:int, param3:String) : void
      {
         if(_communicationManager)
         {
            _communicationManager.connection.send(new _SafeCls_631(param1,param2,"",param3));
            _lastPostTime = getTimer();
         }
      }
      
      private function onPostMessageMessage(param1:_SafeCls_1192) : void
      {
         if(_SafeStr_8326)
         {
            _SafeStr_8326.dispose();
         }
         if(_SafeStr_6663 == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1791 = _SafeCls_1791(param1.getParser());
         if(_SafeStr_2784 == null || _loc2_.groupId != _SafeStr_2784.groupId || _loc2_.threadId != _SafeStr_8300)
         {
            return;
         }
         var _loc3_:int = _loc2_.message.messageIndex - _loc2_.message.messageIndex % 20;
         requestThreadMessageList(_SafeStr_2784.groupId,_SafeStr_8300,_loc3_);
      }
      
      public function deleteThread(param1:_SafeCls_2081, param2:int) : void
      {
         var _loc3_:int = 0;
         if(_communicationManager)
         {
            if(param1.canModerate)
            {
               _loc3_ = 10;
            }
            if(param1.isStaff)
            {
               _loc3_ = 20;
            }
            _communicationManager.connection.send(new _SafeCls_1246(param1.groupId,param2,_loc3_));
         }
      }
      
      public function unDeleteThread(param1:_SafeCls_2080, param2:int) : void
      {
         if(_communicationManager)
         {
            _communicationManager.connection.send(new _SafeCls_1246(param1.groupId,param2,1));
         }
      }
      
      public function lockThread(param1:_SafeCls_2080, param2:int, param3:Boolean, param4:Boolean) : void
      {
         if(_communicationManager)
         {
            _communicationManager.connection.send(new _SafeCls_736(param1.groupId,param2,param3,param4));
         }
      }
      
      public function stickThread(param1:_SafeCls_2080, param2:int, param3:Boolean, param4:Boolean) : void
      {
         if(_communicationManager)
         {
            _communicationManager.connection.send(new _SafeCls_736(param1.groupId,param2,param3,param4));
         }
      }
      
      public function reportThread(param1:_SafeCls_2080, param2:int) : void
      {
         if(_help)
         {
            _help.reportThread(param1.groupId,param2);
         }
      }
      
      private function onUpdateThread(param1:_SafeCls_421) : void
      {
         var _loc2_:_SafeCls_1564 = param1.getParser();
         if(_SafeStr_2784 == null || _SafeStr_2784.groupId != _loc2_.groupId)
         {
            return;
         }
         var _loc3_:_SafeCls_2066 = _loc2_.thread;
         if(_SafeStr_7140 && _SafeStr_6663)
         {
            if(_SafeStr_7140.updateThread(_loc3_))
            {
               _SafeStr_6663.updateThread(_loc3_);
               return;
            }
         }
         _SafeStr_7140 = new ThreadsListData(1,0,[_loc3_]);
      }
      
      public function deleteMessage(param1:_SafeCls_2081, param2:int, param3:int) : void
      {
         var _loc4_:int = 0;
         if(_communicationManager)
         {
            _loc4_ = 10;
            if(param1.isStaff)
            {
               _loc4_ = 20;
            }
            _communicationManager.connection.send(new _SafeCls_826(_SafeStr_2784.groupId,param2,param3,_loc4_));
         }
      }
      
      public function unDeleteMessage(param1:_SafeCls_2080, param2:int, param3:int) : void
      {
         if(_communicationManager)
         {
            _communicationManager.connection.send(new _SafeCls_826(param1.groupId,param2,param3,1));
         }
      }
      
      public function reportMessage(param1:_SafeCls_2080, param2:int, param3:int) : void
      {
         if(_help)
         {
            _help.reportMessage(param1.groupId,param2,param3);
         }
      }
      
      private function onUpdateMessage(param1:_SafeCls_463) : void
      {
         var _loc5_:int = 0;
         var _loc6_:_SafeCls_1985 = null;
         var _loc3_:_SafeCls_1946 = param1.getParser();
         if(_SafeStr_2784 == null || _SafeStr_2784.groupId != _loc3_.groupId || _SafeStr_8300 != _loc3_.threadId)
         {
            return;
         }
         var _loc2_:_SafeCls_1985 = _loc3_.message;
         var _loc4_:Array = _SafeStr_7652["messages"];
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc6_ = _loc4_[_loc5_];
            if(_loc6_.messageId == _loc2_.messageId)
            {
               _loc4_[_loc5_] = _loc2_;
               if(_SafeStr_6663)
               {
                  _SafeStr_6663.updateMessage(_loc2_);
               }
               return;
            }
            _loc5_++;
         }
      }
      
      public function goToMessageIndex(param1:int, param2:int, param3:int) : void
      {
         _SafeStr_8785 = param2;
         var _loc4_:int = Math.floor(param3 / 20);
         _SafeStr_8947 = param3 % 20;
         requestThreadMessageList(param1,param2,_loc4_ * 20);
      }
      
      public function getUserInfo(param1:int) : void
      {
         if(_communicationManager)
         {
            _communicationManager.connection.send(new _SafeCls_450(param1));
         }
      }
      
      public function closeMainView() : void
      {
         markForumAsRead();
         _SafeStr_6663 = null;
         _SafeStr_2784 = null;
         _SafeStr_8142 = -1;
         _SafeStr_7632 = -1;
      }
      
      public function markForumAsRead(param1:Boolean = false) : void
      {
         var _loc2_:_SafeCls_786 = null;
         if(_communicationManager && _SafeStr_2784)
         {
            if(param1 || _SafeStr_6938 > _SafeStr_2784.lastReadMessageId)
            {
               _loc2_ = new _SafeCls_786();
               if(param1)
               {
                  _loc2_.add(_SafeStr_2784.groupId,Math.max(_SafeStr_2784.totalMessages,_SafeStr_6938),_SafeStr_6938 == 0);
               }
               else
               {
                  _loc2_.add(_SafeStr_2784.groupId,_SafeStr_6938,false);
               }
               _communicationManager.connection.send(_loc2_);
            }
         }
         _SafeStr_6938 = 0;
         _lastReadMessageIndexByThread = new Dictionary();
      }
      
      public function markForumsAsRead() : void
      {
         var _loc1_:_SafeCls_786 = null;
         if(_communicationManager && _SafeStr_6835)
         {
            _loc1_ = new _SafeCls_786();
            for each(var _loc2_ in _SafeStr_6835.forums)
            {
               if(_loc2_.unreadMessages > 0)
               {
                  _loc1_.add(_loc2_.groupId,_loc2_.totalMessages,true);
               }
            }
            if(_loc1_.size > 0)
            {
               _communicationManager.connection.send(_loc1_);
               updateUnreadForumsCount(0);
            }
         }
      }
      
      public function getThreadLastReadMessageIndex(param1:int) : int
      {
         var _loc2_:* = _lastReadMessageIndexByThread[param1];
         if(_loc2_ != null)
         {
            return int(_loc2_);
         }
         if(_SafeStr_7140)
         {
            var _loc3_:_SafeCls_2066 = _SafeStr_7140.threadsById[param1];
         }
         return -1;
      }
      
      public function updateUnreadMessageCounts(param1:int, param2:int, param3:int) : void
      {
         if(param1 > _SafeStr_6938)
         {
            _SafeStr_6938 = param1;
            if(_SafeStr_6835)
            {
               _SafeStr_6835.updateUnreadMessages(_SafeStr_2784,param1);
               if(_SafeStr_6835.listCode == 2)
               {
                  updateUnreadForumsCount(_SafeStr_6835.unreadForumsCount);
               }
            }
         }
         _lastReadMessageIndexByThread[param2] = param3;
      }
      
      public function getGoToMessageIndex() : int
      {
         return _SafeStr_8947;
      }
      
      public function getGoToThreadId() : int
      {
         return _SafeStr_8785;
      }
      
      public function resetGoTo() : void
      {
         _SafeStr_8785 = -1;
         _SafeStr_8947 = -1;
      }
      
      public function updateUnreadForumsCount(param1:int) : void
      {
         if(_SafeStr_3542 == param1)
         {
            return;
         }
         if(param1 > _SafeStr_3542)
         {
            if(_soundManager != null)
            {
            }
         }
         _SafeStr_3542 = param1;
         events.dispatchEvent(new UnseenForumsCountUpdatedEvent("UNSEEN_FORUMS_COUNT",param1));
         if(_SafeStr_6663 != null)
         {
            _SafeStr_6663.updateUnreadForumsCount(param1);
         }
      }
      
      private function onUnreadForumsCountUpdateTimerEvent(param1:TimerEvent) : void
      {
         if(_SafeStr_6663 != null)
         {
            _communicationManager.connection.send(new _SafeCls_706(2,0,20));
         }
         else
         {
            _communicationManager.connection.send(new _SafeCls_244());
         }
      }
      
      private function onUnreadForumsCountMessage(param1:_SafeCls_798) : void
      {
         updateUnreadForumsCount(param1.getParser().unreadForumsCount);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_53 = "_-pa"
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_65 = "_-g1t"
 * @identifier _SafeCls_208 = "_-E2y"
 * @identifier _SafeCls_244 = "_-42e"
 * @identifier _SafeCls_398 = "_-Qj"
 * @identifier _SafeCls_421 = "_-G2y"
 * @identifier _SafeCls_450 = "_-PF"
 * @identifier _SafeCls_463 = "_-A5"
 * @identifier _SafeCls_469 = "_-12j"
 * @identifier _SafeCls_631 = "_-e1G"
 * @identifier _SafeCls_658 = "_-B10"
 * @identifier _SafeCls_706 = "_-sL"
 * @identifier _SafeCls_736 = "_-dX"
 * @identifier _SafeCls_742 = "_-bJ"
 * @identifier _SafeCls_786 = "_-vj"
 * @identifier _SafeCls_798 = "_-6z"
 * @identifier _SafeCls_826 = "_-81W"
 * @identifier _SafeCls_907 = "_-v10"
 * @identifier _SafeCls_974 = "_-r1O"
 * @identifier _SafeCls_1119 = "_-i18"
 * @identifier _SafeCls_1192 = "_-G1a"
 * @identifier _SafeCls_1207 = "_-Oa"
 * @identifier _SafeCls_1219 = "_-r0"
 * @identifier _SafeCls_1246 = "_-b1X"
 * @identifier _SafeCls_1564 = "_-LV"
 * @identifier _SafeCls_1739 = "_-r1B"
 * @identifier _SafeCls_1790 = "_-TY"
 * @identifier _SafeCls_1791 = "_-tt"
 * @identifier _SafeCls_1821 = "_-tX"
 * @identifier _SafeCls_1878 = "_-z1A"
 * @identifier _SafeCls_1946 = "_-A1f"
 * @identifier _SafeCls_1985 = "_-326"
 * @identifier _SafeCls_2066 = "_-Cv"
 * @identifier _SafeCls_2080 = "_-PT"
 * @identifier _SafeCls_2081 = "_-92t"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4304 = "_-SA"
 * @identifier _SafeCls_4763 = "_-N21"
 * @identifier _SafeCls_4770 = "_-51W"
 * @identifier _SafeCls_6129 = "_-M1o"
 * @identifier _SafePkg_166 = "_-71J"
 * @identifier _SafePkg_209 = "_-31d"
 * @identifier _SafePkg_399 = "_-w1g"
 * @identifier _SafePkg_1450 = "_-Q1i"
 * @identifier _SafeStr_2784 = "_-vS"
 * @identifier _SafeStr_3542 = "_-JR"
 * @identifier _SafeStr_6663 = "_-2f"
 * @identifier _SafeStr_6835 = "_-81Q"
 * @identifier _SafeStr_6938 = "_-rE"
 * @identifier _SafeStr_7140 = "_-S1B"
 * @identifier _SafeStr_7632 = "_-S1T"
 * @identifier _SafeStr_7652 = "_-N18"
 * @identifier _SafeStr_7941 = "_-tH"
 * @identifier _SafeStr_8142 = "_-d1n"
 * @identifier _SafeStr_8300 = "_-u1J"
 * @identifier _SafeStr_8326 = "_-o1s"
 * @identifier _SafeStr_8785 = "_-8N"
 * @identifier _SafeStr_8947 = "_-O2j"
 * @identifier _SafeStr_10060 = "_-22w"
 */
