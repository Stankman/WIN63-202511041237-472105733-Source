package com.sulake.habbo.friendbar.groupforums
{
   import _SafePkg_1450._SafeCls_1985;
   import _SafePkg_1450._SafeCls_2081;
   import _SafePkg_1450._SafeCls_2066;
   import _SafePkg_1450._SafeCls_2080;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ILabelWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IScrollableListWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6112;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.utils.FriendlyTime;
   import com.sulake.habbo.window.widgets._SafeCls_6241;
   
   public class GroupForumView
   {
      
      private static const _SafeStr_11023:int = 100;
      
      private var _SafeStr_2452:GroupForumController;
      
      private var _SafeStr_7361:ForumsListView;
      
      private var _SafeStr_7088:ThreadListView;
      
      private var _SafeStr_6972:MessageListView;
      
      private var _window:_SafeCls_6138;
      
      private var _SafeStr_8111:IScrollableListWindow;
      
      private var _SafeStr_9143:_SafeCls_5959;
      
      private var _SafeStr_9237:_SafeCls_5959;
      
      private var _SafeStr_9187:_SafeCls_5959;
      
      private var _SafeStr_9397:_SafeCls_5959;
      
      private var _txtElement:_SafeCls_5959;
      
      private var _SafeStr_7868:_SafeCls_6112;
      
      private var _SafeStr_7208:_SafeCls_6112;
      
      private var _SafeStr_9513:_SafeCls_5959;
      
      private var _SafeStr_8772:_SafeCls_5959;
      
      private var _SafeStr_9165:ITextWindow;
      
      private var _SafeStr_6835:ForumsListData;
      
      private var _SafeStr_2784:_SafeCls_2081;
      
      private var _SafeStr_7140:ThreadsListData;
      
      private var _SafeStr_7652:MessagesListData;
      
      private var _SafeStr_3127:int = 1;
      
      private var _SafeStr_7204:int = 1;
      
      private var _SafeStr_2911:int;
      
      public function GroupForumView(param1:GroupForumController)
      {
         super();
         _SafeStr_2452 = param1;
         _SafeStr_2911 = 20;
      }
      
      private static function enable(param1:_SafeCls_5959, param2:Boolean) : void
      {
         if(param2)
         {
            param1.enable();
         }
         else
         {
            param1.disable();
         }
      }
      
      internal static function initTopAreaForForum(param1:_SafeCls_6138, param2:_SafeCls_2080) : IRegionWindow
      {
         var _loc4_:_SafeCls_5986 = param1.findChildByName("top_part") as _SafeCls_5986;
         var _loc6_:_SafeCls_6062 = _SafeCls_6062(_loc4_.findChildByName("group_icon"));
         _loc6_.visible = true;
         var _loc3_:_SafeCls_6241 = _loc6_.widget as _SafeCls_6241;
         _loc3_.badgeId = param2.icon;
         _loc3_.groupId = param2.groupId;
         _loc3_.type = "group";
         var _loc8_:IStaticBitmapWrapperWindow = _loc4_.findChildByName("header_icon") as IStaticBitmapWrapperWindow;
         if(_loc8_ != null)
         {
            _loc8_.visible = false;
         }
         var _loc7_:ITextWindow = _loc4_.findChildByName("top_header_text") as ITextWindow;
         _loc7_.text = param2.name;
         var _loc5_:ITextWindow = _loc4_.findChildByName("top_text") as ITextWindow;
         _loc5_.text = param2.description;
         return _loc4_.findChildByName("top_click_area") as IRegionWindow;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_2452)
         {
            _SafeStr_2452.closeMainView();
         }
         if(_window != null)
         {
            _window.removeEventListener("click",onClickButton);
            _window.dispose();
            _window = null;
            _SafeStr_2452 = null;
         }
      }
      
      private function initCommonControls() : void
      {
         var _loc2_:_SafeCls_5959 = _window.findChildByName("settings_button");
         if(_SafeStr_2784 != null && _SafeStr_2784.canChangeSettings)
         {
            _loc2_.removeEventListener("WME_CLICK",onSettingsButtonClick);
            _loc2_.addEventListener("WME_CLICK",onSettingsButtonClick);
            _loc2_.visible = true;
         }
         else
         {
            _loc2_.visible = false;
         }
         var _loc1_:ILabelWindow = _SafeStr_7868.findChildByName("back_button_label") as ILabelWindow;
         if(_SafeStr_7088 != null)
         {
            _SafeStr_7868.visible = true;
            _loc1_.text = _SafeStr_2452.localizationManager.getLocalization("groupforum.view.mark_read");
         }
         else if(_SafeStr_6972 != null)
         {
            _SafeStr_7868.visible = true;
            _loc1_.text = _SafeStr_2452.localizationManager.getLocalization("groupforum.view.back");
         }
         else if(_SafeStr_7361 != null)
         {
            _SafeStr_7868.visible = true;
            _loc1_.text = _SafeStr_2452.localizationManager.getLocalization("groupforum.view.mark_read");
         }
         else
         {
            _SafeStr_7868.visible = false;
         }
         var _loc3_:ILabelWindow = _SafeStr_7208.findChildByName("post_button_label") as ILabelWindow;
         if(_SafeStr_7088 != null)
         {
            _SafeStr_7208.visible = true;
            _loc3_.text = _SafeStr_2452.localizationManager.getLocalization("groupforum.view.start_thread");
         }
         else if(_SafeStr_6972 != null)
         {
            _SafeStr_7208.visible = true;
            _loc3_.text = _SafeStr_2452.localizationManager.getLocalization("groupforum.view.reply");
         }
         else
         {
            _SafeStr_7208.visible = false;
         }
         var _loc4_:int = _SafeStr_3127 + 1;
         _txtElement.caption = _loc4_ + " / " + _SafeStr_7204;
         _window.scaler.enable();
         _window.scaler.visible = true;
         enable(_SafeStr_9187,_SafeStr_3127 > 0);
         enable(_SafeStr_9143,_SafeStr_3127 > 0);
         enable(_SafeStr_9237,_SafeStr_3127 < _SafeStr_7204 - 1);
         enable(_SafeStr_9397,_SafeStr_3127 < _SafeStr_7204 - 1);
         updateUnreadForumsCount(_SafeStr_2452.unreadForumsCount);
      }
      
      private function resetWindow() : void
      {
         if(_window != null)
         {
            _SafeStr_8111.destroyListItems();
            _SafeStr_7361 = null;
            _SafeStr_7088 = null;
            _SafeStr_6972 = null;
         }
         else
         {
            _window = _SafeStr_2452.windowManager.buildFromXML(XML(new HabboFriendBarCom.groupforum_main_view_xml())) as _SafeCls_6138;
            _SafeStr_8111 = _window.findChildByName("scrollable_message_list") as IScrollableListWindow;
            _SafeStr_8111.scrollableWindow.addEventListener("WE_RESIZED",onResized,100);
            _window.center();
            _window.y = 100;
            _txtElement = _window.findChildByName("page_info");
            _SafeStr_9143 = _window.findChildByName("show_previous");
            _SafeStr_9143.addEventListener("WME_CLICK",onClickButton);
            _SafeStr_9237 = _window.findChildByName("show_next");
            _SafeStr_9237.addEventListener("WME_CLICK",onClickButton);
            _SafeStr_9397 = _window.findChildByName("show_last");
            _SafeStr_9397.addEventListener("WME_CLICK",onClickButton);
            _SafeStr_9187 = _window.findChildByName("show_first");
            _SafeStr_9187.addEventListener("WME_CLICK",onClickButton);
            _SafeStr_7868 = _SafeCls_6112(_window.findChildByName("back_button"));
            _SafeStr_7868.addEventListener("WME_CLICK",onClickButton);
            _SafeStr_7208 = _SafeCls_6112(_window.findChildByName("post_button"));
            _SafeStr_7208.addEventListener("WME_CLICK",onClickButton);
            _SafeStr_9513 = _window.findChildByTag("close");
            _SafeStr_9513.addEventListener("WME_CLICK",onClickButton);
            _SafeStr_8772 = _window.findChildByName("list_header");
            _SafeStr_9165 = ITextWindow(IItemListWindow(_window.findChildByName("shortcuts")).getListItemByName("my"));
         }
      }
      
      private function setStatusTextError(param1:String, param2:String) : void
      {
         var _loc3_:ITextWindow = ITextWindow(_window.findChildByName("status"));
         if(param2 == null || param2.length == 0)
         {
            _loc3_.caption = "";
         }
         else
         {
            param1 = _SafeStr_2452.localizationManager.getLocalization("groupforum.view.error.operation_" + param1);
            _loc3_.text = _SafeStr_2452.localizationManager.getLocalizationWithParams("groupforum.view.error." + param2,"","operation",param1);
         }
      }
      
      private function onSettingsButtonClick(param1:WindowMouseEvent) : void
      {
         openForumSettingsView();
      }
      
      private function onTopAreaClick(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_2784 != null)
         {
            _SafeStr_2452.context.createLinkEvent("group/" + _SafeStr_2784.groupId);
         }
      }
      
      public function openForumsList(param1:ForumsListData) : void
      {
         resetWindow();
         _SafeStr_6835 = param1;
         _SafeStr_2784 = null;
         _SafeStr_7140 = null;
         _SafeStr_7652 = null;
         _SafeStr_7204 = calculateNumOfPagesAvailable(_SafeStr_6835.totalAmount);
         _SafeStr_3127 = Math.ceil(_SafeStr_6835.startIndex / 20);
         _SafeStr_7361 = new ForumsListView(this,_SafeStr_8111,_SafeStr_6835.forums);
         _SafeStr_7361.update();
         _SafeStr_8772.caption = _SafeStr_2452.localizationManager.getLocalization("groupforum.view.forums_list." + _SafeStr_6835.listCode);
         var _loc3_:_SafeCls_5986 = _window.findChildByName("top_part") as _SafeCls_5986;
         var _loc6_:_SafeCls_6062 = _SafeCls_6062(_loc3_.findChildByName("group_icon"));
         _loc6_.visible = false;
         var _loc8_:IStaticBitmapWrapperWindow = _loc3_.findChildByName("header_icon") as IStaticBitmapWrapperWindow;
         _loc8_.visible = true;
         _loc8_.assetUri = "forum_forum_list" + _SafeStr_6835.listCode;
         var _loc7_:ITextWindow = _loc3_.findChildByName("top_header_text") as ITextWindow;
         _loc7_.text = _SafeStr_2452.localizationManager.getLocalization("groupforum.view.forums_header." + _SafeStr_6835.listCode);
         var _loc4_:ITextWindow = _loc3_.findChildByName("top_text") as ITextWindow;
         _loc4_.text = _SafeStr_2452.localizationManager.getLocalization("groupforum.view.forums_description." + _SafeStr_6835.listCode);
         var _loc2_:IRegionWindow = _loc3_.findChildByName("top_click_area") as IRegionWindow;
         _loc2_.removeEventListener("WME_CLICK",onTopAreaClick);
         _loc2_.disable();
         initCommonControls();
         var _loc5_:ITextWindow = ITextWindow(_window.findChildByName("status"));
         _loc5_.text = _SafeStr_2452.localizationManager.getLocalization("groupforum.view.forums_list.status");
      }
      
      public function get isForumsListOpened() : Boolean
      {
         return _SafeStr_7361 != null;
      }
      
      public function openThreadList(param1:ForumsListData, param2:_SafeCls_2081, param3:ThreadsListData) : void
      {
         resetWindow();
         _SafeStr_6835 = param1;
         _SafeStr_2784 = param2;
         _SafeStr_7140 = param3;
         _SafeStr_7652 = null;
         _SafeStr_7204 = calculateNumOfPagesAvailable(_SafeStr_7140.totalThreads);
         _SafeStr_3127 = Math.ceil(_SafeStr_7140.startIndex / 20);
         _SafeStr_7088 = new ThreadListView(this,_SafeStr_8111,_SafeStr_2784,_SafeStr_7140);
         _SafeStr_7088.update();
         _SafeStr_8772.caption = _SafeStr_2452.localizationManager.getLocalization("groupforum.view.all_threads");
         if(_SafeStr_2784.canPostThread)
         {
            _SafeStr_7208.enable();
            setStatusTextError("post_thread",null);
         }
         else
         {
            _SafeStr_7208.disable();
            setStatusTextError("post_thread",_SafeStr_2784.postThreadPermissionError);
         }
         var _loc4_:IRegionWindow = GroupForumView.initTopAreaForForum(_window,_SafeStr_2784);
         _loc4_.removeEventListener("WME_CLICK",onTopAreaClick);
         _loc4_.addEventListener("WME_CLICK",onTopAreaClick);
         _loc4_.enable();
         initCommonControls();
      }
      
      public function updateThread(param1:_SafeCls_2066) : void
      {
         if(_SafeStr_7088 != null)
         {
            _SafeStr_7088.updateElement(param1);
         }
      }
      
      public function updateMessage(param1:_SafeCls_1985) : void
      {
         if(_SafeStr_6972 != null)
         {
            _SafeStr_6972.updateElement(param1);
         }
      }
      
      public function openMessagesList(param1:ForumsListData, param2:_SafeCls_2081, param3:ThreadsListData, param4:MessagesListData) : void
      {
         resetWindow();
         _SafeStr_6835 = param1;
         _SafeStr_2784 = param2;
         _SafeStr_7140 = param3;
         _SafeStr_7652 = param4;
         var _loc7_:int = param4.threadId;
         var _loc5_:_SafeCls_2066 = _SafeStr_7140.threadsById[_loc7_];
         _SafeStr_7204 = calculateNumOfPagesAvailable(param4.totalMessages);
         var _loc8_:int = param4.startIndex;
         _SafeStr_3127 = Math.ceil(_loc8_ / 20);
         _SafeStr_8772.caption = _loc5_.header;
         _SafeStr_6972 = new MessageListView(this,_SafeStr_8111,_SafeStr_2784,_loc5_,param4);
         _SafeStr_6972.update();
         if(_SafeStr_2452.getGoToMessageIndex() > 0 && _SafeStr_2452.getGoToThreadId() == _loc7_)
         {
            _SafeStr_6972.scrollToSpecificElement(_SafeStr_2452.getGoToMessageIndex(),true);
            _SafeStr_2452.resetGoTo();
         }
         if(_SafeStr_2784.canPostMessage)
         {
            if(_SafeStr_2784.canModerate || !_loc5_.isLocked)
            {
               _SafeStr_7208.enable();
               setStatusTextError("post_message",null);
            }
            else
            {
               _SafeStr_7208.disable();
               setStatusTextError("post_in_locked",_SafeStr_2784.moderatePermissionError);
            }
         }
         else
         {
            _SafeStr_7208.disable();
            setStatusTextError("post_message",_SafeStr_2784.postMessagePermissionError);
         }
         var _loc6_:IRegionWindow = GroupForumView.initTopAreaForForum(_window,_SafeStr_2784);
         _loc6_.removeEventListener("WME_CLICK",onTopAreaClick);
         _loc6_.addEventListener("WME_CLICK",onTopAreaClick);
         _loc6_.enable();
         initCommonControls();
      }
      
      public function get controller() : GroupForumController
      {
         return _SafeStr_2452;
      }
      
      private function calculateNumOfPagesAvailable(param1:int) : int
      {
         return Math.ceil(param1 / _SafeStr_2911);
      }
      
      private function getPreviousPageData() : void
      {
         var _loc1_:int = _SafeStr_3127 - 1;
         if(_loc1_ >= 0)
         {
            requestNewPageData(_loc1_);
         }
      }
      
      private function getNextPageData() : void
      {
         var _loc1_:int = _SafeStr_3127 + 1;
         if(_loc1_ <= _SafeStr_7204)
         {
            requestNewPageData(_loc1_);
         }
      }
      
      private function getFirstPageData() : void
      {
         if(_SafeStr_3127 == 0)
         {
            return;
         }
         requestNewPageData(0);
      }
      
      private function getLastPageData() : void
      {
         if(_SafeStr_3127 >= _SafeStr_7204)
         {
            return;
         }
         requestNewPageData(_SafeStr_7204 - 1);
      }
      
      private function requestNewPageData(param1:int) : void
      {
         var _loc2_:int = param1 * _SafeStr_2911;
         if(_SafeStr_7361 != null)
         {
            _SafeStr_2452.openForumsList(_SafeStr_6835.listCode,_loc2_);
         }
         else if(_SafeStr_7088 != null)
         {
            _SafeStr_2452.requestThreadList(_SafeStr_2784.groupId,_loc2_);
         }
         else if(_SafeStr_6972 != null)
         {
            _SafeStr_2452.requestThreadMessageList(_SafeStr_2784.groupId,_SafeStr_7652.threadId,_loc2_);
         }
         _SafeStr_3127 = param1;
      }
      
      public function getAsDaysHoursMinutes(param1:int) : String
      {
         return FriendlyTime.getFriendlyTime(_SafeStr_2452.localizationManager,param1,".ago",1);
      }
      
      private function onResized(param1:_SafeCls_5966 = null) : void
      {
         if(_SafeStr_7361 != null)
         {
            _SafeStr_7361.updateItemWidths();
         }
         if(_SafeStr_7088 != null)
         {
            _SafeStr_7088.updateItemWidths();
         }
         if(_SafeStr_6972 != null)
         {
            _SafeStr_6972.updateItemSizes();
         }
      }
      
      private function onClickButton(param1:WindowMouseEvent) : void
      {
         switch(param1.target.name)
         {
            case "back_button":
               if(_SafeStr_6972 != null)
               {
                  _SafeStr_2452.requestThreadList(_SafeStr_2784.groupId,_SafeStr_7140.startIndex);
                  break;
               }
               if(_SafeStr_7088 != null)
               {
                  _SafeStr_2452.markForumAsRead(true);
                  if(_SafeStr_6835 != null)
                  {
                     _SafeStr_2452.openForumsList(_SafeStr_6835.listCode,_SafeStr_6835.startIndex);
                     break;
                  }
                  dispose();
                  break;
               }
               if(_SafeStr_7361 != null)
               {
                  _SafeStr_2452.markForumsAsRead();
                  dispose();
               }
               break;
            case "show_previous":
               getPreviousPageData();
               break;
            case "show_next":
               getNextPageData();
               break;
            case "show_last":
               getLastPageData();
               break;
            case "show_first":
               getFirstPageData();
               break;
            case "header_button_close":
               _window.visible = false;
               dispose();
               break;
            case "post_button":
               openComposeMessageView(_SafeStr_7652 != null ? _SafeStr_7140.threadsById[_SafeStr_7652.threadId] : null);
         }
      }
      
      public function openComposeMessageView(param1:_SafeCls_2066, param2:_SafeCls_1985 = null) : void
      {
         if(_SafeStr_2452.composeMessageView != null)
         {
            _SafeStr_2452.composeMessageView.focus(_SafeStr_2784,param1,param2);
         }
         else
         {
            _SafeStr_2452.composeMessageView = new ComposeMessageView(this,_window.x + _window.width,_window.y,_SafeStr_2784,param1,param2);
         }
      }
      
      public function openForumSettingsView() : void
      {
         if(_SafeStr_2452.forumSettingsView != null)
         {
            _SafeStr_2452.forumSettingsView.focus(_SafeStr_2784);
         }
         else
         {
            _SafeStr_2452.forumSettingsView = new ForumSettingsView(this,_window.x + _window.width,_window.y,_SafeStr_2784);
         }
      }
      
      public function updateUnreadForumsCount(param1:int) : void
      {
         if(param1 > 0)
         {
            _SafeStr_9165.htmlText = _SafeStr_2452.localizationManager.getLocalizationWithParams("groupforum.view.shortcuts.my.unread","","unread_count",param1);
         }
         else
         {
            _SafeStr_9165.htmlText = _SafeStr_2452.localizationManager.getLocalization("groupforum.view.shortcuts.my","");
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1985 = "_-326"
 * @identifier _SafeCls_2066 = "_-Cv"
 * @identifier _SafeCls_2080 = "_-PT"
 * @identifier _SafeCls_2081 = "_-92t"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6112 = "_-B2X"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6241 = "_-aM"
 * @identifier _SafePkg_1450 = "_-Q1i"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_2784 = "_-vS"
 * @identifier _SafeStr_2911 = "_-E2R"
 * @identifier _SafeStr_3127 = "_-gv"
 * @identifier _SafeStr_6835 = "_-81Q"
 * @identifier _SafeStr_6972 = "_-52S"
 * @identifier _SafeStr_7088 = "_-m1Z"
 * @identifier _SafeStr_7140 = "_-S1B"
 * @identifier _SafeStr_7204 = "_-W1l"
 * @identifier _SafeStr_7208 = "_-52n"
 * @identifier _SafeStr_7361 = "_-s1o"
 * @identifier _SafeStr_7652 = "_-N18"
 * @identifier _SafeStr_7868 = "_-Nr"
 * @identifier _SafeStr_8111 = "_-01g"
 * @identifier _SafeStr_8772 = "_-91o"
 * @identifier _SafeStr_9143 = "_-O1V"
 * @identifier _SafeStr_9165 = "_-iF"
 * @identifier _SafeStr_9187 = "_-T1c"
 * @identifier _SafeStr_9237 = "_-9U"
 * @identifier _SafeStr_9397 = "_-F1e"
 * @identifier _SafeStr_9513 = "_-6S"
 * @identifier _SafeStr_11023 = "_-h1y"
 */
