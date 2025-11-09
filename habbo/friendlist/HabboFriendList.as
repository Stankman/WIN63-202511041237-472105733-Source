package com.sulake.habbo.friendlist
{
   import _SafePkg_243.*;
   import _SafePkg_220.*;
   import _SafePkg_1364._SafeCls_1548;
   import _SafePkg_164._SafeCls_723;
   import _SafePkg_164._SafeCls_192;
   import _SafePkg_1370.*;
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
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.habbo.avatar._SafeCls_4301;
   import com.sulake.habbo.avatar._SafeCls_5991;
   import com.sulake.habbo.avatar._SafeCls_4502;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.communication.messages.outgoing.quest._SafeCls_858;
   import com.sulake.habbo.friendlist.domain.*;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.messenger._SafeCls_4300;
   import com.sulake.habbo.notifications._SafeCls_4763;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.tracking._SafeCls_4304;
   import com.sulake.habbo.utils.HabboFaceFocuser;
   import com.sulake.habbo.utils.HabboWebTools;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.iid.IIDAvatarRenderManager;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboMessenger;
   import com.sulake.iid.IIDHabboNotifications;
   import com.sulake.iid.IIDHabboTracking;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDSessionDataManager;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   public class HabboFriendList extends _SafeCls_54 implements _SafeCls_4501, _SafeCls_4502, ILinkEventTracker
   {
      
      public static const AVATAR_FACE_NAME:String = "face";
      
      private var _windowManager:_SafeCls_4295;
      
      private var _communication:_SafeCls_59;
      
      private var _messenger:_SafeCls_4300;
      
      private var _localization:_SafeCls_52;
      
      private var _avatarManager:_SafeCls_4301;
      
      private var _sessionData:ISessionDataManager;
      
      private var _tracking:_SafeCls_4304;
      
      private var _SafeStr_9679:_SafeCls_5963;
      
      private var _SafeStr_7189:FriendListTabs;
      
      private var _SafeStr_6543:FriendListView;
      
      private var _openedToWebPopup:OpenedToWebPopup;
      
      private var _SafeStr_3263:int;
      
      internal var _SafeStr_3507:FriendCategories;
      
      private var _SafeStr_6680:FriendRequests;
      
      private var _avatarSearchResults:AvatarSearchResults;
      
      private var _notifications:_SafeCls_4763;
      
      private var _SafeStr_7467:Timer;
      
      private var _SafeStr_9645:int;
      
      private var _SafeStr_9689:Boolean = false;
      
      private var _lastRoomInvitationTime:int = -60000;
      
      public function HabboFriendList(param1:_SafeCls_65, param2:uint = 0, param3:_SafeCls_55 = null)
      {
         super(param1,param2,param3);
         _SafeStr_3507 = new FriendCategories(new FriendCategoriesDeps(this));
         _avatarSearchResults = new AvatarSearchResults(new AvatarSearchDeps(this));
         _SafeStr_9679 = new _SafeCls_5963();
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_59):void
         {
            _communication = param1;
         }),new ComponentDependency(new IIDHabboTracking(),function(param1:_SafeCls_4304):void
         {
            _tracking = param1;
         }),new ComponentDependency(new IIDHabboMessenger(),function(param1:_SafeCls_4300):void
         {
            _messenger = param1;
         },false),new ComponentDependency(new IIDAvatarRenderManager(),function(param1:_SafeCls_4301):void
         {
            _avatarManager = param1;
         }),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_52):void
         {
            _localization = param1;
         }),new ComponentDependency(new IIDHabboNotifications(),function(param1:_SafeCls_4763):void
         {
            _notifications = param1;
         }),new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_4295):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionData = param1;
         })]);
      }
      
      override protected function initComponent() : void
      {
         _communication.addHabboConnectionMessageEvent(new _SafeCls_723(onUserObject));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_964(onMessengerInit));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_533(onFriendsListFragment));
         context.addLinkEventTracker(this);
         send(new _SafeCls_861());
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         context.removeLinkEventTracker(this);
         if(_SafeStr_7467)
         {
            _SafeStr_7467.stop();
            _SafeStr_7467.removeEventListener("timer",sendFriendListUpdate);
            _SafeStr_7467 = null;
         }
         super.dispose();
      }
      
      public function send(param1:IMessageComposer) : void
      {
         _communication.connection.send(param1);
      }
      
      public function trackGoogle(param1:String, param2:String, param3:int = -1) : void
      {
         if(_tracking != null)
         {
            _tracking.trackGoogle(param1,param2,param3);
         }
      }
      
      public function openHabboWebPage(param1:String, param2:Dictionary, param3:int, param4:int) : void
      {
         var _loc6_:String = getProperty(param1,param2);
         try
         {
            HabboWebTools.navigateToURL(_loc6_,"habboMain");
         }
         catch(e:Error)
         {
            _SafeCls_48.log("GOT ERROR: " + e);
         }
         if(_openedToWebPopup == null)
         {
            _openedToWebPopup = new OpenedToWebPopup(this);
         }
         _openedToWebPopup.show(param3,param4);
      }
      
      public function getText(param1:String) : String
      {
         return _localization.getLocalization(param1);
      }
      
      public function registerParameter(param1:String, param2:String, param3:String) : void
      {
         _localization.registerParameter(param1,param2,param3);
      }
      
      public function showLimitReachedAlert() : void
      {
         registerParameter("friendlist.listfull.text","mylimit","" + friendRequests.limit);
         registerParameter("friendlist.listfull.text","clublimit","" + friendRequests.clubLimit);
         simpleAlert("${friendlist.listfull.title}","${friendlist.listfull.text}");
      }
      
      public function showFriendRequestSentAlert(param1:String) : void
      {
         registerParameter("friendlist.friendrequestsent.text","user_name",param1);
         simpleAlert("${friendlist.friendrequestsent.title}","${friendlist.friendrequestsent.text}");
      }
      
      public function getFriend(param1:int) : _SafeCls_6034
      {
         if(_SafeStr_6543 == null)
         {
            _SafeCls_48.log("Cannot process getFriend. Friendlist not initialized.");
            return null;
         }
         return _SafeStr_3507.findFriend(param1);
      }
      
      public function canBeAskedForAFriend(param1:int) : Boolean
      {
         if(_SafeStr_6543 == null)
         {
            _SafeCls_48.log("Cannot process canBeAskedForAFriend. Friendlist not initialized.");
            return false;
         }
         return this.getFriend(param1) == null && !searchResults.isFriendRequestSent(param1) && categories.getFriendCount(false) < friendRequests.limit;
      }
      
      public function askForAFriend(param1:int, param2:String) : Boolean
      {
         if(_SafeStr_6543 == null)
         {
            _SafeCls_48.log("Cannot ask for friend. Friendlist not initialized.");
            return false;
         }
         if(searchResults.isFriendRequestSent(param1))
         {
            return true;
         }
         if(!canBeAskedForAFriend(param1))
         {
            return false;
         }
         send(new _SafeCls_1153(param2));
         searchResults.setFriendRequestSent(param1);
         send(new _SafeCls_858());
         return true;
      }
      
      public function openFriendList() : void
      {
         openFriendListWithTab(1);
      }
      
      public function openFriendRequests() : void
      {
         openFriendListWithTab(2);
      }
      
      public function openFriendSearch() : void
      {
         openFriendListWithTab(3);
         SearchView(_SafeStr_7189.findTab(3).tabView).focus();
      }
      
      public function close() : void
      {
         if(_SafeStr_6543)
         {
            _SafeStr_6543.close();
         }
      }
      
      public function alignBottomLeftTo(param1:Point) : void
      {
         if(_SafeStr_6543)
         {
            _SafeStr_6543.alignBottomLeftTo(param1);
         }
      }
      
      public function isOpen() : Boolean
      {
         if(_SafeStr_6543)
         {
            return _SafeStr_6543.isOpen();
         }
         return false;
      }
      
      public function currentTabId() : int
      {
         if(_SafeStr_6543 == null || !_SafeStr_6543.isOpen())
         {
            return 0;
         }
         return _SafeStr_9645;
      }
      
      private function openFriendListWithTab(param1:int) : void
      {
         if(_SafeStr_6543 == null)
         {
            _SafeCls_48.log("Cannot open friendlist. Friendlist not initialized.");
            return;
         }
         _SafeStr_6543.openFriendList();
         var _loc2_:FriendListTab = tabs.findTab(param1);
         if(_loc2_ != tabs.findSelectedTab())
         {
            tabs.toggleSelected(_loc2_);
            view.refresh("openFriendList");
         }
         _SafeStr_6543.mainWindow.activate();
         _SafeStr_9645 = param1;
      }
      
      public function getFriendCount(param1:Boolean, param2:Boolean) : int
      {
         if(_SafeStr_6543 == null)
         {
            _SafeCls_48.log("Cannot get friend count. Friendlist not initialized.");
            return 0;
         }
         return this._SafeStr_3507.getFriendCount(param1,param2);
      }
      
      public function getButton(param1:String, param2:String, param3:Function, param4:int = 0, param5:int = 0, param6:int = 0) : _SafeCls_6139
      {
         var _loc8_:BitmapData = getButtonImage(param2);
         var _loc7_:_SafeCls_6139 = _windowManager.createWindow(param1,"",21,0,1 | 0x10,new Rectangle(param4,param5,_loc8_.width,_loc8_.height),param3,param6) as _SafeCls_6139;
         _loc7_.bitmap = _loc8_;
         return _loc7_;
      }
      
      public function getXmlWindow(param1:String) : _SafeCls_5959
      {
         var _loc3_:IAsset = assets.getAssetByName(param1 + "_xml");
         var _loc2_:XmlAsset = XmlAsset(_loc3_);
         return _windowManager.buildFromXML(XML(_loc2_.content));
      }
      
      public function isMessagesPersisted() : Boolean
      {
         return getBoolean("friend_list.persistent_message_status.enabled");
      }
      
      public function getSmallGroupBadgeBitmap(param1:String) : BitmapData
      {
         if(_sessionData)
         {
            return _sessionData.getGroupBadgeSmallImage(param1);
         }
         return null;
      }
      
      public function getAvatarFaceBitmap(param1:String) : BitmapData
      {
         var _loc3_:Boolean = getBoolean("zoom.enabled");
         var _loc4_:_SafeCls_5991 = _avatarManager.createAvatarImage(param1,_loc3_ ? "h" : "sh",null,this);
         if(!_loc4_)
         {
            return null;
         }
         var _loc2_:BitmapData = HabboFaceFocuser.focusUserFace(_loc4_,"head",2,_loc3_ ? 0.5 : 1,20,20);
         _loc4_.dispose();
         return _loc2_;
      }
      
      public function isEmbeddedMinimailEnabled() : Boolean
      {
         var _loc1_:String = getProperty("client.minimail.embed.enabled");
         return _loc1_ == "true";
      }
      
      private function onUserObject(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1548 = (param1 as _SafeCls_723).getParser();
         _SafeStr_3263 = _loc2_.id;
      }
      
      private function onFriendsListFragment(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1827 = (param1 as _SafeCls_533).getParser();
         for each(var _loc3_ in _loc2_.friendFragment)
         {
            _SafeStr_3507.addFriend(new Friend(_loc3_));
         }
         if(_loc2_.fragmentNo == _loc2_.totalFragments - 1)
         {
            _SafeStr_3507.sort();
            _SafeStr_9689 = true;
            _SafeStr_3507.findCategory(-1).setOpen(_SafeStr_3507.getFriendCount(true,false) == 0);
         }
      }
      
      private function onMessengerInit(param1:IMessageEvent) : void
      {
         _SafeStr_6543 = new FriendListView(this);
         var _loc2_:_SafeCls_1915 = (param1 as _SafeCls_964).getParser();
         _SafeStr_6680 = new FriendRequests(new FriendRequestsDeps(this),_loc2_.userFriendLimit,_loc2_.extendedFriendLimit);
         _SafeStr_3507.addCategory(new FriendCategory(0,getText("friendlist.friends")));
         _SafeStr_3507.addCategory(new FriendCategory(-1,getText("friendlist.friends.offlinecaption")));
         _SafeStr_7189 = new FriendListTabs(new FriendListTabsDeps(this));
         if(!_SafeStr_7467)
         {
            _SafeStr_7467 = new Timer(1000000);
            _SafeStr_7467.addEventListener("timer",sendFriendListUpdate);
            _SafeStr_7467.start();
         }
         getFriendRequests();
         registerListeners();
         _SafeCls_48.log("FRIENDLIST INITIALIZED SUCCESSFULLY");
      }
      
      public function trackFriendListEvent(param1:String) : void
      {
         events.dispatchEvent(new Event(param1));
      }
      
      private function getSortedFriends(param1:Array) : Array
      {
         var _loc3_:Array = [];
         var _loc6_:Dictionary = new Dictionary();
         for each(var _loc5_ in param1)
         {
            _loc3_.push(_loc5_.name.toLowerCase());
            _loc6_[_loc5_.name.toLowerCase()] = _loc5_;
         }
         _loc3_.sort();
         var _loc2_:Array = [];
         for each(var _loc4_ in _loc3_)
         {
            _loc2_.push(_loc6_[_loc4_]);
         }
         return _loc2_;
      }
      
      private function registerListeners() : void
      {
         _communication.addHabboConnectionMessageEvent(new _SafeCls_574(onFriendListUpdate));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_192(onUserRights));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_219(onFollowFriendFailed));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_1291(onRoomInviteError));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_1074(onFriendRequests));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_735(onMessengerError));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_302(onAcceptFriendResult));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_340(onHabboSearchResult));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_339(onNewFriendRequest));
      }
      
      private function getFriendRequests() : void
      {
         _SafeCls_48.log("Sending friend requests request");
         send(new _SafeCls_491());
      }
      
      protected function sendFriendListUpdate(param1:Event) : void
      {
         _SafeCls_48.log("Sending update request");
         send(new _SafeCls_434());
      }
      
      private function onFriendRequests(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1369 = (param1 as _SafeCls_1074).getParser();
         _SafeStr_6680.clearAndUpdateView(false);
         for each(var _loc3_ in _loc2_.reqs)
         {
            _SafeStr_6680.addRequest(new FriendRequest(_loc3_));
         }
         if(_loc2_.reqs.length > 0)
         {
            _SafeStr_7189.findTab(2).setNewMessageArrived(true);
         }
         _SafeStr_6543.refresh("friendRequests");
      }
      
      private function onNewFriendRequest(param1:IMessageEvent) : void
      {
         _SafeCls_48.log("Received new friend request");
         var _loc2_:_SafeCls_1604 = (param1 as _SafeCls_339).getParser();
         var _loc4_:FriendRequest = new FriendRequest(_loc2_.req);
         _SafeStr_6680.addRequestAndUpdateView(_loc4_);
         var _loc3_:FriendListTab = _SafeStr_7189.findTab(2);
         _loc3_.setNewMessageArrived(true);
         _SafeStr_6543.refresh("newFriendRequest");
      }
      
      private function onAcceptFriendResult(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1635 = (param1 as _SafeCls_302).getParser();
         for each(var _loc3_ in _loc2_.failures)
         {
            friendRequests.acceptFailed(_loc3_.senderId);
            showAlertView(_loc3_.errorCode);
         }
      }
      
      private function onHabboSearchResult(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1576 = (param1 as _SafeCls_340).getParser();
         _avatarSearchResults.searchReceived(_loc2_.friends,_loc2_.others);
         _SafeStr_6543.refresh("search");
      }
      
      private function onMessengerError(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1527 = (param1 as _SafeCls_735).getParser();
         showAlertView(_loc2_.errorCode,_loc2_.clientMessageId);
      }
      
      private function showAlertView(param1:int, param2:int = 0) : void
      {
         var _loc3_:String = "";
         switch(param1 - 1)
         {
            case 0:
               _loc3_ = "${friendlist.error.friendlistownlimit}";
               break;
            case 1:
               _loc3_ = "${friendlist.error.friendlistlimitofrequester}";
               break;
            case 2:
               _loc3_ = "${friendlist.error.friend_requests_disabled}";
               break;
            case 3:
               _loc3_ = "${friendlist.error.requestnotfound}";
               break;
            default:
               _loc3_ = "Received messenger error: msg: " + param2 + ", errorCode: " + param1;
         }
         simpleAlert("${friendlist.alert.title}",_loc3_);
      }
      
      private function onRoomInviteError(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1744 = (param1 as _SafeCls_1291).getParser();
         var _loc3_:String = "Received room invite error: errorCode: " + _loc2_.errorCode + ", recipients: " + Util.arrayToString(_loc2_.failedRecipients);
         simpleAlert("${friendlist.alert.title}",_loc3_);
      }
      
      private function onFriendListUpdate(param1:IMessageEvent) : void
      {
         _SafeStr_3507.onFriendListUpdate(param1);
         _SafeStr_6543.refresh("friendListUpdate");
      }
      
      private function onFollowFriendFailed(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1473 = (param1 as _SafeCls_219).getParser();
         var _loc3_:String = getFollowFriendErrorText(_loc2_.errorCode);
         _SafeCls_48.log("Received follow friend failed: " + _loc2_.errorCode + ", " + _loc3_);
         simpleAlert("${friendlist.alert.title}",_loc3_);
      }
      
      public function simpleAlert(param1:String, param2:String) : void
      {
         windowManager.simpleAlert(param1,null,param2);
      }
      
      private function getFollowFriendErrorText(param1:int) : String
      {
         if(param1 == 0)
         {
            return "${friendlist.followerror.notfriend}";
         }
         if(param1 == 1)
         {
            return "${friendlist.followerror.offline}";
         }
         if(param1 == 2)
         {
            return "${friendlist.followerror.hotelview}";
         }
         if(param1 == 3)
         {
            return "${friendlist.followerror.prevented}";
         }
         return "Unknown follow friend error " + param1;
      }
      
      public function refreshText(param1:_SafeCls_5986, param2:String, param3:Boolean, param4:String) : void
      {
         var _loc5_:_SafeCls_5959 = param1.getChildByName(param2);
         if(!param3)
         {
            _loc5_.visible = false;
         }
         else
         {
            _loc5_.visible = true;
            _loc5_.caption = param4;
         }
      }
      
      public function refreshButton(param1:_SafeCls_5986, param2:String, param3:Boolean, param4:Function, param5:int) : void
      {
         var _loc6_:_SafeCls_5959 = param1.findChildByName(param2) as _SafeCls_5959;
         if(!param3)
         {
            _loc6_.visible = false;
         }
         else
         {
            prepareButton(_loc6_,param2,param4,param5);
            _loc6_.visible = true;
         }
      }
      
      public function refreshRelationshipRegion(param1:_SafeCls_5986, param2:String, param3:int, param4:Function, param5:int) : void
      {
         var _loc6_:IRegionWindow = IRegionWindow(param1.findChildByName(param2));
         var _loc7_:IStaticBitmapWrapperWindow = IStaticBitmapWrapperWindow(_loc6_.findChildByTag("bitmap"));
         var _loc8_:String = "relationship_status_none";
         switch(param3 - 1)
         {
            case 0:
               _loc8_ = "relationship_status_heart";
               break;
            case 1:
               _loc8_ = "relationship_status_smile";
               break;
            case 2:
               _loc8_ = "relationship_status_bobba";
         }
         _loc7_.assetUri = _loc8_;
         _loc7_.visible = true;
         _loc6_.id = param5;
         _loc6_.procedure = param4;
         _loc6_.visible = param5 > 0 && getBoolean("relationship.status.enabled");
      }
      
      public function refreshIcon(param1:_SafeCls_5986, param2:String, param3:Boolean, param4:Function, param5:int) : void
      {
         var _loc6_:_SafeCls_5959 = param1.findChildByName(param2);
         if(!param3)
         {
            _loc6_.visible = false;
         }
         else
         {
            _loc6_.id = param5;
            _loc6_.procedure = param4;
            _loc6_.visible = true;
         }
      }
      
      private function prepareButton(param1:_SafeCls_5959, param2:String, param3:Function, param4:int) : void
      {
         var _loc5_:_SafeCls_6139 = null;
         param1.id = param4;
         if(param1 is _SafeCls_6139)
         {
            _loc5_ = param1 as _SafeCls_6139;
         }
         else
         {
            _loc5_ = _SafeCls_5986(param1).findChildByTag("bitmap") as _SafeCls_6139;
         }
         if(_loc5_.bitmap != null)
         {
            return;
         }
         _loc5_.bitmap = getButtonImage(param2);
         _loc5_.width = _loc5_.bitmap.width;
         _loc5_.height = _loc5_.bitmap.height;
         param1.procedure = param3;
      }
      
      public function getButtonImage(param1:String) : BitmapData
      {
         var _loc4_:BitmapData = null;
         var _loc5_:IAsset = assets.getAssetByName(param1 + "_png");
         var _loc3_:BitmapDataAsset = _loc5_ as BitmapDataAsset;
         _SafeCls_48.log("GETTING ASSET: " + param1);
         var _loc2_:BitmapData = _loc3_.content as BitmapData;
         _SafeCls_48.log("GOT ASSET: " + _loc5_ + ", " + _loc2_);
         _loc4_ = new BitmapData(_loc2_.width,_loc2_.height,true,0);
         _loc4_.draw(_loc2_);
         return _loc4_;
      }
      
      public function get lastRoomInvitationTime() : *
      {
         return _lastRoomInvitationTime;
      }
      
      public function resetLastRoomInvitationTime() : void
      {
         _lastRoomInvitationTime = getTimer();
      }
      
      public function get hasfriendsListInitialized() : Boolean
      {
         return _SafeStr_9689;
      }
      
      public function get windowManager() : _SafeCls_4295
      {
         return _windowManager;
      }
      
      public function get categories() : FriendCategories
      {
         return _SafeStr_3507;
      }
      
      public function get friendRequests() : FriendRequests
      {
         return _SafeStr_6680;
      }
      
      public function get searchResults() : AvatarSearchResults
      {
         return _avatarSearchResults;
      }
      
      public function get view() : FriendListView
      {
         return _SafeStr_6543;
      }
      
      public function get tabs() : FriendListTabs
      {
         return _SafeStr_7189;
      }
      
      public function get laf() : _SafeCls_5963
      {
         return _SafeStr_9679;
      }
      
      public function get messenger() : _SafeCls_4300
      {
         return _messenger;
      }
      
      public function get localization() : _SafeCls_52
      {
         return _localization;
      }
      
      public function get avatarId() : int
      {
         return _SafeStr_3263;
      }
      
      public function get notifications() : _SafeCls_4763
      {
         return _notifications;
      }
      
      public function get tracking() : _SafeCls_4304
      {
         return _tracking;
      }
      
      public function get mainWindow() : _SafeCls_5986
      {
         if(_SafeStr_6543 == null)
         {
            return null;
         }
         return _SafeStr_6543.mainWindow;
      }
      
      public function getFriendNames() : Array
      {
         if(_SafeStr_3507 == null)
         {
            return [];
         }
         return _SafeStr_3507.getFriendNames();
      }
      
      public function acceptFriendRequest(param1:int) : void
      {
         if(!_SafeStr_7189)
         {
            return;
         }
         var _loc3_:FriendListTab = _SafeStr_7189.findTab(2);
         if(!_loc3_)
         {
            return;
         }
         var _loc2_:_SafeCls_5962 = _loc3_.tabView as _SafeCls_5962;
         if(!_loc2_)
         {
            return;
         }
         _loc2_.acceptRequest(param1);
      }
      
      public function acceptAllFriendRequests() : void
      {
         var _loc2_:FriendListTab = _SafeStr_7189.findTab(2);
         if(!_loc2_)
         {
            return;
         }
         var _loc1_:_SafeCls_5962 = _loc2_.tabView as _SafeCls_5962;
         if(!_loc1_)
         {
            return;
         }
         _loc1_.acceptAllRequests();
      }
      
      public function declineFriendRequest(param1:int) : void
      {
         var _loc3_:FriendListTab = _SafeStr_7189.findTab(2);
         if(!_loc3_)
         {
            return;
         }
         var _loc2_:_SafeCls_5962 = _loc3_.tabView as _SafeCls_5962;
         if(!_loc2_)
         {
            return;
         }
         _loc2_.declineRequest(param1);
      }
      
      public function declineAllFriendRequests() : void
      {
         var _loc2_:FriendListTab = _SafeStr_7189.findTab(2);
         if(!_loc2_)
         {
            return;
         }
         var _loc1_:_SafeCls_5962 = _loc2_.tabView as _SafeCls_5962;
         if(!_loc1_)
         {
            return;
         }
         _loc1_.declineAllRequests();
      }
      
      public function setRelationshipStatus(param1:int, param2:int) : void
      {
         send(new _SafeCls_1286(param1,param2));
      }
      
      public function getRelationshipStatus(param1:int) : int
      {
         var _loc2_:Friend = _SafeStr_3507.findFriend(param1);
         if(_loc2_)
         {
            return _loc2_.relationshipStatus;
         }
         return 0;
      }
      
      private function onUserRights(param1:IMessageEvent) : void
      {
         if(!_sessionData || !_SafeStr_6680)
         {
            return;
         }
         var _loc2_:int = 0;
         if(_sessionData.hasVip)
         {
            _loc2_ = _SafeStr_6680.clubLimit;
         }
         else if(_sessionData.hasClub)
         {
            _loc2_ = _SafeStr_6680.clubLimit;
         }
         if(_loc2_ > _SafeStr_6680.limit)
         {
            _SafeStr_6680.limit = _loc2_;
         }
      }
      
      public function avatarImageReady(param1:String) : void
      {
         var _loc6_:_SafeCls_5986 = null;
         var _loc5_:_SafeCls_6139 = null;
         var _loc3_:BitmapData = null;
         if(disposed || _SafeStr_3507 == null)
         {
            return;
         }
         var _loc2_:Dictionary = _SafeStr_3507.getAllFriends();
         if(_loc2_ == null)
         {
            return;
         }
         for each(var _loc4_ in _loc2_)
         {
            if(_loc4_ != null && !_loc4_.disposed && _loc4_.figure == param1)
            {
               if(_loc4_.isGroupFriend())
               {
                  _loc4_.face = getSmallGroupBadgeBitmap(_loc4_.figure);
               }
               else
               {
                  _loc4_.face = getAvatarFaceBitmap(_loc4_.figure);
               }
               if(_loc4_.face != null)
               {
                  _loc6_ = _loc4_.view;
                  if(_loc6_ != null)
                  {
                     _loc5_ = _loc6_.getChildByName("face") as _SafeCls_6139;
                     if(_loc5_ != null && !_loc5_.disposed)
                     {
                        _loc3_ = _loc5_.bitmap;
                        if(_loc3_ != null)
                        {
                           _loc3_.fillRect(_loc3_.rect,0);
                           _loc3_.copyPixels(_loc4_.face,_loc4_.face.rect,new Point(0,0),null,null,true);
                        }
                        _loc5_.invalidate();
                     }
                  }
               }
            }
         }
      }
      
      public function get linkPattern() : String
      {
         return "friendlist/";
      }
      
      public function linkReceived(param1:String) : void
      {
         var _loc2_:Array = param1.split("/");
         if(_loc2_.length < 2)
         {
            return;
         }
         switch(_loc2_[1])
         {
            case "open":
               openFriendList();
               break;
            case "openchat":
               if(_loc2_.length < 3 || _messenger == null)
               {
                  return;
               }
               var _loc3_:Array = _loc2_[2].split(":");
               if(null.length < 2)
               {
                  return;
               }
               if(int(null[0]) == _SafeStr_3263)
               {
                  var _loc4_:int = int(null[1]);
               }
               else
               {
                  _loc4_ = int(null[0]);
               }
               break;
            default:
               _SafeCls_48.log("FriendList unknown link-type received: " + _loc2_[1]);
         }
      }
      
      public function get avatarManager() : _SafeCls_4301
      {
         return _avatarManager;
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
 * @identifier _SafeCls_192 = "_-b16"
 * @identifier _SafeCls_219 = "_-rw"
 * @identifier _SafeCls_302 = "_-11h"
 * @identifier _SafeCls_339 = "_-11u"
 * @identifier _SafeCls_340 = "_-9e"
 * @identifier _SafeCls_434 = "_-71L"
 * @identifier _SafeCls_491 = "_-kz"
 * @identifier _SafeCls_533 = "_-L16"
 * @identifier _SafeCls_574 = "_-Xg"
 * @identifier _SafeCls_723 = "_-51O"
 * @identifier _SafeCls_735 = "_-Ev"
 * @identifier _SafeCls_858 = "_-31j"
 * @identifier _SafeCls_861 = "_-k1x"
 * @identifier _SafeCls_964 = "_-l1Y"
 * @identifier _SafeCls_1074 = "_-y1s"
 * @identifier _SafeCls_1153 = "_-CP"
 * @identifier _SafeCls_1286 = "_-321"
 * @identifier _SafeCls_1291 = "_-Ir"
 * @identifier _SafeCls_1369 = "_-u8"
 * @identifier _SafeCls_1473 = "_-B1K"
 * @identifier _SafeCls_1527 = "_-D1Z"
 * @identifier _SafeCls_1548 = "_-K2F"
 * @identifier _SafeCls_1576 = "_-AQ"
 * @identifier _SafeCls_1604 = "_-fo"
 * @identifier _SafeCls_1635 = "_-v1p"
 * @identifier _SafeCls_1744 = "_-H2r"
 * @identifier _SafeCls_1827 = "_-D1e"
 * @identifier _SafeCls_1915 = "_-F2B"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4300 = "_-d1Z"
 * @identifier _SafeCls_4301 = "_-82z"
 * @identifier _SafeCls_4304 = "_-SA"
 * @identifier _SafeCls_4501 = "_-b1J"
 * @identifier _SafeCls_4502 = "_-MO"
 * @identifier _SafeCls_4763 = "_-N21"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5962 = "_-Xl"
 * @identifier _SafeCls_5963 = "_-c1o"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5991 = "_-Ag"
 * @identifier _SafeCls_6034 = "_-Qk"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafePkg_164 = "_-M1b"
 * @identifier _SafePkg_220 = "_-9Z"
 * @identifier _SafePkg_243 = "_-32"
 * @identifier _SafePkg_1364 = "_-K1A"
 * @identifier _SafePkg_1370 = "_-a1e"
 * @identifier _SafeStr_3263 = "_-82r"
 * @identifier _SafeStr_3507 = "_-S1m"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_6680 = "_-620"
 * @identifier _SafeStr_7189 = "_-Yz"
 * @identifier _SafeStr_7467 = "_-T1O"
 * @identifier _SafeStr_9645 = "_-411"
 * @identifier _SafeStr_9679 = "_-H2S"
 * @identifier _SafeStr_9689 = "_-e0"
 */
