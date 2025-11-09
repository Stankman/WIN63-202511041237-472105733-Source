package com.sulake.habbo.messenger
{
   import _SafePkg_314._SafeCls_313;
   import _SafePkg_162._SafeCls_1030;
   import _SafePkg_220._SafeCls_718;
   import _SafePkg_220._SafeCls_945;
   import _SafePkg_220._SafeCls_607;
   import _SafePkg_220._SafeCls_430;
   import _SafePkg_220._SafeCls_964;
   import _SafePkg_220._SafeCls_781;
   import _SafePkg_220._SafeCls_276;
   import _SafePkg_213._SafeCls_1177;
   import _SafePkg_1370._SafeCls_1447;
   import _SafePkg_1370._SafeCls_1810;
   import _SafePkg_1370._SafeCls_1574;
   import _SafePkg_1370._SafeCls_1670;
   import _SafePkg_1370._SafeCls_1673;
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
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.friendlist._SafeCls_6034;
   import com.sulake.habbo.friendlist._SafeCls_4501;
   import com.sulake.habbo.help.IHabboHelp;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.messenger.events.ActiveConversationEvent;
   import com.sulake.habbo.messenger.events.MiniMailMessageEvent;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.sound._SafeCls_4770;
   import com.sulake.habbo.tracking._SafeCls_4304;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboFriendList;
   import com.sulake.iid.IIDHabboHelp;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboSoundManager;
   import com.sulake.iid.IIDHabboTracking;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDSessionDataManager;
   
   public class HabboMessenger extends _SafeCls_54 implements _SafeCls_4300, ILinkEventTracker
   {
      
      private var _windowManager:_SafeCls_4295;
      
      private var _communication:_SafeCls_59;
      
      private var _localization:_SafeCls_52;
      
      private var _friendList:_SafeCls_4501;
      
      private var _soundManager:_SafeCls_4770;
      
      private var _tracking:_SafeCls_4304;
      
      private var _SafeStr_7839:int = 0;
      
      private var _sessionDataManager:ISessionDataManager;
      
      private var _help:IHabboHelp;
      
      private var _SafeStr_6663:MainView;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_3413:Boolean = false;
      
      private var _followingToGroupRoom:Boolean = false;
      
      public function HabboMessenger(param1:_SafeCls_65, param2:uint = 0, param3:_SafeCls_55 = null)
      {
         super(param1,param2,param3);
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_4295):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDHabboSoundManager(),function(param1:_SafeCls_4770):void
         {
            _soundManager = param1;
         }),new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_59):void
         {
            _communication = param1;
         }),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_52):void
         {
            _localization = param1;
         }),new ComponentDependency(new IIDHabboFriendList(),function(param1:_SafeCls_4501):void
         {
            _friendList = param1;
         }),new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionDataManager = param1;
         }),new ComponentDependency(new IIDHabboTracking(),function(param1:_SafeCls_4304):void
         {
            _tracking = param1;
         }),new ComponentDependency(new IIDHabboHelp(),function(param1:IHabboHelp):void
         {
            _help = param1;
         })]);
      }
      
      override protected function initComponent() : void
      {
         _messageEvents = new Vector.<IMessageEvent>(0);
         addMessageEvent(new _SafeCls_964(onMessengerInit));
         addMessageEvent(new _SafeCls_313(onAccountPreferences));
         addMessageEvent(new _SafeCls_1030(onHabboGroupDetails));
         if(getBoolean("client.minimail.embed.enabled"))
         {
            addMessageEvent(new _SafeCls_945(onMiniMailMessage));
            addMessageEvent(new _SafeCls_430(onMiniMailUnreadCount));
         }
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
         }
         super.dispose();
      }
      
      private function onMiniMailMessage(param1:IMessageEvent) : void
      {
         _SafeStr_7839 = _SafeStr_7839 + 1;
         playMessageReceivedSound();
         events.dispatchEvent(new MiniMailMessageEvent("MMME_new",_SafeStr_7839));
      }
      
      private function onMiniMailUnreadCount(param1:IMessageEvent) : void
      {
         _SafeStr_7839 = (param1.parser as _SafeCls_1574).unreadMessageCount;
         events.dispatchEvent(new MiniMailMessageEvent("MMME_unread",_SafeStr_7839));
      }
      
      private function onAccountPreferences(param1:_SafeCls_313) : void
      {
         _SafeStr_3413 = param1.getParser().roomInvitesIgnored;
      }
      
      private function onHabboGroupDetails(param1:_SafeCls_1030) : void
      {
         if(_followingToGroupRoom)
         {
            _followingToGroupRoom = false;
            send(new _SafeCls_1177(param1.data.roomId));
         }
      }
      
      public function getRoomInvitesIgnored() : Boolean
      {
         return _SafeStr_3413;
      }
      
      public function setRoomInvitesIgnored(param1:Boolean) : void
      {
         _SafeStr_3413 = param1;
      }
      
      private function onMessengerInit(param1:IMessageEvent) : void
      {
         _SafeStr_6663 = new MainView(this);
         addMessageEvent(new _SafeCls_781(onNewConsoleMessage));
         addMessageEvent(new _SafeCls_718(onConsoleHistory));
         addMessageEvent(new _SafeCls_607(onInstantMessageError));
         addMessageEvent(new _SafeCls_276(onRoomInvite));
      }
      
      public function startConversation(param1:int) : void
      {
         if(_SafeStr_6663 != null)
         {
            _SafeStr_6663.startConversation(param1);
            _SafeStr_6663.show(true);
         }
      }
      
      public function getUnseenMiniMailMessageCount() : int
      {
         return _SafeStr_7839;
      }
      
      public function setFollowingAllowed(param1:int, param2:Boolean) : void
      {
         if(_SafeStr_6663 != null)
         {
            _SafeStr_6663.setFollowingAllowed(param1,param2);
         }
      }
      
      public function setOnlineStatus(param1:int, param2:Boolean) : void
      {
         if(_SafeStr_6663 != null)
         {
            _SafeStr_6663.setOnlineStatus(param1,param2);
         }
      }
      
      public function send(param1:IMessageComposer) : void
      {
         _communication.connection.send(param1);
      }
      
      public function playSendSound() : void
      {
         if(_soundManager != null)
         {
            _soundManager.playSound("HBST_message_sent");
         }
      }
      
      public function isOpen() : Boolean
      {
         return _SafeStr_6663 != null && _SafeStr_6663.isOpen;
      }
      
      public function toggleMessenger() : void
      {
         if(_SafeStr_6663 != null)
         {
            _SafeStr_6663.toggle();
         }
      }
      
      public function getText(param1:String) : String
      {
         return _localization.getLocalization(param1,param1);
      }
      
      private function onNewConsoleMessage(param1:_SafeCls_781) : void
      {
         var _loc2_:_SafeCls_1810 = param1.getParser();
         _SafeCls_48.log("Received console msg: " + _loc2_.messageText + ", " + _loc2_.chatId);
         if(_SafeStr_6663 != null)
         {
            _SafeStr_6663.addConsoleMessage(_loc2_.chatId,_loc2_.messageText,_loc2_.secondsSinceSent,_loc2_.messageId,_loc2_.confirmationId,_loc2_.senderId,_loc2_.senderName,_loc2_.senderFigure);
            if(!_SafeStr_6663.isOpen)
            {
               playMessageReceivedSound();
            }
         }
      }
      
      private function onConsoleHistory(param1:_SafeCls_718) : void
      {
         var _loc2_:_SafeCls_1673 = param1.getParser();
         if(_SafeStr_6663 != null)
         {
            _SafeStr_6663.loadMessageHistory(_loc2_.chatId,_loc2_.historyFragment);
         }
      }
      
      private function onRoomInvite(param1:_SafeCls_276) : void
      {
         var _loc2_:_SafeCls_1447 = param1.getParser();
         if(_SafeStr_6663 != null)
         {
            _SafeStr_6663.addRoomInvite(_loc2_.senderId,_loc2_.messageText);
            if(!_SafeStr_6663.isOpen)
            {
               playMessageReceivedSound();
            }
         }
      }
      
      private function playMessageReceivedSound() : void
      {
         if(_soundManager != null)
         {
            _soundManager.playSound("HBST_message_received");
         }
      }
      
      private function onInstantMessageError(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1670 = (param1 as _SafeCls_607).getParser();
         if(_SafeStr_6663 != null)
         {
            _SafeStr_6663.onInstantMessageError(_loc2_.userId,_loc2_.errorCode,_loc2_.message);
         }
      }
      
      public function conversationCountUpdated(param1:int, param2:Boolean) : void
      {
         events.dispatchEvent(new ActiveConversationEvent("ACCE_changed",param1,param2));
      }
      
      public function getXmlWindow(param1:String) : _SafeCls_5959
      {
         var _loc3_:IAsset = assets.getAssetByName(param1 + "_xml");
         var _loc2_:XmlAsset = XmlAsset(_loc3_);
         return _windowManager.buildFromXML(XML(_loc2_.content));
      }
      
      public function trackGoogle(param1:String, param2:String, param3:int = -1) : void
      {
         if(_tracking)
         {
            _tracking.trackGoogle(param1,param2,param3);
         }
      }
      
      internal function getFriend(param1:int, param2:ChatEntry = null) : _SafeCls_6034
      {
         var _loc3_:_SafeCls_6034 = _friendList.getFriend(param1);
         if(_loc3_ == null && param2 != null)
         {
            return new DummyFriend(param2.senderId,param2.senderName,param2.senderFigure);
         }
         return _loc3_;
      }
      
      public function get sessionDataManager() : ISessionDataManager
      {
         return _sessionDataManager;
      }
      
      public function get localization() : _SafeCls_52
      {
         return _localization;
      }
      
      internal function reportUser(param1:int) : void
      {
         _help.reportUserFromIM(param1);
      }
      
      public function set followingToGroupRoom(param1:Boolean) : void
      {
         _followingToGroupRoom = param1;
      }
      
      public function closeConversation(param1:int) : void
      {
         _SafeStr_6663.hideConversation(param1);
      }
      
      public function get linkPattern() : String
      {
         return "messenger/";
      }
      
      public function linkReceived(param1:String) : void
      {
         var _loc2_:Array = param1.split("/");
         if(_loc2_.length < 2)
         {
            return;
         }
         var _loc3_:int = int(_loc2_[1]);
         startConversation(_loc3_);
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
 * @identifier _SafeCls_276 = "_-o1H"
 * @identifier _SafeCls_313 = "_-T1f"
 * @identifier _SafeCls_430 = "_-e8"
 * @identifier _SafeCls_607 = "_-T1q"
 * @identifier _SafeCls_718 = "_-61M"
 * @identifier _SafeCls_781 = "_-ma"
 * @identifier _SafeCls_945 = "_-P1D"
 * @identifier _SafeCls_964 = "_-l1Y"
 * @identifier _SafeCls_1030 = "_-j1F"
 * @identifier _SafeCls_1177 = "_-S18"
 * @identifier _SafeCls_1447 = "_-81q"
 * @identifier _SafeCls_1574 = "_-Q4"
 * @identifier _SafeCls_1670 = "_-iy"
 * @identifier _SafeCls_1673 = "_-j8"
 * @identifier _SafeCls_1810 = "_-H1O"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4300 = "_-d1Z"
 * @identifier _SafeCls_4304 = "_-SA"
 * @identifier _SafeCls_4501 = "_-b1J"
 * @identifier _SafeCls_4770 = "_-51W"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_6034 = "_-Qk"
 * @identifier _SafePkg_162 = "_-529"
 * @identifier _SafePkg_213 = "_-WL"
 * @identifier _SafePkg_220 = "_-9Z"
 * @identifier _SafePkg_314 = "_-21r"
 * @identifier _SafePkg_1370 = "_-a1e"
 * @identifier _SafeStr_3413 = "_-up"
 * @identifier _SafeStr_6663 = "_-2f"
 * @identifier _SafeStr_7839 = "_-E9"
 */
