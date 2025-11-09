package com.sulake.habbo.help
{
   import _SafePkg_243._SafeCls_343;
   import _SafePkg_166._SafeCls_487;
   import _SafePkg_253._SafeCls_252;
   import _SafePkg_253._SafeCls_818;
   import _SafePkg_253._SafeCls_2072;
   import _SafePkg_253._SafeCls_1091;
   import _SafePkg_2106.HumanGameObjectData;
   import _SafePkg_1436._SafeCls_1629;
   import _SafePkg_1436._SafeCls_1622;
   import _SafePkg_316._SafeCls_856;
   import _SafePkg_160._SafeCls_159;
   import _SafePkg_160._SafeCls_1156;
   import _SafePkg_160._SafeCls_260;
   import _SafePkg_160._SafeCls_673;
   import _SafePkg_1407._SafeCls_1479;
   import _SafePkg_1340._SafeCls_1706;
   import _SafePkg_199._SafeCls_725;
   import _SafePkg_199._SafeCls_674;
   import _SafePkg_199._SafeCls_1987;
   import _SafePkg_459._SafeCls_815;
   import _SafePkg_172._SafeCls_1097;
   import _SafePkg_1361._SafeCls_1399;
   import _SafePkg_1424._SafeCls_1526;
   import _SafePkg_374._SafeCls_728;
   import _SafePkg_374._SafeCls_391;
   import _SafePkg_374._SafeCls_698;
   import _SafePkg_374._SafeCls_1117;
   import _SafePkg_174._SafeCls_1096;
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.core.utils.ErrorReportStorage;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.communication.messages.parser.help._SafeCls_1600;
   import com.sulake.habbo.communication.messages.parser.help._SafeCls_1511;
   import com.sulake.habbo.freeflowchat._SafeCls_4303;
   import com.sulake.habbo.friendlist._SafeCls_4501;
   import com.sulake.habbo.help.cfh.registry.chat.ChatEventHandler;
   import com.sulake.habbo.help.cfh.registry.chat.ChatRegistry;
   import com.sulake.habbo.help.cfh.registry.instantmessage.InstantMessageEventHandler;
   import com.sulake.habbo.help.cfh.registry.instantmessage.InstantMessageRegistry;
   import com.sulake.habbo.help.cfh.registry.user.UserRegistry;
   import com.sulake.habbo.help.namechange.NameChangeController;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.navigator._SafeCls_4296;
   import com.sulake.habbo.session.IRoomSessionManager;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.sound._SafeCls_4770;
   import com.sulake.habbo.toolbar.IHabboToolbar;
   import com.sulake.habbo.toolbar.events.HabboToolbarEvent;
   import com.sulake.habbo.tracking._SafeCls_4304;
   import com.sulake.habbo.utils.StringUtil;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.habbo.window.utils.IModalDialog;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboFreeFlowChat;
   import com.sulake.iid.IIDHabboFriendList;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboNavigator;
   import com.sulake.iid.IIDHabboRoomSessionManager;
   import com.sulake.iid.IIDHabboSoundManager;
   import com.sulake.iid.IIDHabboToolbar;
   import com.sulake.iid.IIDHabboTracking;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDSessionDataManager;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   
   public class HabboHelp extends _SafeCls_54 implements IHabboHelp, ILinkEventTracker
   {
      
      public static const REPORT_TYPE_EMERGENCY:int = 1;
      
      public static const REPORT_TYPE_GUIDE:int = 2;
      
      public static const REPORT_TYPE_IM:int = 3;
      
      public static const REPORT_TYPE_ROOM:int = 4;
      
      public static const REPORT_TYPE_BULLY:int = 6;
      
      public static const REPORT_TYPE_THREAD:int = 7;
      
      public static const REPORT_TYPE_MESSAGE:int = 8;
      
      public static const REPORT_TYPE_PHOTO:int = 9;
      
      private var _toolbar:IHabboToolbar;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _communicationManager:_SafeCls_59;
      
      private var _localizationManager:_SafeCls_52;
      
      private var _roomSessionManager:IRoomSessionManager;
      
      private var _sessionDataManager:ISessionDataManager;
      
      private var _navigator:_SafeCls_4296;
      
      private var _tracking:_SafeCls_4304;
      
      private var _soundManager:_SafeCls_4770;
      
      private var _friendList:_SafeCls_4501;
      
      private var _freeFlowChat:_SafeCls_4303;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_8253:ChatEventHandler;
      
      private var _SafeStr_10150:InstantMessageEventHandler;
      
      private var _SafeStr_7011:GuideHelpManager;
      
      private var _userRegistry:UserRegistry = new UserRegistry();
      
      private var _chatRegistry:ChatRegistry = new ChatRegistry();
      
      private var _instantMessageRegistry:InstantMessageRegistry = new InstantMessageRegistry();
      
      private var _SafeStr_7447:NameChangeController;
      
      private var _SafeStr_6563:CallForHelpManager;
      
      private var _SafeStr_7258:WelcomeScreenController;
      
      private var _SafeStr_7521:HabboWayController;
      
      private var _SafeStr_7012:HabboWayQuizController;
      
      private var _SafeStr_7524:SafetyBookletController;
      
      private var _outsideRoom:Boolean;
      
      private var _SafeStr_6809:int;
      
      private var _reportMessage:IMessageComposer;
      
      private var _SafeStr_7722:int = -1;
      
      private var _SafeStr_6544:int;
      
      private var _SafeStr_2305:Vector.<_SafeCls_2072>;
      
      private var _SafeStr_6931:TopicsFlowHelpController;
      
      private var _sanctionInfo:SanctionInfo;
      
      private var _reportStatus:MyReportStatus;
      
      public function HabboHelp(param1:_SafeCls_65, param2:uint = 0, param3:_SafeCls_55 = null)
      {
         super(param1,param2,param3);
      }
      
      public function get localization() : _SafeCls_52
      {
         return _localizationManager;
      }
      
      public function get windowManager() : _SafeCls_4295
      {
         return _windowManager;
      }
      
      public function get toolbar() : IHabboToolbar
      {
         return _toolbar;
      }
      
      public function get roomSessionManager() : IRoomSessionManager
      {
         return _roomSessionManager;
      }
      
      public function get sessionDataManager() : ISessionDataManager
      {
         return _sessionDataManager;
      }
      
      public function get communicationManager() : _SafeCls_59
      {
         return _communicationManager;
      }
      
      public function get navigator() : _SafeCls_4296
      {
         return _navigator;
      }
      
      public function get tracking() : _SafeCls_4304
      {
         return _tracking;
      }
      
      public function get soundManager() : _SafeCls_4770
      {
         return _soundManager;
      }
      
      public function get freeFlowChat() : _SafeCls_4303
      {
         return _freeFlowChat;
      }
      
      public function get newUserTourEnabled() : Boolean
      {
         return getBoolean("guide.help.new.user.tour.enabled");
      }
      
      public function get newIdentity() : Boolean
      {
         return getInteger("new.identity",0) > 0;
      }
      
      public function get citizenshipEnabled() : Boolean
      {
         return getBoolean("talent.track.citizenship.enabled");
      }
      
      public function get safetyQuizDisabled() : Boolean
      {
         return getBoolean("safety_quiz.disabled");
      }
      
      public function requestGuide() : void
      {
         if(getBoolean("guides.enabled"))
         {
            _SafeStr_7011.createHelpRequest(0);
         }
      }
      
      public function reportBully(param1:int) : void
      {
         if(_SafeStr_6563 != null)
         {
            _SafeStr_6563.reportBully(param1,_SafeStr_6544);
         }
      }
      
      public function startPhotoReportingInNewCfhFlow(param1:int, param2:String, param3:String, param4:int) : void
      {
         if(_SafeStr_6563 != null)
         {
            _SafeStr_6563.reportedRoomId = _SafeStr_6544;
            _SafeStr_6563.reportedUserId = param1;
            _SafeStr_6563.reportedUserName = param2;
            _SafeStr_6563.reportedRoomObjectId = param4;
            _SafeStr_6563.reportedExtraDataId = param3;
            _SafeStr_6931.openReportingContentReasonCategory(9);
         }
      }
      
      public function reportUser(param1:int, param2:int, param3:String) : void
      {
         _SafeStr_6563.reportedUserId = param1;
         _SafeStr_6931.openReportingChatLineSelection();
      }
      
      public function reportUserName(param1:int, param2:String) : void
      {
         _SafeStr_6563.reportedUserId = param1;
         _SafeStr_6563.reportedUserName = param2;
         _SafeStr_6563.reportedRoomId = -1;
         _SafeStr_6931.openReportingUserName();
      }
      
      public function reportUserFromIM(param1:int) : void
      {
         if(_SafeStr_6563 != null)
         {
            _SafeStr_6563.reportedUserId = param1;
            _SafeStr_6931.openReportingIMSelection();
         }
      }
      
      public function reportRoom(param1:int, param2:String, param3:String) : void
      {
         if(_SafeStr_6563 != null)
         {
            _SafeStr_6563.reportedRoomId = param1;
            _SafeStr_6563.reportedRoomName = param2;
            _SafeStr_6563.reportedUserId = -1;
            _SafeStr_6563.reportedUserName = "";
            _SafeStr_6931.openReportingContentReasonCategory(4);
         }
      }
      
      public function reportThread(param1:int, param2:int) : void
      {
         if(_SafeStr_6563 != null)
         {
            _SafeStr_6563.reportedGroupId = param1;
            _SafeStr_6563.reportedThreadId = param2;
            _SafeStr_6931.openReportingContentReasonCategory(7);
         }
      }
      
      public function reportSelfie(param1:String, param2:String, param3:int, param4:int, param5:int) : Boolean
      {
         if(_SafeStr_6563 != null)
         {
            if(param2.length < getInteger("help.cfh.length.minimum",15))
            {
               windowManager.alert("${generic.alert.title}","${help.cfh.error.msgtooshort}",0,null);
               return false;
            }
            _SafeStr_6563.reportSelfie(param1,param2,param3,param4,param5);
            return true;
         }
         return false;
      }
      
      public function reportPhoto(param1:String, param2:int, param3:int, param4:int, param5:int) : Boolean
      {
         if(_SafeStr_6563 != null)
         {
            if(param2 == 0)
            {
               windowManager.alert("${generic.alert.title}","${help.cfh.error.notopic}",0,null);
               return false;
            }
            _SafeStr_6563.reportPhoto(param1,param2,param3,param4,param5);
            return true;
         }
         return false;
      }
      
      public function reportMessage(param1:int, param2:int, param3:int) : void
      {
         if(_SafeStr_6563 != null)
         {
            _SafeStr_6563.reportedGroupId = param1;
            _SafeStr_6563.reportedThreadId = param2;
            _SafeStr_6563.reportedMessageId = param3;
            _SafeStr_6931.openReportingContentReasonCategory(8);
         }
      }
      
      public function startNameChange() : void
      {
         if(_SafeStr_7447 != null)
         {
            _SafeStr_7447.showView();
         }
      }
      
      public function startEmergencyRequest() : void
      {
         if(_SafeStr_6563 != null)
         {
            _SafeStr_6563.openEmergencyHelpRequest();
         }
      }
      
      public function showWelcomeScreen(param1:String, param2:String, param3:int, param4:String = null) : void
      {
         if(_SafeStr_7258 == null || _SafeStr_7258.disposed)
         {
            _SafeStr_7258 = new WelcomeScreenController(this);
         }
         _SafeStr_7258.showWelcomeScreen(param1,param2,param3,param4);
      }
      
      public function showHabboWay() : void
      {
         if(!_SafeStr_7521)
         {
            _SafeStr_7521 = new HabboWayController(this);
         }
         _SafeStr_7521.showHabboWay();
      }
      
      public function closeHabboWay() : void
      {
         if(_SafeStr_7521 != null)
         {
            _SafeStr_7521.closeWindow();
         }
      }
      
      public function showSafetyBooklet() : void
      {
         if(!_SafeStr_7524)
         {
            _SafeStr_7524 = new SafetyBookletController(this);
         }
         _SafeStr_7524.openSafetyBooklet();
      }
      
      public function closeSafetyBooklet() : void
      {
         if(_SafeStr_7524 != null)
         {
            _SafeStr_7524.closeWindow();
         }
      }
      
      public function showHabboWayQuiz() : void
      {
         if(_SafeStr_7012 == null || _SafeStr_7012.disposed)
         {
            _SafeStr_7012 = new HabboWayQuizController(this);
         }
         _SafeStr_7012.showHabboWayQuiz();
      }
      
      public function showSafetyQuiz() : void
      {
         if(_SafeStr_7012 == null || _SafeStr_7012.disposed)
         {
            _SafeStr_7012 = new HabboWayQuizController(this);
         }
         _SafeStr_7012.showSafetyQuiz();
      }
      
      public function showTourPopup() : void
      {
         _SafeStr_7011.openTourPopup();
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_4295):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionDataManager = param1;
         },false),new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_59):void
         {
            _communicationManager = param1;
         }),new ComponentDependency(new IIDHabboToolbar(),function(param1:IHabboToolbar):void
         {
            _toolbar = param1;
         },true,[{
            "type":"HTE_TOOLBAR_CLICK",
            "callback":onHabboToolbarEvent
         },{
            "type":"HTE_GROUP_ROOM_INFO_CLICK",
            "callback":onHabboToolbarEvent
         },{
            "type":"HTE_RESIZED",
            "callback":onHabboToolbarEvent
         }]),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_52):void
         {
            _localizationManager = param1;
         }),new ComponentDependency(new IIDHabboRoomSessionManager(),function(param1:IRoomSessionManager):void
         {
            _roomSessionManager = param1;
         },true),new ComponentDependency(new IIDHabboNavigator(),function(param1:_SafeCls_4296):void
         {
            _navigator = param1;
         },false),new ComponentDependency(new IIDHabboTracking(),function(param1:_SafeCls_4304):void
         {
            _tracking = param1;
         },false),new ComponentDependency(new IIDHabboSoundManager(),function(param1:_SafeCls_4770):void
         {
            _soundManager = param1;
         },false),new ComponentDependency(new IIDHabboFriendList(),function(param1:_SafeCls_4501):void
         {
            _friendList = param1;
         },false),new ComponentDependency(new IIDHabboFreeFlowChat(),function(param1:_SafeCls_4303):void
         {
            _freeFlowChat = param1;
         },false)]);
      }
      
      override protected function initComponent() : void
      {
         _messageEvents = new Vector.<IMessageEvent>(0);
         addMessageEvent(new _SafeCls_856(onGameStageStarting));
         addMessageEvent(new _SafeCls_818(onSanctionStatusEvent));
         addMessageEvent(new _SafeCls_1096(onGuestRoomResult));
         addMessageEvent(new _SafeCls_674(onRoomEnter));
         addMessageEvent(new _SafeCls_1097(onRoomReady));
         addMessageEvent(new _SafeCls_673(onGuideReportingStatus));
         addMessageEvent(new _SafeCls_1091(onMyCfhReportStatusMessageEvent));
         addMessageEvent(new _SafeCls_252(onCfhTopics));
         addMessageEvent(new _SafeCls_725(onUsers));
         addMessageEvent(new _SafeCls_1156(onPendingCallsForHelpDeleted));
         addMessageEvent(new _SafeCls_260(onCallForHelpDisabledNotify));
         addMessageEvent(new _SafeCls_159(onPendingCallsForHelp));
         _SafeStr_8253 = new ChatEventHandler(this);
         _SafeStr_7011 = new GuideHelpManager(this);
         _SafeStr_6563 = new CallForHelpManager(this);
         _SafeStr_7447 = new NameChangeController(this);
         _SafeStr_10150 = new InstantMessageEventHandler(this);
         _SafeStr_6931 = new TopicsFlowHelpController(this);
         _sanctionInfo = new SanctionInfo(this);
         _reportStatus = new MyReportStatus(this);
         context.addLinkEventTracker(this);
         if(getBoolean("show.sanction.info.on.login") && Math.random() < 0.2)
         {
            requestSanctionInfo(true);
         }
      }
      
      public function addMessageEvent(param1:IMessageEvent) : void
      {
         _messageEvents.push(_communicationManager.addHabboConnectionMessageEvent(param1));
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_messageEvents != null && _communicationManager != null)
         {
            for each(var _loc1_ in _messageEvents)
            {
               _communicationManager.removeHabboConnectionMessageEvent(_loc1_);
            }
         }
         if(_SafeStr_7524 != null)
         {
            _SafeStr_7524.dispose();
            _SafeStr_7524 = null;
         }
         if(_SafeStr_7521 != null)
         {
            _SafeStr_7521.dispose();
            _SafeStr_7521 = null;
         }
         if(_SafeStr_7258 != null)
         {
            _SafeStr_7258.dispose();
            _SafeStr_7258 = null;
         }
         if(_SafeStr_7447 != null)
         {
            _SafeStr_7447.dispose();
            _SafeStr_7447 = null;
         }
         if(_SafeStr_7011)
         {
            _SafeStr_7011.dispose();
            _SafeStr_7011 = null;
         }
         if(_SafeStr_6563)
         {
            _SafeStr_6563.dispose();
            _SafeStr_6563 = null;
         }
         if(_SafeStr_7012)
         {
            _SafeStr_7012.dispose();
            _SafeStr_7012 = null;
         }
         if(_SafeStr_6931)
         {
            _SafeStr_6931.dispose();
            _SafeStr_6931 = null;
         }
         if(_sanctionInfo)
         {
            _sanctionInfo.dispose();
            _sanctionInfo = null;
         }
         super.dispose();
      }
      
      public function getXmlWindow(param1:String, param2:uint = 1) : _SafeCls_5959
      {
         var _loc5_:IAsset = null;
         var _loc3_:XmlAsset = null;
         var _loc4_:_SafeCls_5959 = null;
         try
         {
            _loc5_ = assets.getAssetByName(param1 + "_xml");
            _loc3_ = XmlAsset(_loc5_);
            _loc4_ = _windowManager.buildFromXML(XML(_loc3_.content),param2);
         }
         catch(e:Error)
         {
            ErrorReportStorage.addDebugData("HabboNavigator","Failed to build window " + param1 + "_xml, " + _loc5_ + ", " + _windowManager + "!");
            throw e;
         }
         return _loc4_;
      }
      
      public function getModalXmlWindow(param1:String) : IModalDialog
      {
         var _loc4_:IAsset = null;
         var _loc2_:XmlAsset = null;
         var _loc3_:IModalDialog = null;
         try
         {
            _loc4_ = assets.getAssetByName(param1 + "_xml");
            _loc2_ = XmlAsset(_loc4_);
            _loc3_ = _windowManager.buildModalDialogFromXML(XML(_loc2_.content));
         }
         catch(e:Error)
         {
            ErrorReportStorage.addDebugData("HabboNavigator","Failed to build window " + param1 + "_xml, " + _loc4_ + ", " + _windowManager + "!");
            throw e;
         }
         return _loc3_;
      }
      
      public function trackGoogle(param1:String, param2:String, param3:int = -1) : void
      {
         if(_tracking)
         {
            _tracking.trackGoogle(param1,param2,param3);
         }
      }
      
      public function setReportMessage(param1:IMessageComposer) : void
      {
         _reportMessage = param1;
      }
      
      public function sendMessage(param1:IMessageComposer) : void
      {
         if(_communicationManager != null && param1 != null)
         {
            _communicationManager.connection.send(param1);
         }
      }
      
      public function get ownUserName() : String
      {
         return _SafeStr_7447.ownUserName;
      }
      
      public function get ownUserId() : int
      {
         return _SafeStr_7447.ownUserId;
      }
      
      public function get outsideRoom() : Boolean
      {
         return _outsideRoom;
      }
      
      public function set outsideRoom(param1:Boolean) : void
      {
         _outsideRoom = param1;
      }
      
      public function queryForPendingCallsForHelp(param1:int) : void
      {
         _SafeStr_6809 = param1;
         sendMessage(new _SafeCls_698());
      }
      
      public function queryForGuideReportingStatus(param1:int) : void
      {
         _SafeStr_7722 = param1;
         sendMessage(new _SafeCls_815());
         sendMessage(new _SafeCls_728());
      }
      
      private function onPendingCallsForHelp(param1:IMessageEvent) : void
      {
         var _loc4_:String = null;
         var _loc3_:int = 0;
         var _loc2_:_SafeCls_1511 = _SafeCls_159(param1).getParser();
         if(_loc2_.callCount == 0 || _SafeStr_6809 == 9 && _loc2_.callCount < 3)
         {
            proceedWithReporting();
         }
         else
         {
            _loc4_ = "";
            _loc3_ = 0;
            while(_loc3_ < _loc2_.callArray.length && _loc3_ < 10)
            {
               _loc4_ += _loc2_.callArray[_loc3_].message;
               if(_loc3_ < _loc2_.callArray.length - 1 && _loc3_ < 9)
               {
                  _loc4_ += "\n";
               }
               _loc3_++;
            }
            _SafeStr_6563.showPendingRequest(_loc4_);
         }
      }
      
      private function onPendingCallsForHelpDeleted(param1:IMessageEvent) : void
      {
         _SafeStr_6931.submitCallForHelp(false);
      }
      
      private function onGuideReportingStatus(param1:_SafeCls_673) : void
      {
         var _loc2_:_SafeCls_1600 = param1.getParser();
         switch(_loc2_.statusCode)
         {
            case 0:
               toggleNewHelpWindow();
               break;
            case 1:
               _SafeStr_7011.showPendingTicket(_loc2_.pendingTicket);
               break;
            default:
               _SafeStr_7011.showFeedback(_loc2_.localizationCode);
         }
      }
      
      private function proceedWithReporting() : void
      {
         switch(_SafeStr_6809 - 1)
         {
            case 0:
            case 2:
            case 3:
            case 6:
            case 7:
               _SafeStr_6563.showEmergencyHelpRequest(_SafeStr_6809);
               break;
            case 1:
               _SafeStr_7011.openReportWindow();
               break;
            case 8:
               if(_reportMessage != null)
               {
                  sendMessage(_reportMessage);
                  _reportMessage = null;
               }
         }
         _SafeStr_6809 = 0;
      }
      
      private function onCallForHelpDisabledNotify(param1:_SafeCls_260) : void
      {
         _windowManager.simpleAlert("${help.emergency.global_mute.caption}","${help.emergency.global_mute.subtitle}","${help.emergency.global_mute.message}","${help.emergency.global_mute.link}",param1.getParser().infoUrl);
      }
      
      public function get friendList() : _SafeCls_4501
      {
         return _friendList;
      }
      
      public function ignoreAndUnfriendReportedUser() : void
      {
         var _loc1_:_SafeCls_343 = null;
         if(_SafeStr_6563.reportedUserId > 0)
         {
            sendMessage(new _SafeCls_487(_SafeStr_6563.reportedUserId));
            if(_friendList.getFriend(_SafeStr_6563.reportedUserId) != null)
            {
               _loc1_ = new _SafeCls_343();
               _loc1_.addRemovedFriend(_SafeStr_6563.reportedUserId);
               sendMessage(_loc1_);
            }
         }
      }
      
      private function onUsers(param1:IMessageEvent) : void
      {
         var _loc3_:int = 0;
         var _loc4_:_SafeCls_1987 = null;
         var _loc2_:_SafeCls_1622 = _SafeCls_725(param1).getParser();
         _loc3_ = 0;
         while(_loc3_ < _loc2_.getUserCount())
         {
            _loc4_ = _loc2_.getUser(_loc3_);
            if(_loc4_.webID != ownUserId && _loc4_.userType == 1)
            {
               _userRegistry.registerUser(_loc4_.webID,_loc4_.name,_loc4_.figure);
            }
            _loc3_++;
         }
      }
      
      private function onGameStageStarting(param1:_SafeCls_856) : void
      {
         var _loc6_:HumanGameObjectData = null;
         var _loc2_:_SafeCls_1706 = param1.getParser();
         var _loc5_:Array = _loc2_.gameObjects.gameObjects;
         var _loc4_:int = _userRegistry.roomId;
         var _loc3_:String = _userRegistry.roomName;
         _userRegistry.registerRoom(-1,"SnowStorm");
         for each(var _loc7_ in _loc5_)
         {
            _loc6_ = _loc7_ as HumanGameObjectData;
            if(_loc6_ != null && _loc6_.userId != ownUserId)
            {
               _userRegistry.registerUser(_loc6_.userId,_loc6_.name,_loc6_.figure);
            }
         }
         _userRegistry.registerRoom(_loc4_,_loc3_);
      }
      
      private function onRoomReady(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1479 = _SafeCls_1097(param1).getParser();
         _userRegistry.registerRoom(_loc2_.roomId,"");
      }
      
      private function onGuestRoomResult(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1399 = _SafeCls_1096(param1).getParser();
         _userRegistry.registerRoom(_loc2_.data.flatId,_loc2_.data.roomName);
      }
      
      public function get userRegistry() : UserRegistry
      {
         return _userRegistry;
      }
      
      public function get chatRegistry() : ChatRegistry
      {
         return _chatRegistry;
      }
      
      public function get instantMessageRegistry() : InstantMessageRegistry
      {
         return _instantMessageRegistry;
      }
      
      private function onRoomEnter(param1:_SafeCls_674) : void
      {
         var _loc2_:_SafeCls_1629 = _SafeCls_674(param1).getParser();
         _SafeStr_6544 = _loc2_.guestRoomId;
      }
      
      private function onCfhTopics(param1:_SafeCls_252) : void
      {
         var _loc2_:_SafeCls_1526 = param1.getParser();
         _SafeStr_2305 = _loc2_.callForHelpCategories;
      }
      
      public function get callForHelpCategories() : Vector.<_SafeCls_2072>
      {
         return _SafeStr_2305;
      }
      
      public function get guardiansEnabled() : Boolean
      {
         return getBoolean("guardians.enabled");
      }
      
      public function get linkPattern() : String
      {
         return "help/";
      }
      
      public function get reportedUserId() : int
      {
         return _SafeStr_6563.reportedUserId;
      }
      
      public function get reportedUserName() : String
      {
         return _SafeStr_6563.reportedUserName;
      }
      
      public function get reportedRoomId() : int
      {
         return _SafeStr_6563.reportedRoomId;
      }
      
      public function get reportedExtraDataId() : String
      {
         return _SafeStr_6563.reportedExtraDataId;
      }
      
      public function get reportedRoomObjectId() : int
      {
         return _SafeStr_6563.reportedRoomObjectId;
      }
      
      public function set reportedUserId(param1:int) : void
      {
         _SafeStr_6563.reportedUserId = param1;
      }
      
      public function set reportedRoomId(param1:int) : void
      {
         _SafeStr_6563.reportedRoomId = param1;
      }
      
      public function linkReceived(param1:String) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc4_:String = null;
         if(param1 == "help/tour")
         {
            requestGuide();
         }
         if(param1.indexOf("help/report/room/") == 0)
         {
            _loc2_ = param1.split("/");
            if(_loc2_.length >= 5)
            {
               _loc3_ = parseInt(_loc2_[3]);
               _loc4_ = unescape(_loc2_.splice(4).join("/"));
               reportRoom(_loc3_,_loc4_,"");
            }
         }
      }
      
      private function onHabboToolbarEvent(param1:HabboToolbarEvent) : void
      {
         if(_SafeStr_7258 != null)
         {
            _SafeStr_7258.onHabboToolbarEvent(param1);
         }
         if(_SafeStr_7011 != null)
         {
            _SafeStr_7011.onHabboToolbarEvent(param1);
         }
      }
      
      public function get callForHelpManager() : CallForHelpManager
      {
         return _SafeStr_6563;
      }
      
      public function toggleNewHelpWindow() : void
      {
         _SafeStr_6931.toggleWindow();
      }
      
      public function requestSanctionInfo(param1:Boolean) : void
      {
         sendMessage(new _SafeCls_391(param1));
      }
      
      public function requestReportsStatus() : void
      {
         sendMessage(new _SafeCls_1117());
      }
      
      private function onSanctionStatusEvent(param1:_SafeCls_818) : void
      {
         _sanctionInfo.openWindow(param1);
      }
      
      private function onMyCfhReportStatusMessageEvent(param1:_SafeCls_1091) : void
      {
         _reportStatus.openWindow(param1);
      }
      
      public function openCfhFaq() : void
      {
         var _loc1_:String = context.configuration.getProperty("cfh.faq.url");
         if(!StringUtil.isEmpty(_loc1_))
         {
            navigateToURL(new URLRequest(_loc1_));
         }
      }
      
      public function get guideHelpManager() : GuideHelpManager
      {
         return _SafeStr_7011;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_65 = "_-g1t"
 * @identifier _SafeCls_159 = "_-A28"
 * @identifier _SafeCls_252 = "_-a5"
 * @identifier _SafeCls_260 = "_-K2S"
 * @identifier _SafeCls_343 = "_-8"
 * @identifier _SafeCls_391 = "_-O1G"
 * @identifier _SafeCls_487 = "_-D29"
 * @identifier _SafeCls_673 = "_-ag"
 * @identifier _SafeCls_674 = "_-f1e"
 * @identifier _SafeCls_698 = "_-XD"
 * @identifier _SafeCls_725 = "_-91A"
 * @identifier _SafeCls_728 = "_-92m"
 * @identifier _SafeCls_815 = "_-l1A"
 * @identifier _SafeCls_818 = "_-f"
 * @identifier _SafeCls_856 = "_-VG"
 * @identifier _SafeCls_1091 = "_-gM"
 * @identifier _SafeCls_1096 = "_-I1A"
 * @identifier _SafeCls_1097 = "_-Y13"
 * @identifier _SafeCls_1117 = "_-t1"
 * @identifier _SafeCls_1156 = "_-Fi"
 * @identifier _SafeCls_1399 = "_-V1r"
 * @identifier _SafeCls_1479 = "_-U18"
 * @identifier _SafeCls_1511 = "_-l1e"
 * @identifier _SafeCls_1526 = "_-81e"
 * @identifier _SafeCls_1600 = "_-az"
 * @identifier _SafeCls_1622 = "_-rZ"
 * @identifier _SafeCls_1629 = "_-113"
 * @identifier _SafeCls_1706 = "_-Fb"
 * @identifier _SafeCls_1987 = "_-h1O"
 * @identifier _SafeCls_2072 = "_-fv"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4296 = "_-I2g"
 * @identifier _SafeCls_4303 = "_-K2G"
 * @identifier _SafeCls_4304 = "_-SA"
 * @identifier _SafeCls_4501 = "_-b1J"
 * @identifier _SafeCls_4770 = "_-51W"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafePkg_160 = "_-Ry"
 * @identifier _SafePkg_166 = "_-71J"
 * @identifier _SafePkg_172 = "_-l18"
 * @identifier _SafePkg_174 = "_-y1E"
 * @identifier _SafePkg_199 = "_-k1T"
 * @identifier _SafePkg_243 = "_-32"
 * @identifier _SafePkg_253 = "_-92W"
 * @identifier _SafePkg_316 = "_-Nk"
 * @identifier _SafePkg_374 = "_-xz"
 * @identifier _SafePkg_459 = "_-k2"
 * @identifier _SafePkg_1340 = "_-a0"
 * @identifier _SafePkg_1361 = "_-sB"
 * @identifier _SafePkg_1407 = "_-W15"
 * @identifier _SafePkg_1424 = "_-t1y"
 * @identifier _SafePkg_1436 = "_-D2E"
 * @identifier _SafePkg_2106 = "_-B8"
 * @identifier _SafeStr_2305 = "_-Ze"
 * @identifier _SafeStr_6544 = "_-F7"
 * @identifier _SafeStr_6563 = "_-H10"
 * @identifier _SafeStr_6809 = "_-v1Y"
 * @identifier _SafeStr_6931 = "_-8S"
 * @identifier _SafeStr_7011 = "_-51c"
 * @identifier _SafeStr_7012 = "_-UD"
 * @identifier _SafeStr_7258 = "_-i1M"
 * @identifier _SafeStr_7447 = "_-v1X"
 * @identifier _SafeStr_7521 = "_-j1Y"
 * @identifier _SafeStr_7524 = "_-yB"
 * @identifier _SafeStr_7722 = "_-9p"
 * @identifier _SafeStr_8253 = "_-91M"
 * @identifier _SafeStr_10150 = "_-I1I"
 */
