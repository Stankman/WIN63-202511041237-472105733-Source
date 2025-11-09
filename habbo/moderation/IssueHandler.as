package com.sulake.habbo.moderation
{
   import _SafePkg_253._SafeCls_2119;
   import _SafePkg_253._SafeCls_2072;
   import _SafePkg_1374._SafeCls_2046;
   import _SafePkg_329._SafeCls_739;
   import _SafePkg_329._SafeCls_1243;
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6144;
   import com.sulake.core.window.components._SafeCls_6016;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import flash.utils.getTimer;
   
   public class IssueHandler implements ITrackedWindow, IIssueHandler, _SafeCls_75
   {
      
      private static const USELESS_REPORTS_TOPIC_ID:int = 27;
      
      private static const AUTO_TOPIC_ID:int = 28;
      
      private static const _SafeStr_10401:int = 1;
      
      private static const AUTO_TRIGGERED_CATEGORY_ID:int = 3;
      
      private var _moderationManager:ModerationManager;
      
      private var _SafeStr_6655:IssueBundle;
      
      private var _SafeStr_7167:_SafeCls_2046;
      
      private var _window:_SafeCls_6138;
      
      private var _SafeStr_9514:Vector.<_SafeCls_2072>;
      
      private var _SafeStr_8593:Array;
      
      private var _topicDropdown:_SafeCls_6144;
      
      private var _callerUserInfo:UserInfoCtrl;
      
      private var _reportedUserInfo:UserInfoCtrl;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_9648:int;
      
      private var _SafeStr_7976:ChatlogCtrl;
      
      private var _chatFrame:_SafeCls_5986;
      
      private var _SafeStr_7586:IItemListWindow;
      
      private var _SafeStr_8572:int = 0;
      
      private var _SafeStr_7461:int;
      
      private var _SafeStr_7531:int;
      
      private var _lastWindowWidth:int;
      
      private var _SafeStr_7703:int;
      
      private var _SafeStr_8892:uint = getTimer();
      
      private var _SafeStr_8220:_SafeCls_5986;
      
      private var _SafeStr_8295:ITextFieldWindow;
      
      public function IssueHandler(param1:ModerationManager, param2:IssueBundle, param3:Vector.<_SafeCls_2072>, param4:int, param5:int, param6:int, param7:int)
      {
         super();
         _moderationManager = param1;
         _SafeStr_6655 = param2;
         _SafeStr_9514 = param3;
         _SafeStr_7461 = param4;
         _SafeStr_7531 = param5;
         _lastWindowWidth = param6;
         _SafeStr_7703 = param7;
      }
      
      public function getType() : int
      {
         return 8;
      }
      
      public function getId() : String
      {
         return "" + _SafeStr_6655.id;
      }
      
      public function getFrame() : _SafeCls_6138
      {
         return _window;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
         if(this._callerUserInfo != null)
         {
            this._callerUserInfo.dispose();
            this._callerUserInfo = null;
         }
         if(this._reportedUserInfo != null)
         {
            this._reportedUserInfo.dispose();
            this._reportedUserInfo = null;
         }
         if(this._SafeStr_7976 != null)
         {
            this._SafeStr_7976.dispose();
            this._SafeStr_7976 = null;
         }
         if(_SafeStr_8220)
         {
            _SafeStr_8220.dispose();
            _SafeStr_8220 = null;
         }
         if(_SafeStr_8295)
         {
            _SafeStr_8295.dispose();
            _SafeStr_8295 = null;
         }
         _moderationManager.removeUpdateReceiver(this);
         _moderationManager = null;
         _SafeStr_6655 = null;
      }
      
      public function show() : void
      {
         if(_window != null)
         {
            return;
         }
         if(_moderationManager.windowManager == null || _moderationManager.assets == null)
         {
            return;
         }
         _window = _moderationManager.getXmlWindow("issue_handler") as _SafeCls_6138;
         if(_window == null)
         {
            return;
         }
         var _loc3_:IItemListWindow = _window.findChildByName("issues_item_list") as IItemListWindow;
         _SafeStr_8220 = _loc3_.getListItemAt(0) as _SafeCls_5986;
         _loc3_.removeListItems();
         var _loc2_:IItemListWindow = _window.findChildByName("msg_item_list") as IItemListWindow;
         _SafeStr_8295 = _loc2_.getListItemAt(0) as ITextFieldWindow;
         _loc2_.removeListItems();
         var _loc7_:_SafeCls_5959 = _window.findChildByTag("close");
         if(_loc7_ != null)
         {
            _loc7_.addEventListener("WME_CLICK",onClose);
         }
         _loc7_ = _window.findChildByName("issue_cont");
         if(_loc7_ != null)
         {
            _loc7_.addEventListener("WE_RELOCATED",onWindowRelocatedOrResized);
            _loc7_.addEventListener("WE_RESIZED",onWindowRelocatedOrResized);
            _moderationManager.registerUpdateReceiver(this,1000);
         }
         _SafeStr_8892 = getTimer();
         setProc("close_useless",onCloseUseless);
         setProc("close_sanction",onCloseSanction);
         setProc("close_resolved",onCloseResolved);
         setProc("release",onRelease);
         _loc7_ = _window.findChildByName("move_to_player_support");
         if(_loc7_ != null)
         {
            _loc7_.disable();
         }
         _moderationManager.issueManager.requestSanctionData(_SafeStr_6655.id,-1);
         initializeTopicDropdown();
         _SafeStr_7167 = _SafeStr_6655.getHighestPriorityIssue();
         _callerUserInfo = new UserInfoCtrl(_window,_moderationManager,_SafeStr_7167,this);
         _reportedUserInfo = new UserInfoCtrl(_window,_moderationManager,_SafeStr_7167,this);
         _callerUserInfo.load(_SafeCls_5986(_window.findChildByName("caller_user_info")),_SafeStr_7167.reporterUserId);
         if(_SafeStr_7167.categoryId == 3 && _SafeStr_7167.reportedCategoryId == 28)
         {
            _topicDropdown.selection = _SafeStr_9648;
            _moderationManager.issueManager.requestSanctionData(_SafeStr_6655.id,1);
         }
         var _loc1_:_SafeCls_5986 = _SafeCls_5986(_window.findChildByName("reported_user_info"));
         if(_SafeStr_6655.reportedUserId > 0)
         {
            _reportedUserInfo.load(_loc1_,_SafeStr_6655.reportedUserId);
         }
         else
         {
            var _loc5_:IItemListWindow = IItemListWindow(_window.findChildByName("issue_cont"));
            var _loc6_:_SafeCls_5959 = _window.findChildByName("reported_user_info_caption");
            null.removeListItem(null);
            null.removeListItem(_loc1_);
         }
         var _loc4_:_SafeCls_6016 = _window.findChildByName("handle_next_checkbox") as _SafeCls_6016;
         if(_loc4_ != null)
         {
            _loc4_.select();
         }
         _chatFrame = _SafeCls_5986(_window.findChildByName("chat_cont"));
         _SafeStr_7586 = IItemListWindow(_chatFrame.findChildByName("evidence_list"));
         _SafeStr_7976 = new ChatlogCtrl(new _SafeCls_1243(_SafeStr_7167.issueId),_moderationManager,3,_SafeStr_7167.issueId,_SafeStr_7167,_chatFrame,_SafeStr_7586,true);
         _SafeStr_7976.show();
         _SafeCls_48.log("HARASSER: " + _SafeStr_6655.reportedUserId);
         updateIssueList();
         updateMessages();
      }
      
      private function sendWindowPreferences() : void
      {
         _SafeStr_7461 = _window.x;
         _SafeStr_7531 = _window.y;
         _lastWindowWidth = _window.width;
         _SafeStr_7703 = _window.height;
         _moderationManager.issueManager.setToolPreferences(_SafeStr_7461,_SafeStr_7531,_lastWindowWidth,_SafeStr_7703);
         _moderationManager.connection.send(new _SafeCls_739(_SafeStr_7461,_SafeStr_7531,_lastWindowWidth,_SafeStr_7703));
      }
      
      private function windowDimensionsChanged() : Boolean
      {
         if(_SafeStr_7461 != _window.x)
         {
            return true;
         }
         if(_SafeStr_7531 != _window.y)
         {
            return true;
         }
         if(_lastWindowWidth != _window.width)
         {
            return true;
         }
         if(_SafeStr_7703 != _window.height)
         {
            return true;
         }
         return false;
      }
      
      public function update(param1:uint) : void
      {
         var _loc2_:uint = uint(getTimer());
         if(windowDimensionsChanged() && _loc2_ - _SafeStr_8892 > 5000)
         {
            sendWindowPreferences();
         }
      }
      
      private function onWindowRelocatedOrResized(param1:_SafeCls_5966) : void
      {
         var _loc4_:IItemListWindow = param1.window as IItemListWindow;
         if(_loc4_ == null)
         {
            return;
         }
         var _loc5_:IItemListWindow = _loc4_.getListItemByName("issues_item_list") as IItemListWindow;
         var _loc3_:IItemListWindow = _loc4_.getListItemByName("msg_item_list") as IItemListWindow;
         if(_loc5_ == null || _loc3_ == null)
         {
            return;
         }
         var _loc2_:int = (_loc4_.height - _loc4_.scrollableRegion.height + _loc5_.height + _loc3_.height) * 0.5;
         _loc4_.autoArrangeItems = false;
         _loc5_.height = _loc2_;
         _loc3_.height = _loc2_;
         _loc4_.autoArrangeItems = true;
      }
      
      private function updateIssueList() : void
      {
         var _loc1_:_SafeCls_5986 = null;
         var _loc10_:_SafeCls_5986 = null;
         var _loc2_:_SafeCls_5959 = null;
         var _loc4_:* = null;
         var _loc13_:String = null;
         if(_window == null)
         {
            return;
         }
         var _loc6_:IItemListWindow = _window.findChildByName("issues_item_list") as IItemListWindow;
         if(_loc6_ == null)
         {
            return;
         }
         var _loc8_:Array = _SafeStr_6655.issues;
         var _loc7_:int = 0;
         var _loc12_:int = _loc6_.numListItems;
         var _loc3_:int = int(_loc8_.length);
         if(_loc12_ < _loc3_)
         {
            _loc1_ = _SafeStr_8220.clone() as _SafeCls_5986;
            _loc6_.addListItem(_loc1_);
            _loc7_ = 1;
            while(_loc7_ < _loc3_ - _loc12_)
            {
               _loc10_ = _loc1_.clone() as _SafeCls_5986;
               if(_loc10_ == null)
               {
                  return;
               }
               _loc6_.addListItem(_loc10_);
               _loc7_++;
            }
         }
         else if(_loc12_ > _loc3_)
         {
            _loc7_ = 0;
            while(_loc7_ < _loc12_ - _loc3_)
            {
               _loc2_ = _loc6_.removeListItemAt(0);
               _loc2_.dispose();
               _loc7_++;
            }
         }
         var _loc9_:_SafeCls_2046 = _SafeStr_6655.getHighestPriorityIssue();
         var _loc11_:int = int(_loc9_ == null ? 0 : _loc9_.issueId);
         var _loc5_:int = getTimer();
         _loc7_ = 0;
         for each(_loc4_ in _loc8_)
         {
            _loc1_ = _loc6_.getListItemAt(_loc7_) as _SafeCls_5986;
            if(_loc1_ == null)
            {
               return;
            }
            _loc1_.background = _loc7_++ % 2 == 0;
            _loc1_.id = _loc4_.issueId;
            _loc1_.removeEventListener("WME_CLICK",onIssueClicked);
            _loc1_.addEventListener("WME_CLICK",onIssueClicked);
            setCaption(_loc1_.findChildByName("reporter"),_loc4_.reporterUserName);
            setCaption(_loc1_.findChildByName("type"),_SafeCls_6092.getSourceName(_loc4_.categoryId));
            setCaption(_loc1_.findChildByName("category"),_SafeCls_6092.getCategoryName(_loc4_.reportedCategoryId));
            setCaption(_loc1_.findChildByName("time_open"),_loc4_.getOpenTime(_loc5_));
            _loc13_ = _loc4_.issueId == _loc11_ && _loc3_ > 1 ? "Volter Bold" : "Volter";
            (_loc1_.findChildByName("category") as ITextWindow).fontFace = _loc13_;
         }
      }
      
      private function updateMessages() : void
      {
         var _loc1_:ITextFieldWindow = null;
         var _loc6_:ITextWindow = null;
         var _loc2_:_SafeCls_5959 = null;
         var _loc5_:* = null;
         if(_window == null)
         {
            return;
         }
         var _loc4_:IItemListWindow = _window.findChildByName("msg_item_list") as IItemListWindow;
         if(_loc4_ == null)
         {
            return;
         }
         var _loc8_:Array = _SafeStr_6655.issues;
         var _loc7_:int = 0;
         var _loc9_:int = _loc4_.numListItems;
         var _loc3_:int = int(_loc8_.length);
         if(_loc9_ < _loc3_)
         {
            _loc1_ = _SafeStr_8295.clone() as ITextFieldWindow;
            _loc1_.selectable = true;
            _loc1_.editable = false;
            _loc4_.addListItem(_loc1_);
            _loc7_ = 1;
            while(_loc7_ < _loc3_ - _loc9_)
            {
               _loc6_ = _loc1_.clone() as ITextWindow;
               if(_loc6_ == null)
               {
                  return;
               }
               _loc4_.addListItem(_loc6_);
               _loc7_++;
            }
         }
         else if(_loc9_ > _loc3_)
         {
            _loc7_ = 0;
            while(_loc7_ < _loc9_ - _loc3_)
            {
               _loc2_ = _loc4_.removeListItemAt(0);
               _loc2_.dispose();
               _loc7_++;
            }
         }
         _loc7_ = 0;
         for each(_loc5_ in _loc8_)
         {
            _loc1_ = _loc4_.getListItemAt(_loc7_) as ITextFieldWindow;
            if(_loc1_ == null)
            {
               return;
            }
            _loc1_.width = _loc4_.width;
            _loc1_.background = _loc7_++ % 2 == 0;
            _loc1_.caption = _loc5_.reporterUserName + ": " + _loc5_.message;
            _loc1_.height = _loc1_.textHeight + 10;
         }
      }
      
      private function setCaption(param1:_SafeCls_5959, param2:String) : void
      {
         if(param1 != null)
         {
            param1.caption = param2;
         }
      }
      
      private function initializeTopicDropdown() : void
      {
         _topicDropdown = _window.findChildByName("cfh_topics") as _SafeCls_6144;
         var _loc1_:* = -1;
         var _loc6_:int = _SafeStr_6655.getHighestPriorityIssue().reportedCategoryId;
         if(_loc6_ == 27)
         {
            _topicDropdown.disable();
            return;
         }
         _SafeStr_8593 = [];
         var _loc2_:Array = [];
         var _loc3_:int = 0;
         for each(var _loc5_ in _SafeStr_9514)
         {
            for each(var _loc4_ in _loc5_.topics)
            {
               _loc2_[_loc3_] = "${help.cfh.topic." + _loc4_.id + "}";
               _SafeStr_8593[_loc3_] = _loc4_.id;
               if(_loc4_.id == 1)
               {
                  _SafeStr_9648 = _loc3_;
               }
               if(_loc4_.id == _loc6_)
               {
                  _loc1_ = _loc3_;
               }
               _loc3_++;
            }
         }
         _topicDropdown.populate(_loc2_);
         if(_loc1_ >= 0)
         {
            _topicDropdown.selection = _loc1_;
         }
         _topicDropdown.addEventListener("WE_SELECTED",refreshSanctionDataForSelectedTopic);
      }
      
      private function refreshSanctionDataForSelectedTopic(param1:_SafeCls_5966) : void
      {
         var _loc3_:int = _topicDropdown.selection;
         var _loc2_:int = int(_SafeStr_8593[_loc3_]);
         _moderationManager.issueManager.requestSanctionData(_SafeStr_6655.id,_loc2_);
      }
      
      private function setProc(param1:String, param2:Function) : void
      {
         _window.findChildByName(param1).addEventListener("WME_CLICK",param2);
      }
      
      private function onClose(param1:WindowMouseEvent) : void
      {
         if(_moderationManager != null && _moderationManager.issueManager != null && _SafeStr_6655 != null)
         {
            _moderationManager.issueManager.removeHandler(_SafeStr_6655.id);
            trackAction("closeWindow");
         }
         this.dispose();
      }
      
      private function onCloseUseless(param1:WindowMouseEvent) : void
      {
         _SafeCls_48.log("Close useless clicked");
         trackAction("closeUseless");
         _moderationManager.trackGoogle("actionCountUseless",_SafeStr_8572);
         _moderationManager.issueManager.closeBundle(_SafeStr_6655.id,1);
         checkAutoHandling();
         dispose();
      }
      
      private function onCloseResolved(param1:WindowMouseEvent) : void
      {
         _SafeCls_48.log("Close resolved clicked");
         trackAction("closeResolved");
         _moderationManager.trackGoogle("actionCountResolved",_SafeStr_8572);
         _moderationManager.issueManager.closeBundle(_SafeStr_6655.id,3);
         checkAutoHandling();
         dispose();
      }
      
      private function onCloseSanction(param1:WindowMouseEvent) : void
      {
         _SafeCls_48.log("Close with default sanction clicked");
         trackAction("closeSanction");
         _moderationManager.trackGoogle("actionCountSanction",_SafeStr_8572);
         var _loc3_:int = _topicDropdown.selection;
         if(_loc3_ >= 0)
         {
            var _loc2_:int = int(_SafeStr_8593[_loc3_]);
         }
         if(_SafeStr_6655.getHighestPriorityIssue().reportedCategoryId == 28)
         {
            _moderationManager.windowManager.alert("Topic missing","You need to select the topic first.",0,null);
         }
         else
         {
            _moderationManager.issueManager.closeDefaultAction(_SafeStr_6655.id,-1);
            checkAutoHandling();
            dispose();
         }
      }
      
      private function onRelease(param1:WindowMouseEvent) : void
      {
         _SafeCls_48.log("Release clicked");
         trackAction("release");
         _moderationManager.issueManager.releaseBundle(_SafeStr_6655.id);
         checkAutoHandling();
         dispose();
      }
      
      private function onIssueClicked(param1:WindowMouseEvent) : void
      {
         for each(var _loc2_ in _SafeStr_6655.issues)
         {
            if(_loc2_.issueId == param1.window.id)
            {
               _SafeStr_7167 = _loc2_;
               var _loc3_:int = _loc2_.reporterUserId;
               break;
            }
         }
      }
      
      public function updateIssuesAndMessages() : void
      {
         updateIssueList();
         updateMessages();
      }
      
      public function showDefaultSanction(param1:int, param2:String) : void
      {
         if(_window == null || _moderationManager == null || _moderationManager.issueManager == null || _SafeStr_6655 == null)
         {
            return;
         }
         if(param1 != _SafeStr_6655.reportedUserId)
         {
            return;
         }
         var _loc3_:ITextWindow = _window.findChildByName("sanction_label") as ITextWindow;
         if(_loc3_ != null)
         {
            _loc3_.caption = param2;
         }
      }
      
      private function checkAutoHandling() : void
      {
         if(_window == null || _moderationManager == null || _moderationManager.issueManager == null)
         {
            return;
         }
         var _loc1_:_SafeCls_6016 = _window.findChildByName("handle_next_checkbox") as _SafeCls_6016;
         if(_loc1_ != null && Boolean(_loc1_.isSelected))
         {
            _moderationManager.issueManager.autoPick("issue handler pick next");
         }
      }
      
      internal function get callerUserInfo() : UserInfoCtrl
      {
         return _callerUserInfo;
      }
      
      internal function get reportedUserInfo() : UserInfoCtrl
      {
         return _reportedUserInfo;
      }
      
      internal function trackAction(param1:String) : void
      {
         if(_moderationManager == null || _moderationManager.disposed)
         {
            return;
         }
         _SafeStr_8572 = _SafeStr_8572 + 1;
         _moderationManager.trackGoogle("issueHandler_" + param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_739 = "_-92O"
 * @identifier _SafeCls_1243 = "_-uC"
 * @identifier _SafeCls_2046 = "_-B1R"
 * @identifier _SafeCls_2072 = "_-fv"
 * @identifier _SafeCls_2119 = "_-H11"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6016 = "_-U1v"
 * @identifier _SafeCls_6092 = "_-412"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6144 = "_-Qo"
 * @identifier _SafePkg_253 = "_-92W"
 * @identifier _SafePkg_329 = "_-vg"
 * @identifier _SafePkg_1374 = "_-PG"
 * @identifier _SafeStr_6655 = "_-hx"
 * @identifier _SafeStr_7167 = "_-E1P"
 * @identifier _SafeStr_7461 = "_-51E"
 * @identifier _SafeStr_7531 = "_-5o"
 * @identifier _SafeStr_7586 = "_-wE"
 * @identifier _SafeStr_7703 = "_-w1D"
 * @identifier _SafeStr_7976 = "_-E2J"
 * @identifier _SafeStr_8220 = "_-y11"
 * @identifier _SafeStr_8295 = "_-Ql"
 * @identifier _SafeStr_8572 = "_-nc"
 * @identifier _SafeStr_8593 = "_-tY"
 * @identifier _SafeStr_8892 = "_-H1A"
 * @identifier _SafeStr_9514 = "_-92L"
 * @identifier _SafeStr_9648 = "_-E2F"
 * @identifier _SafeStr_10401 = "_-Cq"
 */
