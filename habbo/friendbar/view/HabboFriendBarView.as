package com.sulake.habbo.friendbar.view
{
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_5964;
   import com.sulake.habbo.avatar._SafeCls_5991;
   import com.sulake.habbo.avatar._SafeCls_4502;
   import com.sulake.habbo.friendbar.data.FriendRequest;
   import com.sulake.habbo.friendbar.data._SafeCls_6274;
   import com.sulake.habbo.friendbar.data._SafeCls_5987;
   import com.sulake.habbo.friendbar.events.ActiveConversationsCountEvent;
   import com.sulake.habbo.friendbar.events.FindFriendsNotificationEvent;
   import com.sulake.habbo.friendbar.events.FriendBarResizeEvent;
   import com.sulake.habbo.friendbar.events.FriendRequestUpdateEvent;
   import com.sulake.habbo.friendbar.events.NewMessageEvent;
   import com.sulake.habbo.friendbar.events.NotificationEvent;
   import com.sulake.habbo.friendbar.view.tabs.FriendEntityTab;
   import com.sulake.habbo.friendbar.view.tabs.FriendRequestTab;
   import com.sulake.habbo.friendbar.view.tabs.FriendRequestsTab;
   import com.sulake.habbo.friendbar.view.tabs.ITab;
   import com.sulake.habbo.friendbar.view.tabs.NewFriendEntityTab;
   import com.sulake.habbo.friendbar.view.tabs.NewFriendRequestTab;
   import com.sulake.habbo.friendbar.view.tabs.Tab;
   import com.sulake.habbo.friendbar.view.tabs._SafeCls_6239;
   import com.sulake.habbo.friendbar.view.tabs._SafeCls_6232;
   import com.sulake.habbo.friendbar.view.tabs.tokens.Token;
   import com.sulake.habbo.friendbar.view.utils.FriendListIcon;
   import com.sulake.habbo.friendbar.view.utils.MessengerIcon;
   import com.sulake.habbo.friendbar.view.utils.TextCropper;
   import com.sulake.habbo.friendlist._SafeCls_4501;
   import com.sulake.habbo.game._SafeCls_4299;
   import com.sulake.habbo.session.events.SessionDataPreferencesEvent;
   import com.sulake.habbo.toolbar.IHabboToolbar;
   import com.sulake.iid.IIDHabboFriendBarData;
   import com.sulake.iid.IIDHabboFriendList;
   import com.sulake.iid.IIDHabboGameManager;
   import com.sulake.iid.IIDHabboToolbar;
   import com.sulake.room.utils.RoomEnterEffect;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.geom.Rectangle;
   import flash.utils.Timer;
   
   public class HabboFriendBarView extends AbstractView implements _SafeCls_6047, _SafeCls_4502, ILinkEventTracker
   {
      
      private static const TAB_WIDTH:int = 127;
      
      private static const _SafeStr_10429:int = 1;
      
      private static const USE_TOGGLE_WINDOW:Boolean = false;
      
      private static const _SafeStr_10305:int = 3;
      
      private static const MAIN_WINDOW_RESOURCE:String = "new_bar_xml";
      
      private static const TOGGLE_WINDOW_RESOURCE:String = "toggle_xml";
      
      private static const BORDER:String = "border";
      
      private static const LIST:String = "list";
      
      private static const HEADER:String = "header";
      
      private static const CANVAS:String = "canvas";
      
      private static const PIECES:String = "pieces";
      
      private static const TOOLS:String = "friendtools";
      
      private static const _SafeStr_10725:String = "collapse_left";
      
      private static const BUTTON_COLLAPSE_RIGHT:String = "collapse_right";
      
      private static const _SafeStr_10406:String = "button_left";
      
      private static const _SafeStr_10658:String = "button_right";
      
      private static const BUTTON_LEFT_PAGE:String = "button_left_page";
      
      private static const BUTTON_RIGHT_PAGE:String = "button_right_page";
      
      private static const _SafeStr_10686:String = "button_left_end";
      
      private static const _SafeStr_10402:String = "button_right_end";
      
      private static const _SafeStr_10523:String = "button_close";
      
      private static const _SafeStr_10919:String = "button_open";
      
      private static const LINK_FRIEND_LIST:String = "link_friendlist";
      
      private static const ICON_FIND_FRIENDS:String = "icon_find_friends";
      
      private static const ICON_ALL_FRIENDS:String = "icon_all_friends";
      
      private static const COLLAPSED_MARGIN:int = 150;
      
      private static const NEW_BAR_BOTTOM_OFFSET:int = 1;
      
      private static const NEW_BAR_RIGHT_MARGIN:int = 16;
      
      private var _friendBarData:_SafeCls_5987;
      
      private var _gameManager:_SafeCls_4299;
      
      private var _friendList:_SafeCls_4501;
      
      private var _toolbar:IHabboToolbar;
      
      private var _SafeStr_6561:_SafeCls_5986;
      
      private var _SafeStr_6942:_SafeCls_5986;
      
      private var _SafeStr_6823:_SafeCls_5986;
      
      private var _SafeStr_6600:Vector.<ITab>;
      
      private var _SafeStr_6920:ITab;
      
      private var _SafeStr_7299:int = -1;
      
      private var _SafeStr_2743:int = 0;
      
      private var _SafeStr_8679:TextCropper;
      
      private var _SafeStr_7917:FriendListIcon;
      
      private var _SafeStr_8548:MessengerIcon;
      
      private var _SafeStr_6872:_SafeCls_5986;
      
      private var _SafeStr_10104:_SafeCls_6239;
      
      private var _SafeStr_9333:Boolean = true;
      
      private var _SafeStr_7069:Timer;
      
      private var _SafeStr_7285:Boolean = false;
      
      private var _SafeStr_8477:IRegionWindow;
      
      private var _SafeStr_8659:IRegionWindow;
      
      private var _SafeStr_9683:Boolean = false;
      
      private var _SafeStr_8371:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_6799:Timer;
      
      private var _notifyMessengerOnStartup:Boolean = false;
      
      public function HabboFriendBarView(param1:_SafeCls_65, param2:uint, param3:_SafeCls_55)
      {
         super(param1,param2,param3);
         _SafeStr_8679 = new TextCropper();
         _SafeStr_6600 = new Vector.<ITab>();
         _SafeStr_6600 = new Vector.<ITab>();
      }
      
      public function setMessengerIconNotify(param1:Boolean) : void
      {
         if(_SafeStr_8548)
         {
            _SafeStr_8548.notify(param1);
         }
         if(_SafeStr_6872)
         {
            notifyMessenger(param1);
         }
      }
      
      public function get friendBarWidth() : int
      {
         return _SafeStr_6561 == null ? 0 : (_SafeStr_7285 ? 150 : int(_SafeStr_6561.width));
      }
      
      public function setFriendListIconNotify(param1:Boolean) : void
      {
         if(_SafeStr_7917)
         {
            _SafeStr_7917.notify(param1);
         }
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboFriendList(),function(param1:_SafeCls_4501):void
         {
            _friendList = param1;
         }),new ComponentDependency(new IIDHabboFriendBarData(),function(param1:_SafeCls_5987):void
         {
            _friendBarData = param1;
         }),new ComponentDependency(new IIDHabboToolbar(),function(param1:IHabboToolbar):void
         {
            _toolbar = param1;
         }),new ComponentDependency(new IIDHabboGameManager(),function(param1:_SafeCls_4299):void
         {
            _gameManager = param1;
         })]);
      }
      
      override public function dispose() : void
      {
         if(!disposed)
         {
            if(_SafeStr_6799 != null)
            {
               _SafeStr_6799.removeEventListener("timer",onTimerEvent);
               _SafeStr_6799.stop();
               _SafeStr_6799 = null;
            }
            if(_SafeStr_7069)
            {
               _SafeStr_7069.removeEventListener("timerComplete",onRemoveDimmer);
               _SafeStr_7069 = null;
            }
            if(_SafeStr_8548)
            {
               _SafeStr_8548.dispose();
               _SafeStr_8548 = null;
            }
            if(_SafeStr_7917)
            {
               _SafeStr_7917.dispose();
               _SafeStr_7917 = null;
            }
            if(_SafeStr_6823)
            {
               _SafeStr_6823.dispose();
               _SafeStr_6823 = null;
            }
            if(_SafeStr_6561)
            {
               _SafeStr_6561.dispose();
               _SafeStr_6561 = null;
            }
            if(_SafeStr_6942)
            {
               _SafeStr_6942.dispose();
               _SafeStr_6942 = null;
            }
            while(_SafeStr_6600.length > 0)
            {
               ITab(_SafeStr_6600.pop()).dispose();
            }
            while(_SafeStr_6600.length > 0)
            {
               ITab(_SafeStr_6600.pop()).dispose();
            }
            if(_friendBarData != null && !_friendBarData.disposed && _friendBarData.events != null)
            {
               _friendBarData.events.removeEventListener("FBE_UPDATED",onRefreshView);
               _friendBarData.events.removeEventListener("FIND_FRIENDS_RESULT",onFindFriendsNotification);
               _friendBarData.events.removeEventListener("FBE_REQUESTS",onFriendRequestUpdate);
               _friendBarData.events.removeEventListener("FBE_MESSAGE",onNewInstantMessage);
               _friendBarData.events.removeEventListener("FBE_NOTIFICATION_EVENT",onFriendNotification);
               _friendBarData.events.removeEventListener("AMC_EVENT",onRefreshMessengerConversations);
            }
            if(_sessionDataManager)
            {
               _sessionDataManager.events.removeEventListener("APUE_UPDATED",onSessionDataPreferences);
            }
            if(_windowManager != null && !_windowManager.disposed)
            {
               _windowManager.getWindowContext(1).getDesktopWindow().removeEventListener("WE_RESIZED",onDesktopResized);
            }
            _SafeStr_8679.dispose();
            _SafeStr_8679 = null;
            super.dispose();
         }
      }
      
      override protected function initComponent() : void
      {
         context.addLinkEventTracker(this);
         _friendBarData.events.addEventListener("FBE_UPDATED",onRefreshView);
         _friendBarData.events.addEventListener("FIND_FRIENDS_RESULT",onFindFriendsNotification);
         _friendBarData.events.addEventListener("FBE_REQUESTS",onFriendRequestUpdate);
         _friendBarData.events.addEventListener("FBE_MESSAGE",onNewInstantMessage);
         _friendBarData.events.addEventListener("FBE_NOTIFICATION_EVENT",onFriendNotification);
         _friendBarData.events.addEventListener("AMC_EVENT",onRefreshMessengerConversations);
         _sessionDataManager.events.addEventListener("APUE_UPDATED",onSessionDataPreferences);
      }
      
      public function set visible(param1:Boolean) : void
      {
         if(_SafeStr_6561)
         {
            _SafeStr_6561.visible = param1;
            _SafeStr_6561.activate();
         }
         if(_SafeStr_6823)
         {
            _SafeStr_6823.visible = !param1;
            if(_SafeStr_6561)
            {
               _SafeStr_6823.x = _SafeStr_6561.x;
               _SafeStr_6823.y = _SafeStr_6561.y;
               _SafeStr_6823.activate();
            }
         }
      }
      
      private function addDimmerToFriendBar() : void
      {
         var _loc1_:_SafeCls_5959 = _windowManager.createWindow("bar_dimmer","",30,1,0x80 | 0x0800 | 1,new Rectangle(0,0,_SafeStr_6561.width,_SafeStr_6561.height),null,0);
         _loc1_.color = 0;
         _loc1_.blend = 0.3;
         _SafeStr_6561.addChild(_loc1_);
         _SafeStr_6561.invalidate();
         if(_SafeStr_7069 == null)
         {
            _SafeStr_7069 = new Timer(RoomEnterEffect.totalRunningTime,1);
            _SafeStr_7069.addEventListener("timerComplete",onRemoveDimmer);
            _SafeStr_7069.start();
         }
      }
      
      private function onRemoveDimmer(param1:TimerEvent) : void
      {
         _SafeStr_7069.removeEventListener("timerComplete",onRemoveDimmer);
         _SafeStr_7069 = null;
         var _loc2_:_SafeCls_5959 = _SafeStr_6561.findChildByName("bar_dimmer");
         if(_loc2_ != null)
         {
            _SafeStr_6561.removeChild(_loc2_);
            _windowManager.destroy(_loc2_);
         }
      }
      
      public function get visible() : Boolean
      {
         return _SafeStr_6561 && _SafeStr_6561.visible;
      }
      
      public function populate() : void
      {
         var _loc6_:* = 0;
         if(_SafeStr_6561 == null)
         {
            return;
         }
         var _loc14_:int = _SafeStr_7299;
         deSelect(false);
         var _loc10_:IItemListWindow = _SafeStr_6561.findChildByName("list") as IItemListWindow;
         if(_loc10_ == null)
         {
            return;
         }
         _loc10_.autoArrangeItems = false;
         var _loc4_:int;
         _loc6_ = _loc4_ = _loc10_.numListItems;
         while(_loc6_ > 0)
         {
            _loc10_.removeListItemAt(_loc6_ - 1);
            _loc6_--;
         }
         while(_SafeStr_6600.length > 0)
         {
            _SafeStr_6600.pop().recycle();
         }
         updateFriendRequestCounter(_friendBarData.numFriendRequests);
         var _loc3_:int = _friendBarData.numFriends;
         var _loc1_:int = maxNumOfTabsVisible;
         var _loc12_:int = _loc3_ + (_SafeStr_9333 ? 1 : 0) + 0;
         var _loc13_:int = Math.min(_loc1_,_loc12_);
         if(_SafeStr_2743 + _loc13_ > _loc12_)
         {
            _SafeStr_2743 = Math.max(0,_SafeStr_2743 - (_SafeStr_2743 + _loc13_ - _loc12_));
         }
         var _loc8_:int = _SafeStr_2743;
         _loc6_ = _loc8_;
         while(_loc6_ < _loc3_ + _loc8_)
         {
            if(_loc6_ >= _loc3_)
            {
               break;
            }
            if(_SafeStr_6600.length >= _loc1_)
            {
               break;
            }
            var _loc15_:_SafeCls_6274 = _friendBarData.getFriendAt(_loc6_);
            if(_loc15_.id > 0)
            {
               var _loc9_:Tab = NewFriendEntityTab.allocate(null);
               _SafeStr_6600.push(null);
               _loc10_.addListItem(null.window);
            }
            _loc6_++;
         }
         if(_SafeStr_9333)
         {
            var _loc7_:int = getNumberOfFindFriendsTabs(_loc1_,_loc12_,_loc3_,0);
            _loc12_ = _loc3_ + 0 + 0;
            while(0 > ((_loc7_--,0)))
            {
               var _loc11_:Tab = _SafeCls_6232.allocate();
               _loc10_.addListItem(null.window);
               _SafeStr_6600.push(null);
            }
         }
         _loc10_.autoArrangeItems = true;
         if(_loc14_ > -1)
         {
            selectFriendEntity(_loc14_);
         }
         setCollapseButtonVisibility();
         toggleArrowButtons(_SafeStr_6600.length < _loc12_ && _loc12_ > 0,_SafeStr_2743 != 0,_SafeStr_2743 + _SafeStr_6600.length < _loc12_);
         if(!_SafeStr_9683)
         {
            _SafeStr_9683 = true;
            resizeAndPopulate(false);
            resizeAndPopulate(true);
         }
      }
      
      private function getNumberOfFindFriendsTabs(param1:int, param2:int, param3:int, param4:int) : int
      {
         if(_SafeStr_6600.length >= param1)
         {
            return 0;
         }
         if(_SafeStr_6600.length >= param1)
         {
            return 0;
         }
         if(_SafeStr_6600.length + 1 < 3)
         {
            var _loc5_:int = Math.min(param1 - _SafeStr_6600.length,3 - _SafeStr_6600.length);
         }
         return 1;
      }
      
      private function getFriendEntityTabByID(param1:int) : FriendEntityTab
      {
         var _loc2_:FriendEntityTab = null;
         var _loc4_:int = 0;
         var _loc3_:int = int(_SafeStr_6600.length);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = _SafeStr_6600[_loc4_] as FriendEntityTab;
            if(_loc2_)
            {
               if(_loc2_.friend.id == param1)
               {
                  return _loc2_;
               }
            }
            _loc4_++;
         }
         return null;
      }
      
      private function isUserInterfaceReady() : Boolean
      {
         return _SafeStr_6561 && !_SafeStr_6561.disposed;
      }
      
      private function buildUserInterface() : void
      {
         Tab.DATA = _friendBarData;
         Tab.GAMES = _gameManager;
         Tab.FRIENDS = _friendList;
         Tab.VIEW = this;
         Tab.ASSETS = assets;
         Tab.WINDOWING = _windowManager;
         Tab._SafeStr_6888 = _localizationManager;
         Tab.CROPPER = _SafeStr_8679;
         Tab.TRACKING = _tracking;
         Tab.AVATAR_RENDER_MANAGER = _avatarManager;
         Token.WINDOWING = _windowManager;
         Token.ASSETS = assets;
         Token.GAMES = _gameManager;
         var _loc4_:IAsset = assets.getAssetByName("new_bar_xml");
         _SafeStr_6561 = _windowManager.buildFromXML(_loc4_.content as XML,1) as _SafeCls_5986;
         _SafeStr_6561.y = _SafeStr_6561.parent.height - (_SafeStr_6561.height + 1);
         _SafeStr_6561.setParamFlag(1024,true);
         _SafeStr_6561.procedure = barWindowEventProc;
         if(RoomEnterEffect.isRunning())
         {
            addDimmerToFriendBar();
         }
         var _loc2_:_SafeCls_5986 = _SafeStr_6561.findChildByName("friendtools") as _SafeCls_5986;
         _SafeStr_8371 = _loc2_.getChildByName("line") as IStaticBitmapWrapperWindow;
         _SafeStr_6872 = _SafeCls_5986(_loc2_.findChildByName("icon_messenger"));
         if(_SafeStr_6872)
         {
            _SafeStr_6872.addEventListener("WME_CLICK",onOpenMessenger);
            _SafeStr_6872.visible = false;
         }
         var _loc3_:_SafeCls_5986 = _SafeCls_5986(_loc2_.findChildByName("icon_all_friends"));
         if(_loc3_)
         {
            _loc3_.addEventListener("WME_CLICK",onOpenFriendsList);
         }
         var _loc1_:_SafeCls_5986 = _SafeCls_5986(_loc2_.findChildByName("icon_find_friends"));
         if(_loc1_)
         {
            _loc1_.addEventListener("WME_CLICK",onOpenSearchFriends);
         }
         _SafeStr_8659 = _SafeStr_6561.findChildByName("collapse_left") as IRegionWindow;
         if(_SafeStr_8659)
         {
            _SafeStr_8659.addEventListener("WME_CLICK",onCollapseFriendList);
         }
         _SafeStr_8477 = _SafeStr_6561.findChildByName("collapse_right") as IRegionWindow;
         if(_SafeStr_8477)
         {
            _SafeStr_8477.addEventListener("WME_CLICK",onCollapseFriendList);
         }
         _windowManager.getWindowContext(1).getDesktopWindow().addEventListener("WE_RESIZED",onDesktopResized);
         populate();
         if(_notifyMessengerOnStartup)
         {
            notifyMessenger(true);
         }
      }
      
      public function getAvatarFaceBitmap(param1:String) : BitmapData
      {
         if(_avatarManager)
         {
            var _loc3_:_SafeCls_5991 = _avatarManager.createAvatarImage(param1,"h",null,this);
         }
         return null;
      }
      
      public function getGroupIconBitmap(param1:String) : BitmapData
      {
         return _sessionDataManager.getGroupBadgeImage(param1);
      }
      
      public function avatarImageReady(param1:String) : void
      {
         var _loc11_:_SafeCls_6274 = null;
         var _loc3_:int = 0;
         var _loc10_:BitmapData = null;
         var _loc13_:_SafeCls_5986 = null;
         var _loc6_:IItemListWindow = null;
         var _loc8_:IItemListWindow = _SafeStr_6561.findChildByName("list") as IItemListWindow;
         var _loc9_:int = _friendBarData.numFriends;
         _loc3_ = 0;
         while(_loc3_ < _loc9_)
         {
            _loc11_ = _friendBarData.getFriendAt(_loc3_);
            if(_loc11_.figure == param1)
            {
               _loc10_ = null;
               if(_loc11_.id > 0)
               {
                  _loc10_ = getAvatarFaceBitmap(_loc11_.figure);
               }
               else
               {
                  _loc10_ = getGroupIconBitmap(_loc11_.figure);
               }
               if(_loc10_)
               {
                  _loc13_ = _loc8_.getListItemByID(_loc11_.id) as _SafeCls_5986;
                  if(_loc13_)
                  {
                     _loc6_ = _loc13_.getChildByName("pieces") as IItemListWindow;
                     if(_loc6_)
                     {
                        var _loc12_:_SafeCls_5986 = _SafeCls_5986(_loc6_.getListItemByName("header"));
                        if(_loc12_)
                        {
                           var _loc4_:_SafeCls_6139 = null.findChildByName("canvas") as _SafeCls_6139;
                           _loc4_.bitmap = _loc10_;
                           null.width = _loc10_.width;
                           null.height = _loc10_.height;
                        }
                     }
                  }
               }
               return;
            }
            _loc3_++;
         }
         var _loc5_:Array = _friendBarData.getFriendRequestList();
         for each(var _loc2_ in _loc5_)
         {
            if(_loc2_.figure == param1)
            {
               for each(var _loc7_ in _SafeStr_6600)
               {
                  if(_loc7_ is FriendRequestTab)
                  {
                     FriendRequestTab(_loc7_).avatarImageReady(_loc2_,getAvatarFaceBitmap(param1));
                     return;
                  }
                  if(_loc7_ is NewFriendRequestTab)
                  {
                     NewFriendRequestTab(_loc7_).avatarImageReady(_loc2_,getAvatarFaceBitmap(param1));
                     return;
                  }
                  if(_loc7_ is FriendRequestsTab)
                  {
                     FriendRequestsTab(_loc7_).avatarImageReady(_loc2_,getAvatarFaceBitmap(param1));
                     return;
                  }
               }
            }
         }
      }
      
      private function isFriendSelected(param1:_SafeCls_6274) : Boolean
      {
         return _SafeStr_7299 == param1.id;
      }
      
      public function selectTab(param1:ITab, param2:Boolean) : void
      {
         if(!param1.selected)
         {
            if(_SafeStr_6920)
            {
               deSelect(true);
            }
            param1.select(param2);
            _SafeStr_6920 = param1;
            if(param1 is FriendEntityTab)
            {
               _SafeStr_7299 = FriendEntityTab(param1).friend.id;
            }
            if(param1 is NewFriendEntityTab)
            {
               _SafeStr_7299 = NewFriendEntityTab(param1).friend.id;
            }
         }
      }
      
      public function selectFriendEntity(param1:int) : void
      {
         if(_SafeStr_7299 == param1)
         {
            return;
         }
         var _loc2_:FriendEntityTab = getFriendEntityTabByID(param1);
         if(_loc2_)
         {
            selectTab(_loc2_,false);
            _SafeStr_7299 = param1;
         }
      }
      
      public function deSelect(param1:Boolean) : void
      {
         if(_SafeStr_6920)
         {
            _SafeStr_6920.deselect(param1);
            _SafeStr_6920 = null;
            _SafeStr_7299 = -1;
         }
      }
      
      public function getIconLocation(param1:String) : _SafeCls_5986
      {
         var _loc2_:* = null;
         return _SafeCls_5986(_SafeStr_6561.findChildByName(param1));
      }
      
      private function onRefreshView(param1:Event) : void
      {
         if(!isUserInterfaceReady())
         {
            buildUserInterface();
         }
         else
         {
            resizeAndPopulate(true);
         }
      }
      
      private function onFindFriendsNotification(param1:FindFriendsNotificationEvent) : void
      {
         var event:FindFriendsNotificationEvent = param1;
         var title:String = event.success ? "${friendbar.find.success.title}" : "${friendbar.find.error.title}";
         var text:String = event.success ? "${friendbar.find.success.text}" : "${friendbar.find.error.text}";
         _windowManager.notify(title,text,function(param1:_SafeCls_5964, param2:_SafeCls_5966):void
         {
            param1.dispose();
         },16);
      }
      
      private function onFriendRequestUpdate(param1:FriendRequestUpdateEvent) : void
      {
         if(_SafeStr_7917)
         {
            _SafeStr_7917.notify(_friendBarData.numFriendRequests > 0);
         }
         if(_SafeStr_6561)
         {
            updateFriendRequestCounter(_friendBarData.numFriendRequests);
            resizeAndPopulate(true);
         }
         else
         {
            buildUserInterface();
         }
      }
      
      protected function onTimerEvent(param1:TimerEvent) : void
      {
         _SafeStr_6872.visible = true;
         var _loc2_:_SafeCls_5959 = _SafeStr_6872.getChildByName("icon_1") as _SafeCls_5959;
         var _loc3_:_SafeCls_5959 = _SafeStr_6872.getChildByName("icon_2") as _SafeCls_5959;
         if(_loc2_ && _loc3_)
         {
            if(_loc2_.visible)
            {
               _loc2_.visible = false;
               _loc3_.visible = true;
            }
            else if(_loc3_.visible)
            {
               _loc3_.visible = false;
               _loc2_.visible = true;
            }
         }
      }
      
      private function notifyMessenger(param1:Boolean) : void
      {
         var _loc2_:_SafeCls_5959 = _SafeStr_6872.getChildByName("icon") as _SafeCls_5959;
         var _loc3_:_SafeCls_5959 = _SafeStr_6872.getChildByName("icon_1") as _SafeCls_5959;
         if(param1)
         {
            if(!_SafeStr_6799)
            {
               _loc2_.visible = false;
               _loc3_.visible = true;
               _SafeStr_6799 = new Timer(500,0);
               _SafeStr_6799.addEventListener("timer",onTimerEvent);
               _SafeStr_6799.start();
            }
         }
         else
         {
            if(_SafeStr_6799 != null)
            {
               _SafeStr_6799.removeEventListener("timer",onTimerEvent);
               _SafeStr_6799.stop();
               _SafeStr_6799 = null;
            }
            _loc2_.visible = true;
            _loc3_.visible = false;
            (_SafeStr_6872.getChildByName("icon_2") as _SafeCls_5959).visible = false;
         }
      }
      
      private function onNewInstantMessage(param1:NewMessageEvent) : void
      {
         if(param1.notify)
         {
            _notifyMessengerOnStartup = true;
         }
         if(_SafeStr_6872)
         {
            if(param1.notify)
            {
               notifyMessenger(true);
            }
            else
            {
               _SafeStr_6872.visible = true;
               notifyMessenger(false);
            }
         }
         if(_SafeStr_10104)
         {
            if(param1.notify)
            {
               _SafeStr_10104.window.visible = true;
            }
         }
      }
      
      private function onFriendNotification(param1:NotificationEvent) : void
      {
         var _loc2_:FriendEntityTab = getFriendEntityTabByID(param1.friendId);
         if(!_loc2_)
         {
            return;
         }
         _loc2_.addNotificationToken(param1.notification);
      }
      
      private function onRefreshMessengerConversations(param1:ActiveConversationsCountEvent) : void
      {
         if(_SafeStr_6872 != null)
         {
            _SafeStr_6872.visible = param1.activeConversationsCount != 0;
            notifyMessenger(param1.hasUnread);
         }
      }
      
      private function onSessionDataPreferences(param1:SessionDataPreferencesEvent) : void
      {
         if(!(param1.uiFlags & 1))
         {
            if(!_SafeStr_7285)
            {
               toggleCollapsedState();
            }
         }
      }
      
      private function barWindowEventProc(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         if(param1.type == "WME_DOWN")
         {
            _loc4_ = _SafeStr_2743;
            _loc3_ = _friendBarData.numFriends + (_SafeStr_9333 ? 1 : 0) + (_friendBarData.numFriendRequests > 0 ? 1 : 0);
            switch(param2.name)
            {
               case "button_left":
                  _loc4_ = Math.max(0,_SafeStr_2743 - 1);
                  break;
               case "button_left_page":
                  _loc4_ = Math.max(0,_SafeStr_2743 - maxNumOfTabsVisible);
                  break;
               case "button_left_end":
                  _loc4_ = 0;
                  break;
               case "button_right":
                  _loc4_ = Math.max(0,Math.min(_loc3_ - maxNumOfTabsVisible,_SafeStr_2743 + 1));
                  break;
               case "button_right_page":
                  _loc4_ = Math.max(0,Math.min(_loc3_ - maxNumOfTabsVisible,_SafeStr_2743 + maxNumOfTabsVisible));
                  break;
               case "button_right_end":
                  _loc4_ = Math.max(0,_loc3_ - maxNumOfTabsVisible);
                  break;
               case "button_close":
                  visible = false;
                  break;
               case "border":
                  deSelect(true);
                  break;
               case "link_friendlist":
                  _friendBarData.toggleFriendList();
            }
            if(_loc4_ != _SafeStr_2743)
            {
               deSelect(true);
               _SafeStr_2743 = _loc4_;
               resizeAndPopulate(true);
            }
         }
         if(param1.type == "WE_DEACTIVATED")
         {
            deSelect(true);
         }
      }
      
      private function setCollapseButtonVisibility() : void
      {
         if(_SafeStr_8659)
         {
            _SafeStr_8659.visible = _SafeStr_7285;
         }
         if(_SafeStr_8477)
         {
            _SafeStr_8477.visible = !_SafeStr_7285;
         }
      }
      
      private function onCollapseFriendList(param1:WindowMouseEvent) : void
      {
         toggleCollapsedState();
      }
      
      private function toggleCollapsedState() : void
      {
         _SafeStr_7285 = !_SafeStr_7285;
         _sessionDataManager.setFriendBarState(!_SafeStr_7285);
         deSelect(true);
         resizeAndPopulate(true);
         setCollapseButtonVisibility();
         if(!_SafeStr_7285)
         {
            resizeAndPopulate(true);
         }
         var _loc1_:FriendBarResizeEvent = new FriendBarResizeEvent();
         events.dispatchEvent(_loc1_);
      }
      
      private function onOpenMessenger(param1:WindowMouseEvent) : void
      {
         _friendBarData.toggleMessenger();
         notifyMessenger(false);
      }
      
      private function onOpenFriendsList(param1:WindowMouseEvent) : void
      {
         _friendBarData.toggleFriendList();
      }
      
      private function onOpenSearchFriends(param1:WindowMouseEvent) : void
      {
         _friendBarData.openUserTextSearch();
      }
      
      public function removeMessengerNotifications() : void
      {
         for each(var _loc1_ in _SafeStr_6600)
         {
            if(_loc1_ is FriendEntityTab)
            {
               FriendEntityTab(_loc1_).removeNotificationToken(-1,true);
            }
         }
      }
      
      public function updateFriendRequestCounter(param1:int) : void
      {
         var _loc2_:IRegionWindow = null;
         if(!_SafeStr_6942)
         {
            _SafeStr_6942 = _windowManager.createUnseenItemCounter();
         }
         if(_SafeStr_6942)
         {
            _loc2_ = _SafeStr_6561.findChildByName("icon_all_friends") as IRegionWindow;
            if(_loc2_)
            {
               _loc2_.addChild(_SafeStr_6942);
               _SafeStr_6942.x = _loc2_.width - _SafeStr_6942.width - 5;
               _SafeStr_6942.y = 0;
               if(param1 > 0)
               {
                  _SafeStr_6942.visible = true;
                  _SafeStr_6942.findChildByName("count").caption = param1.toString();
               }
               else
               {
                  _SafeStr_6942.visible = false;
               }
            }
         }
      }
      
      private function toggleWindowEventProc(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(_SafeStr_6823.visible)
         {
            if(param1.type == "WME_DOWN")
            {
               var _loc3_:* = param2.name;
               if("button_open" === _loc3_)
               {
                  visible = true;
               }
            }
         }
      }
      
      private function toggleArrowButtons(param1:Boolean, param2:Boolean, param3:Boolean) : void
      {
         var _loc4_:IRegionWindow = _SafeStr_6561.findChildByName("button_left_page") as IRegionWindow;
         var _loc5_:IRegionWindow = _SafeStr_6561.findChildByName("button_right_page") as IRegionWindow;
         if(_loc4_ != null)
         {
            _loc4_.visible = param1;
            if(param2)
            {
               _loc4_.enable();
               _loc4_.blend = 1;
            }
            else
            {
               _loc4_.disable();
               _loc4_.blend = 0.2;
            }
         }
         if(_loc5_ != null)
         {
            _loc5_.visible = param1;
            if(param3)
            {
               _loc5_.enable();
               _loc5_.blend = 1;
            }
            else
            {
               _loc5_.disable();
               _loc5_.blend = 0.2;
            }
         }
         arrangeWindows();
      }
      
      private function resizeAndPopulate(param1:Boolean = false) : void
      {
         var _loc2_:Rectangle = null;
         var _loc3_:int = 0;
         if(!disposed)
         {
            if(_SafeStr_6561)
            {
               _loc2_ = _toolbar.getRect();
               _SafeStr_6561.width = _SafeStr_6561.parent.width - _loc2_.right;
               _SafeStr_8371.visible = !_SafeStr_7285;
               if(!param1)
               {
                  _loc3_ = maxNumOfTabsVisible;
                  if(_loc3_ < _SafeStr_6600.length)
                  {
                     param1 = true;
                  }
                  else if(_loc3_ > _SafeStr_6600.length)
                  {
                     if(_SafeStr_6600.length < 3)
                     {
                        param1 = true;
                     }
                     else if(_SafeStr_6600.length < _friendBarData.numFriends + (_SafeStr_9333 ? 1 : 0))
                     {
                        param1 = true;
                     }
                     else if(numFriendEntityTabsVisible < _friendBarData.numFriends)
                     {
                        param1 = true;
                     }
                  }
               }
               if(param1)
               {
                  populate();
                  arrangeWindows();
               }
               if(_SafeStr_7285)
               {
                  _SafeStr_6561.x = _SafeStr_6561.desktop.width - 150;
               }
               else
               {
                  _SafeStr_6561.x = _SafeStr_6561.desktop.width - _SafeStr_6561.width;
                  _SafeStr_8371.x = 1;
               }
            }
         }
      }
      
      private function arrangeWindows() : void
      {
         var _loc1_:int = 0;
         for each(var _loc2_ in _SafeStr_6561.iterator)
         {
            if(_loc2_.visible)
            {
               _loc2_.x = _loc1_;
               _loc1_ += _loc2_.width;
            }
         }
         _SafeStr_6561.width = _loc1_;
      }
      
      private function get numFriendEntityTabsVisible() : int
      {
         var _loc2_:int = 0;
         var _loc3_:int = int(_SafeStr_6600.length);
         while(_loc3_-- > 0)
         {
            if(_SafeStr_6600[_loc3_] is FriendEntityTab)
            {
               _loc2_++;
            }
         }
         var _loc1_:int = int(_SafeStr_6600.length);
         while(_loc1_-- > 0)
         {
            if(_SafeStr_6600[_loc1_] is FriendEntityTab)
            {
               _loc2_++;
            }
         }
         return _loc2_;
      }
      
      private function get maxNumOfTabsVisible() : int
      {
         var _loc1_:IItemListWindow = _SafeStr_6561.findChildByName("list") as IItemListWindow;
         var _loc2_:_SafeCls_5986 = _SafeStr_6561.findChildByName("friendtools") as _SafeCls_5986;
         return int((_SafeStr_6561.width - _loc2_.width - 16) / (127 + _loc1_.spacing));
      }
      
      private function onDesktopResized(param1:_SafeCls_5966) : void
      {
         resizeAndPopulate(true);
      }
      
      public function get linkPattern() : String
      {
         return "friendbar/";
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
            case "findfriends":
               _friendBarData.findNewFriends();
               break;
            case "user":
               if(_loc2_.length > 2)
               {
                  _friendBarData.showProfileByName(_loc2_[2]);
               }
               break;
            default:
               _SafeCls_48.log("HabboFriendBarView unknown link-type received: " + _loc2_[1]);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_65 = "_-g1t"
 * @identifier _SafeCls_4299 = "_-k1A"
 * @identifier _SafeCls_4501 = "_-b1J"
 * @identifier _SafeCls_4502 = "_-MO"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5964 = "_-H1p"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5987 = "_-y1Q"
 * @identifier _SafeCls_5991 = "_-Ag"
 * @identifier _SafeCls_6047 = "_-01F"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6232 = "_-d1B"
 * @identifier _SafeCls_6239 = "_-22B"
 * @identifier _SafeCls_6274 = "_-ez"
 * @identifier _SafeStr_2743 = "_-P1r"
 * @identifier _SafeStr_6561 = "_-5V"
 * @identifier _SafeStr_6600 = "_-ev"
 * @identifier _SafeStr_6799 = "_-J2T"
 * @identifier _SafeStr_6823 = "_-427"
 * @identifier _SafeStr_6872 = "_-gx"
 * @identifier _SafeStr_6888 = "_-826"
 * @identifier _SafeStr_6920 = "_-21U"
 * @identifier _SafeStr_6942 = "_-W1m"
 * @identifier _SafeStr_7069 = "_-lQ"
 * @identifier _SafeStr_7285 = "_-YN"
 * @identifier _SafeStr_7299 = "_-y1z"
 * @identifier _SafeStr_7917 = "_-pE"
 * @identifier _SafeStr_8371 = "_-l1i"
 * @identifier _SafeStr_8477 = "_-j1g"
 * @identifier _SafeStr_8548 = "_-DS"
 * @identifier _SafeStr_8659 = "_-F26"
 * @identifier _SafeStr_8679 = "_-j1m"
 * @identifier _SafeStr_9333 = "_-v1y"
 * @identifier _SafeStr_9683 = "_-ec"
 * @identifier _SafeStr_10104 = "_-D2w"
 * @identifier _SafeStr_10305 = "_-i1s"
 * @identifier _SafeStr_10402 = "_-Qa"
 * @identifier _SafeStr_10406 = "_-wf"
 * @identifier _SafeStr_10429 = "_-x1N"
 * @identifier _SafeStr_10523 = "_-51X"
 * @identifier _SafeStr_10658 = "_-B"
 * @identifier _SafeStr_10686 = "_-M5"
 * @identifier _SafeStr_10725 = "_-52E"
 * @identifier _SafeStr_10919 = "_-x1M"
 */
