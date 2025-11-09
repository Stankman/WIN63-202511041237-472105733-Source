package com.sulake.habbo.game.snowwar.leaderboard
{
   import _SafePkg_1460._SafeCls_2053;
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextLinkWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.avatar._SafeCls_5991;
   import com.sulake.habbo.avatar._SafeCls_4502;
   import com.sulake.habbo.game.snowwar.SnowWarEngine;
   import com.sulake.habbo.game.snowwar.utils.WindowUtils;
   import com.sulake.habbo.localization._SafeCls_52;
   import flash.display.BitmapData;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class LeaderboardViewController implements _SafeCls_47, _SafeCls_4502
   {
      
      private static const STATE_FRIENDS_ALLTIME:int = 0;
      
      private static const STATE_ALLTIME:int = 1;
      
      private static const STATE_WEEKLY:int = 2;
      
      private static const STATE_FRIENDS_WEEKLY:int = 3;
      
      private static const STATE_GROUP_WEEKLY:int = 4;
      
      private static const STATE_GROUP_ALLTIME:int = 5;
      
      private var _SafeStr_6568:SnowWarEngine;
      
      private var _localization:_SafeCls_52;
      
      private var _window:_SafeCls_5986;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_2288:int;
      
      private var _SafeStr_2134:IItemListWindow;
      
      private var _listBorder:_SafeCls_5959;
      
      private var _SafeStr_8700:ITextLinkWindow;
      
      private var _SafeStr_8846:ITextLinkWindow;
      
      private var _SafeStr_9030:ITextLinkWindow;
      
      private var _SafeStr_8391:_SafeCls_6139;
      
      private var _SafeStr_7838:ITextWindow;
      
      private var _SafeStr_8493:_SafeCls_6139;
      
      private var _SafeStr_8580:ITextWindow;
      
      private var _SafeStr_7648:IRegionWindow;
      
      private var _SafeStr_8263:IRegionWindow;
      
      private var _nextWeek:IRegionWindow;
      
      private var _previousWeek:IRegionWindow;
      
      private var _SafeStr_7739:String;
      
      private var _minutesUntilWeeklyReset:int;
      
      private var _SafeStr_7545:Timer;
      
      private var _avatarPlaceholders:_SafeCls_58;
      
      private var _SafeStr_7156:LeaderboardTable;
      
      private var _SafeStr_7429:TotalLeaderboardTable;
      
      private var _SafeStr_7350:TotalGroupLeaderboardTable;
      
      private var _SafeStr_6781:WeeklyTotalLeaderboardTable;
      
      private var _SafeStr_6764:WeeklyGroupLeaderboardTable;
      
      private var _SafeStr_6795:WeeklyFriendLeaderboardTable;
      
      private var _SafeStr_9526:Boolean;
      
      private var _selectedGame:int = 0;
      
      public function LeaderboardViewController(param1:SnowWarEngine)
      {
         super();
         _SafeStr_6568 = param1;
         _localization = param1.localization;
         _avatarPlaceholders = new _SafeCls_58();
         _SafeStr_9526 = _SafeStr_6568.config.getBoolean("games.highscores.scrolling.enabled");
         _SafeStr_7156 = new LeaderboardTable(_SafeStr_6568);
         _SafeStr_7429 = new TotalLeaderboardTable(_SafeStr_6568);
         _SafeStr_7350 = new TotalGroupLeaderboardTable(_SafeStr_6568);
         _SafeStr_6781 = new WeeklyTotalLeaderboardTable(_SafeStr_6568);
         _SafeStr_6764 = new WeeklyGroupLeaderboardTable(_SafeStr_6568);
         _SafeStr_6795 = new WeeklyFriendLeaderboardTable(_SafeStr_6568);
         sendGetFriendsAllTimeData();
      }
      
      public function set selectedGame(param1:int) : void
      {
         _selectedGame = param1;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _SafeStr_6568 = null;
         _SafeStr_2134 = null;
         _listBorder = null;
         _SafeStr_8700 = null;
         _SafeStr_8846 = null;
         _SafeStr_9030 = null;
         _SafeStr_8391 = null;
         _SafeStr_7838 = null;
         _SafeStr_8493 = null;
         _SafeStr_8580 = null;
         _SafeStr_7648 = null;
         _SafeStr_8263 = null;
         _nextWeek = null;
         _previousWeek = null;
         _SafeStr_7739 = null;
         _avatarPlaceholders.dispose();
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_7156)
         {
            _SafeStr_7156.dispose();
            _SafeStr_7156 = null;
         }
         if(_SafeStr_7429)
         {
            _SafeStr_7429.dispose();
            _SafeStr_7429 = null;
         }
         if(_SafeStr_7350)
         {
            _SafeStr_7350.dispose();
            _SafeStr_7350 = null;
         }
         if(_SafeStr_6781)
         {
            _SafeStr_6781.dispose();
            _SafeStr_6781 = null;
         }
         if(_SafeStr_6764)
         {
            _SafeStr_6764.dispose();
            _SafeStr_6764 = null;
         }
         if(_SafeStr_6795)
         {
            _SafeStr_6795.dispose();
            _SafeStr_6795 = null;
         }
         disposeWeeklyResetTimer();
         _disposed = true;
      }
      
      private function disposeWeeklyResetTimer() : void
      {
         if(_SafeStr_7545 != null)
         {
            _SafeStr_7545.removeEventListener("timer",onTick);
            _SafeStr_7545.stop();
            _SafeStr_7545 = null;
         }
      }
      
      private function startWeeklyResetTimer(param1:int) : void
      {
         _SafeStr_7545 = new Timer(60000,param1);
         _SafeStr_7545.addEventListener("timer",onTick);
         _SafeStr_7545.start();
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function enableAllTimeButton() : void
      {
         _SafeStr_7838.textColor = 0;
         _SafeStr_8580.textColor = 16777215;
         WindowUtils.setElementImage(_SafeStr_8391,getBitmap("left_blue"));
         WindowUtils.setElementImage(_SafeStr_8493,getBitmap("right_black"));
      }
      
      private function enableThisWeekButton() : void
      {
         _SafeStr_7838.textColor = 16777215;
         _SafeStr_8580.textColor = 0;
         WindowUtils.setElementImage(_SafeStr_8391,getBitmap("left_black"));
         WindowUtils.setElementImage(_SafeStr_8493,getBitmap("right_blue"));
      }
      
      public function showFriendsAllTime() : void
      {
         _SafeStr_2288 = 0;
         sendGetFriendsAllTimeData();
         visible = true;
         _window.caption = "${snowwar.leaderboard.friends}";
         enableAllTimeButton();
         updateWeekSelection();
         populateList();
      }
      
      public function showAllTime() : void
      {
         _SafeStr_2288 = 1;
         sendGetAllTimeData();
         visible = true;
         _window.caption = "${snowwar.leaderboard.all}";
         enableAllTimeButton();
         updateWeekSelection();
         populateList();
      }
      
      public function showGroupAllTime() : void
      {
         _SafeStr_2288 = 5;
         sendGetAllTimeGroupData();
         visible = true;
         _window.caption = "${snowwar.leaderboard.all}";
         enableAllTimeButton();
         updateWeekSelection();
         populateList();
      }
      
      public function showWeekly() : void
      {
         _SafeStr_2288 = 2;
         _SafeStr_6781.offset = 0;
         sendGetWeeklyData(0);
         visible = true;
         _window.caption = "${snowwar.leaderboard.all}";
         enableThisWeekButton();
         updateWeekSelection();
         populateList();
      }
      
      public function showGroupWeekly() : void
      {
         _SafeStr_2288 = 4;
         _SafeStr_6764.offset = 0;
         sendGetGroupWeeklyData(0);
         visible = true;
         _window.caption = "${snowwar.leaderboard.all}";
         enableThisWeekButton();
         updateWeekSelection();
         populateList();
      }
      
      public function showFriendsWeekly() : void
      {
         _SafeStr_2288 = 3;
         _SafeStr_6795.offset = 0;
         sendGetFriendsWeeklyData(0);
         visible = true;
         _window.caption = "${snowwar.leaderboard.friends}";
         enableThisWeekButton();
         updateWeekSelection();
         populateList();
      }
      
      public function addAllTimeData(param1:Array, param2:int) : void
      {
         _SafeStr_7429.addEntries(param1,param2);
         if(_SafeStr_2288 == 1 && visible)
         {
            populateList();
         }
         updateWeekSelection();
      }
      
      public function addAllTimeGroupData(param1:Array, param2:int, param3:int) : void
      {
         _SafeStr_7350.addGroupEntries(param1,param2,param3);
         if(_SafeStr_2288 == 5 && visible)
         {
            populateList();
         }
         updateWeekSelection();
      }
      
      public function addWeeklyData(param1:int, param2:int, param3:Array, param4:int, param5:int, param6:int) : void
      {
         disposeWeeklyResetTimer();
         _minutesUntilWeeklyReset = param6;
         _SafeStr_7739 = param1 + "/" + param2;
         _SafeStr_6781.maxOffset = param5;
         _SafeStr_6781.addEntries(param3,param4);
         if(_SafeStr_2288 == 2 && visible)
         {
            populateList();
         }
         updateWeekSelection();
      }
      
      public function addWeeklyGroupData(param1:int, param2:int, param3:Array, param4:int, param5:int, param6:int, param7:int) : void
      {
         disposeWeeklyResetTimer();
         _minutesUntilWeeklyReset = param6;
         _SafeStr_7739 = param1 + "/" + param2;
         _SafeStr_6764.maxOffset = param5;
         _SafeStr_6764.addGroupEntries(param3,param4,param7);
         if(_SafeStr_2288 == 4 && visible)
         {
            populateList();
         }
         updateWeekSelection();
      }
      
      public function addFriendAllTimeData(param1:Array, param2:int) : void
      {
         _SafeStr_7156.addEntries(param1,param2);
         if(_SafeStr_2288 == 0 && visible)
         {
            populateList();
         }
         updateWeekSelection();
      }
      
      public function addFriendWeeklyData(param1:int, param2:int, param3:Array, param4:int, param5:int, param6:int) : void
      {
         disposeWeeklyResetTimer();
         _minutesUntilWeeklyReset = param6;
         _SafeStr_7739 = param1 + "/" + param2;
         _SafeStr_6795.maxOffset = param5;
         _SafeStr_6795.addEntries(param3,param4);
         if(_SafeStr_2288 == 3 && visible)
         {
            populateList();
         }
         updateWeekSelection();
      }
      
      public function hide() : void
      {
         visible = false;
      }
      
      public function avatarImageReady(param1:String) : void
      {
         if(_disposed)
         {
            return;
         }
         var _loc2_:_SafeCls_6139 = _avatarPlaceholders.remove(param1);
         if(_loc2_ && !_loc2_.disposed)
         {
            setAvatarImage(_loc2_,param1);
         }
      }
      
      private function sendGetFriendsAllTimeData() : void
      {
         _SafeStr_7156.revertToDefaultView(_selectedGame);
      }
      
      private function sendGetAllTimeData() : void
      {
         _SafeStr_7429.revertToDefaultView(_selectedGame);
      }
      
      private function sendGetAllTimeGroupData() : void
      {
         _SafeStr_7350.revertToDefaultView(_selectedGame);
      }
      
      private function sendGetWeeklyData(param1:int) : void
      {
         _SafeStr_6781.offset = param1;
         _SafeStr_6781.revertToDefaultView(_selectedGame);
      }
      
      private function sendGetGroupWeeklyData(param1:int) : void
      {
         _SafeStr_6764.offset = param1;
         _SafeStr_6764.revertToDefaultView(_selectedGame);
      }
      
      private function sendGetFriendsWeeklyData(param1:int) : void
      {
         _SafeStr_6795.offset = param1;
         _SafeStr_6795.revertToDefaultView(_selectedGame);
      }
      
      private function get visible() : Boolean
      {
         return _window && _window.visible;
      }
      
      private function set visible(param1:Boolean) : void
      {
         if(param1 && !_window)
         {
            createMainWindow();
         }
         if(param1)
         {
            _window.visible = true;
            _window.activate();
         }
         else if(_window)
         {
            _window.visible = false;
         }
      }
      
      private function createMainWindow() : void
      {
         if(!_window)
         {
            _window = WindowUtils.createWindow("snowwar_leaderboard",1) as _SafeCls_5986;
            _window.center();
            _window.findChildByTag("close").addEventListener("WME_CLICK",onClose);
            _SafeStr_2134 = _window.findChildByName("list") as IItemListWindow;
            _listBorder = _window.findChildByName("listBorder");
            _SafeStr_8700 = _window.findChildByName("changeView") as ITextLinkWindow;
            _SafeStr_8700.addEventListener("WME_CLICK",onChangeView);
            _SafeStr_8846 = _window.findChildByName("changeGroupView") as ITextLinkWindow;
            _SafeStr_8846.addEventListener("WME_CLICK",onChangeGroupView);
            _SafeStr_9030 = _window.findChildByName("changeFriendsView") as ITextLinkWindow;
            _SafeStr_9030.addEventListener("WME_CLICK",onChangeFriendsView);
            var _loc2_:_SafeCls_5959 = _window.findChildByName("all_time_region");
            null.addEventListener("WME_DOWN",onAllTimeButtonDown);
            var _loc1_:_SafeCls_5959 = _window.findChildByName("this_week_region");
            null.addEventListener("WME_DOWN",onThisWeekButtonDown);
            _SafeStr_8493 = _window.findChildByName("all_time_image") as _SafeCls_6139;
            _SafeStr_8391 = _window.findChildByName("this_week_image") as _SafeCls_6139;
            _SafeStr_8580 = _window.findChildByName("all_time_text") as ITextWindow;
            _SafeStr_7838 = _window.findChildByName("this_week_text") as ITextWindow;
            _SafeStr_7648 = _window.findChildByName("scrollUp") as IRegionWindow;
            addScrollButtonEventListeners(_SafeStr_7648);
            WindowUtils.setElementImage(_SafeStr_7648.getChildAt(0),getBitmap("scroll_up_normal"));
            _SafeStr_8263 = _window.findChildByName("scrollDown") as IRegionWindow;
            addScrollButtonEventListeners(_SafeStr_8263);
            WindowUtils.setElementImage(_SafeStr_8263.getChildAt(0),getBitmap("scroll_down_normal"));
            _nextWeek = _window.findChildByName("nextWeek") as IRegionWindow;
            _nextWeek.addEventListener("WME_CLICK",onNextWeekButton);
            _nextWeek.visible = false;
            _previousWeek = _window.findChildByName("previousWeek") as IRegionWindow;
            _previousWeek.addEventListener("WME_CLICK",onPreviousWeekButton);
            _previousWeek.visible = false;
            updateScrollButtons();
            updateWeekSelection();
         }
      }
      
      private function addScrollButtonEventListeners(param1:_SafeCls_5959) : void
      {
         param1.addEventListener("WME_CLICK",onScrollButton);
         param1.addEventListener("WME_OVER",onScrollButton);
         param1.addEventListener("WME_OUT",onScrollButton);
         param1.addEventListener("WME_DOWN",onScrollButton);
         param1.addEventListener("WME_UP",onScrollButton);
      }
      
      private function onClose(param1:WindowMouseEvent) : void
      {
         hide();
      }
      
      private function onChangeView(param1:WindowMouseEvent) : void
      {
         switch(_SafeStr_2288 - 1)
         {
            case 0:
               showAllTime();
               break;
            case 1:
               showWeekly();
               break;
            default:
               _SafeStr_2288 = 2;
               showWeekly();
         }
      }
      
      private function onChangeFriendsView(param1:WindowMouseEvent) : void
      {
         switch(_SafeStr_2288)
         {
            case 0:
               showFriendsAllTime();
               break;
            case 3:
               showFriendsWeekly();
               break;
            default:
               _SafeStr_2288 = 3;
               showFriendsWeekly();
         }
      }
      
      private function onChangeGroupView(param1:WindowMouseEvent) : void
      {
         switch(_SafeStr_2288 - 4)
         {
            case 0:
               showGroupWeekly();
               break;
            case 1:
               showGroupAllTime();
               break;
            default:
               _SafeStr_2288 = 4;
               showGroupWeekly();
         }
      }
      
      private function onAllTimeButtonDown(param1:WindowMouseEvent) : void
      {
         switch(_SafeStr_2288 - 2)
         {
            case 0:
               showAllTime();
               break;
            case 1:
               showFriendsAllTime();
               break;
            case 2:
               showGroupAllTime();
         }
      }
      
      private function onThisWeekButtonDown(param1:WindowMouseEvent) : void
      {
         switch(_SafeStr_2288)
         {
            case 0:
               showFriendsWeekly();
               break;
            case 1:
               showWeekly();
               break;
            case 5:
               showGroupWeekly();
         }
      }
      
      private function getCurrentLeaderboard() : LeaderboardTable
      {
         var _loc1_:LeaderboardTable = null;
         switch(_SafeStr_2288)
         {
            case 0:
               _loc1_ = _SafeStr_7156;
               break;
            case 1:
               _loc1_ = _SafeStr_7429;
               break;
            case 2:
               _loc1_ = _SafeStr_6781;
               break;
            case 3:
               _loc1_ = _SafeStr_6795;
               break;
            case 4:
               _loc1_ = _SafeStr_6764;
               break;
            case 5:
               _loc1_ = _SafeStr_7350;
               break;
            default:
               HabboGamesCom.log("Invalid state " + _SafeStr_2288);
         }
         return _loc1_;
      }
      
      private function onScrollUp() : void
      {
         var _loc1_:LeaderboardTable = getCurrentLeaderboard();
         if(_loc1_ && _loc1_.scrollUp())
         {
            populateList();
         }
      }
      
      private function onScrollDown() : void
      {
         var _loc1_:LeaderboardTable = getCurrentLeaderboard();
         if(_loc1_ && _loc1_.scrollDown())
         {
            populateList();
         }
      }
      
      private function onScrollButton(param1:WindowMouseEvent) : void
      {
         var _loc5_:String = param1.window == _SafeStr_7648 ? "up" : "down";
         switch(param1.type)
         {
            case "WME_CLICK":
               param1.window == _SafeStr_7648 ? onScrollUp() : onScrollDown();
               return;
            case "WME_OUT":
               var _loc4_:String = "normal";
               break;
            case "WME_OVER":
               _loc4_ = "hilite";
               break;
            case "WME_DOWN":
               _loc4_ = "click";
               break;
            case "WME_UP":
               _loc4_ = "normal";
         }
         var _loc3_:String = "scroll_" + _loc5_ + "_" + null;
         var _loc2_:_SafeCls_5986 = param1.window as _SafeCls_5986;
         WindowUtils.setElementImage(_loc2_.getChildAt(0),getBitmap(_loc3_));
      }
      
      private function onNextWeekButton(param1:WindowMouseEvent) : void
      {
         if(_nextWeek.visible)
         {
            switch(_SafeStr_2288 - 2)
            {
               case 0:
                  sendGetWeeklyData(_SafeStr_6781.offset - 1);
                  break;
               case 1:
                  sendGetFriendsWeeklyData(_SafeStr_6795.offset - 1);
                  break;
               case 2:
                  sendGetGroupWeeklyData(_SafeStr_6764.offset - 1);
            }
         }
      }
      
      private function onPreviousWeekButton(param1:WindowMouseEvent) : void
      {
         if(_previousWeek.visible)
         {
            switch(_SafeStr_2288 - 2)
            {
               case 0:
                  sendGetWeeklyData(_SafeStr_6781.offset + 1);
                  break;
               case 1:
                  sendGetFriendsWeeklyData(_SafeStr_6795.offset + 1);
                  break;
               case 2:
                  sendGetGroupWeeklyData(_SafeStr_6764 + 1);
            }
         }
      }
      
      private function updateWeekSelection() : void
      {
         switch(_SafeStr_2288 - 2)
         {
            case 0:
               _nextWeek.visible = _SafeStr_6781.offset > 0;
               _previousWeek.visible = _SafeStr_6781.offset < _SafeStr_6781.maxOffset;
               break;
            case 1:
               _nextWeek.visible = _SafeStr_6795.offset > 0;
               _previousWeek.visible = _SafeStr_6795.offset < _SafeStr_6795.maxOffset;
               break;
            case 2:
               _nextWeek.visible = _SafeStr_6764.offset > 0;
               _previousWeek.visible = _SafeStr_6764.offset < _SafeStr_6764.maxOffset;
               break;
            default:
               _nextWeek.visible = false;
               _previousWeek.visible = false;
         }
         if(_nextWeek.visible)
         {
            _SafeStr_7838.caption = _SafeStr_7739;
         }
         else
         {
            _SafeStr_7838.caption = "${snowwar.leaderboard.this_week}";
         }
         switch(_SafeStr_2288 - 2)
         {
            case 0:
            case 1:
            case 2:
               if(!_nextWeek.visible)
               {
                  showTimeUntilWeeklyReset();
                  if(_SafeStr_7545 == null)
                  {
                     startWeeklyResetTimer(_minutesUntilWeeklyReset);
                  }
                  break;
               }
            default:
               WindowUtils.hideElement(_window,"reset_text");
               disposeWeeklyResetTimer();
         }
      }
      
      private function showTimeUntilWeeklyReset() : void
      {
         WindowUtils.showElement(_window,"reset_text");
         var _loc3_:int = convertToDays(_minutesUntilWeeklyReset);
         var _loc1_:int = convertToHours(_minutesUntilWeeklyReset);
         var _loc2_:int = convertToMinutes(_minutesUntilWeeklyReset);
         _localization.registerParameter("snowwar.leaderboard.weekly_reset","days","" + convertToDays(_minutesUntilWeeklyReset));
         _localization.registerParameter("snowwar.leaderboard.weekly_reset","hours","" + convertToHours(_minutesUntilWeeklyReset));
         _localization.registerParameter("snowwar.leaderboard.weekly_reset","minutes","" + convertToMinutes(_minutesUntilWeeklyReset));
         WindowUtils.setCaption(_window.findChildByName("reset_text"),"${" + "snowwar.leaderboard.weekly_reset" + "}");
      }
      
      private function onTick(param1:TimerEvent) : void
      {
         if(!_nextWeek.visible && (_SafeStr_2288 == 2 || _SafeStr_2288 == 3))
         {
            if(_minutesUntilWeeklyReset > 0)
            {
               _minutesUntilWeeklyReset = _minutesUntilWeeklyReset - 1;
            }
            showTimeUntilWeeklyReset();
         }
      }
      
      private function convertToDays(param1:int) : int
      {
         return Math.floor(param1 / 60 / 24);
      }
      
      private function convertToHours(param1:int) : int
      {
         var _loc2_:int = convertToDays(param1);
         return Math.floor((param1 - _loc2_ * 24 * 60) / 60);
      }
      
      private function convertToMinutes(param1:int) : int
      {
         var _loc3_:int = convertToDays(param1);
         var _loc2_:int = convertToHours(param1);
         return param1 - _loc3_ * 24 * 60 - _loc2_ * 60;
      }
      
      private function getData() : Array
      {
         switch(_SafeStr_2288)
         {
            case 0:
               return _SafeStr_7156.getVisibleEntries();
            case 1:
               return _SafeStr_7429.getVisibleEntries();
            case 2:
               return _SafeStr_6781.getVisibleEntries();
            case 3:
               return _SafeStr_6795.getVisibleEntries();
            case 4:
               return _SafeStr_6764.getVisibleEntries();
            case 5:
               return _SafeStr_7350.getVisibleEntries();
            default:
               return null;
         }
      }
      
      private function getFavouriteGroupId() : int
      {
         switch(_SafeStr_2288 - 4)
         {
            case 0:
               return _SafeStr_6764.favouriteGroupId;
            case 1:
               return _SafeStr_7350.favouriteGroupId;
            default:
               return -1;
         }
      }
      
      private function populateList() : void
      {
         var _loc8_:_SafeCls_2053 = null;
         var _loc15_:_SafeCls_5986 = null;
         var _loc6_:_SafeCls_5959 = null;
         var _loc7_:int = 0;
         var _loc14_:_SafeCls_5986 = null;
         var _loc3_:_SafeCls_5986 = null;
         var _loc4_:Array = getData();
         var _loc10_:int = getFavouriteGroupId();
         var _loc9_:int = _SafeStr_6568.sessionDataManager.userId;
         if(!_loc4_ || _loc4_.length == 0)
         {
            _SafeStr_2134.visible = false;
            _listBorder.visible = false;
            return;
         }
         var _loc5_:int = 0;
         _SafeStr_2134.destroyListItems();
         var _loc12_:_SafeCls_5986 = WindowUtils.createWindow("snowwar_leaderboard_entry") as _SafeCls_5986;
         while(_loc5_ < _loc4_.length)
         {
            _loc8_ = _loc4_[_loc5_];
            if(_loc8_)
            {
               _loc15_ = _loc12_.clone() as _SafeCls_5986;
               _loc15_.findChildByName("rank").caption = _loc8_.rank.toString();
               _loc15_.findChildByName("score").caption = _loc8_.score.toString();
               _loc15_.findChildByName("name").caption = _loc8_.name;
               var _loc11_:* = _loc8_.gender == "g";
               if(_loc11_)
               {
                  setGroupBadgeImage(_loc15_.findChildByName("avatarImage") as _SafeCls_6139,_loc8_.figure);
               }
               else
               {
                  setAvatarImage(_loc15_.findChildByName("avatarImage") as _SafeCls_6139,_loc8_.figure,_loc8_.gender);
               }
               var _loc13_:Boolean = _SafeStr_2288 == 1 || _SafeStr_2288 == 5;
               var _loc1_:Boolean = _loc13_ && _loc8_.userId == _loc9_;
               _loc15_.findChildByName("imageRegion").id = _loc8_.userId;
               if(_loc8_.gender == "g")
               {
                  _loc15_.findChildByName("imageRegion").addEventListener("WME_CLICK",onGroupImageRegion);
               }
               else
               {
                  _loc15_.findChildByName("imageRegion").addEventListener("WME_CLICK",onImageRegion);
               }
               _SafeStr_2134.addListItem(_loc15_);
            }
            _loc5_++;
         }
         if(_SafeStr_2288 == 1 || _SafeStr_2288 == 5 || _SafeStr_2288 == 2 || _SafeStr_2288 == 4)
         {
            if(_loc5_ % _SafeStr_7156.viewSize != 0)
            {
               _loc6_ = _SafeStr_2134.getListItemAt(_SafeStr_2134.numListItems - 1);
               _loc7_ = 0;
               while(_loc7_ < _loc5_ % _SafeStr_7156.viewSize - 1)
               {
                  _loc14_ = _loc12_.clone() as _SafeCls_5986;
                  _loc14_.findChildByName("rank").caption = "";
                  _loc14_.findChildByName("score").caption = "";
                  _loc14_.findChildByName("name").caption = "";
                  _loc14_.findChildByName("highlight").visible = false;
                  _loc14_.findChildByName("divider").visible = false;
                  _loc3_ = _SafeStr_2134.getListItemAt(_SafeStr_2134.numListItems - 1) as _SafeCls_5986;
                  if(_loc3_)
                  {
                     _loc3_.findChildByName("divider").visible = false;
                  }
                  _loc14_.removeChild(_loc14_.findChildByName("imageRegion"));
                  _SafeStr_2134.addListItem(_loc14_);
                  _loc7_++;
               }
               _SafeStr_2134.addListItem(_loc6_);
            }
         }
         _loc12_.dispose();
         _loc12_ = _SafeStr_2134.getListItemAt(_SafeStr_2134.numListItems - 1) as _SafeCls_5986;
         if(_loc12_)
         {
            _loc12_.findChildByName("divider").visible = false;
         }
         _SafeStr_2134.visible = true;
         _listBorder.visible = true;
         updateScrollButtons();
         _window.invalidate();
      }
      
      private function setGroupBadgeImage(param1:_SafeCls_6139, param2:String) : *
      {
         var _loc3_:BitmapData = _SafeStr_6568.sessionDataManager.getGroupBadgeImage(param2);
         if(_loc3_)
         {
            _avatarPlaceholders.remove(param2);
            _avatarPlaceholders.add(param2,param1);
            WindowUtils.setElementImage(param1,_loc3_);
            _loc3_.dispose();
         }
      }
      
      private function setAvatarImage(param1:_SafeCls_6139, param2:String, param3:String = null) : void
      {
         var _loc4_:BitmapData = null;
         var _loc5_:_SafeCls_5991 = _SafeStr_6568.avatarManager.createAvatarImage(param2,"h",param3,this);
         if(_loc5_)
         {
            _loc5_.setDirection("full",2);
            _loc4_ = _loc5_.getCroppedImage("head");
            if(_loc5_.isPlaceholder())
            {
               _avatarPlaceholders.remove(param2);
               _avatarPlaceholders.add(param2,param1);
            }
            _loc5_.dispose();
         }
         WindowUtils.setElementImage(param1,_loc4_);
         _loc4_.dispose();
      }
      
      private function onImageRegion(param1:WindowMouseEvent) : void
      {
         _SafeStr_6568.groupsManager.showExtendedProfile(param1.window.id);
      }
      
      private function onGroupImageRegion(param1:WindowMouseEvent) : void
      {
         _SafeStr_6568.groupsManager.showGroupBadgeInfo(false,param1.window.id);
      }
      
      private function updateScrollButtons() : void
      {
         var _loc1_:LeaderboardTable = getCurrentLeaderboard();
         if(_loc1_ && _SafeStr_9526)
         {
            _SafeStr_7648.visible = _loc1_.canScrollUp();
            _SafeStr_8263.visible = _loc1_.canScrollDown();
         }
      }
      
      private function getBitmap(param1:String) : BitmapData
      {
         var _loc2_:IAsset = _SafeStr_6568.assets.getAssetByName(param1);
         if(_loc2_)
         {
            return _loc2_.content as BitmapData;
         }
         return null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_2053 = "_-71a"
 * @identifier _SafeCls_4502 = "_-MO"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5991 = "_-Ag"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafePkg_1460 = "_-KJ"
 * @identifier _SafeStr_2134 = "_-q1N"
 * @identifier _SafeStr_2288 = "_-6c"
 * @identifier _SafeStr_6568 = "_-Yr"
 * @identifier _SafeStr_6764 = "_-L2c"
 * @identifier _SafeStr_6781 = "_-zu"
 * @identifier _SafeStr_6795 = "_-AU"
 * @identifier _SafeStr_7156 = "_-22b"
 * @identifier _SafeStr_7350 = "_-Dd"
 * @identifier _SafeStr_7429 = "_-P1Z"
 * @identifier _SafeStr_7545 = "_-A2P"
 * @identifier _SafeStr_7648 = "_-CQ"
 * @identifier _SafeStr_7739 = "_-K1O"
 * @identifier _SafeStr_7838 = "_-S1Y"
 * @identifier _SafeStr_8263 = "_-os"
 * @identifier _SafeStr_8391 = "_-K1I"
 * @identifier _SafeStr_8493 = "_-jg"
 * @identifier _SafeStr_8580 = "_-V1D"
 * @identifier _SafeStr_8700 = "_-62A"
 * @identifier _SafeStr_8846 = "_-12u"
 * @identifier _SafeStr_9030 = "_-A1w"
 * @identifier _SafeStr_9526 = "_-H1d"
 */
