package com.sulake.habbo.messenger
{
   import _SafePkg_243._SafeCls_799;
   import _SafePkg_243._SafeCls_606;
   import _SafePkg_243._SafeCls_444;
   import _SafePkg_166._SafeCls_286;
   import _SafePkg_166._SafeCls_450;
   import _SafePkg_220._SafeCls_2067;
   import _SafePkg_296._SafeCls_1158;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils.ErrorReportStorage;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6168;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.friendlist._SafeCls_6034;
   import com.sulake.habbo.window.widgets.IIlluminaChatBubbleWidget;
   import com.sulake.habbo.window.widgets.IIlluminaInputHandler;
   import com.sulake.habbo.window.widgets.IIlluminaInputWidget;
   import com.sulake.habbo.window.widgets._SafeCls_6167;
   import com.sulake.habbo.window.widgets._SafeCls_6241;
   import flash.utils.Dictionary;
   import flash.utils.getTimer;
   
   public class MainView implements _SafeCls_47, IIlluminaInputHandler
   {
      
      private static const HIDDEN:String = "HIDDEN";
      
      private static const NO_CONVERSATION:int = -1;
      
      private static const NOTIFICATION_ICON_WIDTH:int = 55;
      
      private static const SCROLL_TRIGGER_HEIGHT:int = 150;
      
      private static const COMBINE_MESSAGING_THRESHOLD:int = 600000;
      
      private static const CHAT_ITEM_RENDER_MAX_BUNDLE_SIZE:int = 3;
      
      private static const CHAT_ITEM_RENDER_MAX_MESSAGES_SIZE:int = 7;
      
      private static const CHAT_ITEM_INITIAL_MULTIPLIER:int = 3;
      
      private static const _SafeStr_10666:int = 40;
      
      private static const _SafeStr_10708:int = 4000;
      
      private static const ERROR_MESSAGES:Dictionary = new Dictionary();
      
      ERROR_MESSAGES[3] = "${messenger.error.receivermuted}";
      ERROR_MESSAGES[4] = "${messenger.error.sendermuted}";
      ERROR_MESSAGES[5] = "${messenger.error.offline}";
      ERROR_MESSAGES[6] = "${messenger.error.notfriend}";
      ERROR_MESSAGES[7] = "${messenger.error.busy}";
      ERROR_MESSAGES[8] = "${messenger.error.receiverhasnochat}";
      ERROR_MESSAGES[9] = "${messenger.error.senderhasnochat}";
      ERROR_MESSAGES[10] = "${messenger.error.offline_failed}";
      ERROR_MESSAGES[11] = "${messenger.error.not_group_member}";
      ERROR_MESSAGES[12] = "${messenger.error.not_group_admin}";
      ERROR_MESSAGES[13] = "${messenger.error.sender_im_unavailable}";
      ERROR_MESSAGES[14] = "${messenger.error.recipient_im_unavailable}";
      
      private var _messenger:HabboMessenger;
      
      private var _frame:_SafeCls_5986;
      
      private var _SafeStr_6640:IItemListWindow;
      
      private var _SafeStr_6998:_SafeCls_5986;
      
      private var _SafeStr_7059:int;
      
      private var _SafeStr_8174:Boolean;
      
      private var _SafeStr_6860:Dictionary = new Dictionary();
      
      private var _SafeStr_6619:int = -1;
      
      private var _SafeStr_7768:_SafeCls_5986;
      
      private var _SafeStr_7954:_SafeCls_6062;
      
      private var _SafeStr_8310:_SafeCls_5986;
      
      private var _SafeStr_8275:_SafeCls_5986;
      
      private var _SafeStr_8103:_SafeCls_5986;
      
      private var _SafeStr_7726:Boolean;
      
      private var _SafeStr_9720:Boolean = false;
      
      private var _SafeStr_9266:int = 1;
      
      private var _SafeStr_8267:Dictionary = new Dictionary();
      
      private var _SafeStr_6908:int;
      
      private var _historyFetchesTimestamps:Dictionary = new Dictionary();
      
      private var _SafeStr_7816:Dictionary = new Dictionary();
      
      public function MainView(param1:HabboMessenger)
      {
         super();
         _messenger = param1;
         _frame = _messenger.getXmlWindow("messenger") as _SafeCls_5986;
         _frame.visible = false;
         _frame.procedure = messengerWindowProcedure;
         _SafeCls_6168(_frame.findChildByName("header_button_close")).style = 102;
         _SafeStr_6998 = _frame.findChildByName("avatar_list") as _SafeCls_5986;
         _SafeStr_7768 = _SafeStr_6998.getChildAt(0) as _SafeCls_5986;
         _SafeStr_6998.removeChild(_SafeStr_7768);
         _SafeStr_7059 = 0;
         _SafeStr_6640 = _frame.findChildByName("conversation") as IItemListWindow;
         _SafeStr_7954 = _SafeStr_6640.getListItemByName("msg_normal") as _SafeCls_6062;
         _SafeStr_8310 = _SafeStr_6640.getListItemByName("msg_notification") as _SafeCls_5986;
         _SafeStr_8275 = _SafeStr_6640.getListItemByName("msg_invitation") as _SafeCls_5986;
         _SafeStr_8103 = _SafeStr_6640.getListItemByName("msg_info") as _SafeCls_5986;
         _SafeStr_6640.removeListItems();
         _SafeStr_6908 = -1;
         IIlluminaInputWidget(_SafeCls_6062(_frame.findChildByName("input_widget")).widget).submitHandler = this;
      }
      
      private static function avatarVisible(param1:_SafeCls_5959) : Boolean
      {
         return param1 != null && param1.tags.indexOf("HIDDEN") < 0;
      }
      
      private static function setAvatarVisibilityTag(param1:_SafeCls_5959, param2:Boolean) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc3_:Boolean = avatarVisible(param1);
         if(_loc3_ && !param2)
         {
            param1.tags.push("HIDDEN");
         }
         else if(!_loc3_ && param2)
         {
            param1.tags.splice(param1.tags.indexOf("HIDDEN"),1);
         }
      }
      
      private static function escapeExternalKeys(param1:String) : String
      {
         if(param1.search("\\${") == 0)
         {
            return " " + param1;
         }
         return param1;
      }
      
      public function dispose() : void
      {
         if(!disposed)
         {
            _SafeStr_6640 = null;
            _SafeStr_6998 = null;
            if(_frame != null)
            {
               _frame.dispose();
               _frame = null;
            }
            if(_SafeStr_7954 != null)
            {
               _SafeStr_7954.dispose();
               _SafeStr_7954 = null;
            }
            if(_SafeStr_8310 != null)
            {
               _SafeStr_8310.dispose();
               _SafeStr_8310 = null;
            }
            if(_SafeStr_8275 != null)
            {
               _SafeStr_8275.dispose();
               _SafeStr_8275 = null;
            }
            if(_SafeStr_8103 != null)
            {
               _SafeStr_8103.dispose();
               _SafeStr_8103 = null;
            }
            if(_SafeStr_7768 != null)
            {
               _SafeStr_7768.dispose();
               _SafeStr_7768 = null;
            }
            _SafeStr_6860 = null;
            _messenger = null;
            _SafeStr_8267 = null;
            _historyFetchesTimestamps = null;
            _SafeStr_7816 = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _messenger == null;
      }
      
      public function get isOpen() : Boolean
      {
         return _frame != null && Boolean(_frame.visible);
      }
      
      public function toggle() : void
      {
         if(isOpen)
         {
            hide();
         }
         else
         {
            show();
         }
      }
      
      public function show(param1:Boolean = false) : void
      {
         if(param1 || visibleAvatarCount > 0)
         {
            _frame.visible = true;
            _frame.activate();
         }
         if(_SafeStr_6619 != -1)
         {
            setChatIndicatorVisibility(_SafeStr_6619,false);
         }
      }
      
      public function hide() : void
      {
         _frame.visible = false;
      }
      
      public function startConversation(param1:int, param2:Boolean = true, param3:ChatEntry = null) : void
      {
         if(!(param1 in _SafeStr_6860))
         {
            _SafeStr_6860[param1] = [];
            if(!_SafeStr_9720)
            {
               recordNotificationMessage(param1,"${messenger.moderationinfo}");
               _SafeStr_9720 = true;
            }
            var _loc6_:_SafeCls_6034 = _messenger.getFriend(param1,param3);
            if(!_loc6_)
            {
               ErrorReportStorage.addDebugData("Messenger Mainview","User got start conversation request from nonexistent friend, id: " + param1);
               return;
            }
            if(!null.online)
            {
               recordNotificationMessage(param1,"${messenger.notification.persisted_messages}");
            }
            var _loc9_:_SafeCls_5986 = _SafeStr_7768.clone() as _SafeCls_5986;
            setAvatarVisibilityTag(null,true);
            null.blend = 0;
            null.id = param1;
            if(param1 < 0)
            {
               null.name = String(param1);
            }
            var _loc5_:_SafeCls_6062 = null.findChildByName("avatar_image") as _SafeCls_6062;
            var _loc8_:_SafeCls_6062 = null.findChildByName("group_badge_image") as _SafeCls_6062;
            if(null.id > 0)
            {
               var _loc7_:_SafeCls_6167 = null.widget as _SafeCls_6167;
               null.visible = false;
               null.visible = true;
            }
            else
            {
               var _loc4_:_SafeCls_6241 = null.widget as _SafeCls_6241;
               _loc4_.badgeId = null.figure;
               null.groupId = null.id;
               null.visible = true;
               null.visible = false;
            }
            IRegionWindow(null.findChildByName("avatar_click_region")).toolTipCaption = null.name;
            _SafeStr_6998.addChild(null);
            refreshAvatarList();
         }
         if(param2 || !isOpen)
         {
            selectConversation(param1);
         }
         refreshChatCount(param2);
      }
      
      public function addConsoleMessage(param1:int, param2:String, param3:int, param4:String, param5:int, param6:int, param7:String, param8:String) : void
      {
         if(param5 > 0)
         {
            onConfirmOwnChatMessage(param4,param2,param5);
         }
         else
         {
            recordChatMessage(param1,param2,true,param3,param6,param7,param8,param4);
         }
      }
      
      public function addRoomInvite(param1:int, param2:String) : void
      {
         recordInvitationMessage(param1,_messenger.getText("messenger.invitation") + " " + param2,true);
      }
      
      public function setFollowingAllowed(param1:int, param2:Boolean) : void
      {
         if(param1 == _SafeStr_6619)
         {
            refreshButtons();
         }
      }
      
      public function onInstantMessageError(param1:int, param2:int, param3:String) : void
      {
         if(param2 in ERROR_MESSAGES)
         {
            if(param3.length > 0)
            {
               var _loc5_:String = ERROR_MESSAGES[param2];
               var _loc4_:RegExp = /[${}]/g;
               _loc5_ = null.replace(null,"");
               recordNotificationMessage(param1,_messenger.getText(null) + ": " + param3);
            }
            else
            {
               recordNotificationMessage(param1,ERROR_MESSAGES[param2]);
            }
         }
      }
      
      public function setOnlineStatus(param1:int, param2:Boolean) : void
      {
         if(param1 in _SafeStr_6860)
         {
            recordInfoMessage(param1,param2 ? "${messenger.notification.online}" : "${messenger.notification.offline}");
         }
      }
      
      private function selectConversation(param1:int) : void
      {
         _SafeStr_6619 = param1;
         setAvatarVisibilityTag(getAvatarWrapper(param1),true);
         setChatIndicatorVisibility(param1,false);
         refreshConversationList();
         refreshAvatarList();
         var _loc3_:_SafeCls_6034 = _messenger.getFriend(_SafeStr_6619);
         var _loc2_:String = _loc3_ != null ? _loc3_.name : "";
         _frame.findChildByName("separator_label").visible = _SafeStr_6619 < 0 || _loc3_ != null;
         _messenger.localization.registerParameter("messenger.window.separator","friend_name",_loc2_);
         _messenger.localization.registerParameter("messenger.window.input.default","friend_name",_loc2_);
         _frame.invalidate();
      }
      
      public function hideConversation(param1:int) : void
      {
         var _loc2_:_SafeCls_5959 = getAvatarWrapper(param1);
         if(_loc2_ != null)
         {
            setAvatarVisibilityTag(_loc2_,false);
         }
         if(visibleAvatarCount == 0)
         {
            selectConversation(-1);
            hide();
         }
         else
         {
            for each(_loc2_ in _SafeStr_6998.iterator)
            {
               if(avatarVisible(_loc2_))
               {
                  _SafeStr_7059 = 0;
                  selectConversation(_loc2_.id);
                  break;
               }
            }
         }
         refreshChatCount();
      }
      
      private function refreshChatCount(param1:Boolean = false) : void
      {
         _messenger.localization.registerParameter("messenger.window.title","open_chat_count",visibleAvatarCount.toString());
         _messenger.conversationCountUpdated(visibleAvatarCount,hasUnreadChat && !param1);
      }
      
      private function recordChatMessage(param1:int, param2:String, param3:Boolean, param4:int, param5:int, param6:String, param7:String, param8:String = "", param9:int = 0) : void
      {
         var _loc10_:ChatEntry = null;
         if(param3)
         {
            recordChatEntry(param1,new ChatEntry(2,param1,param2,param4,param5,param6,param7,param8),true);
         }
         else
         {
            _loc10_ = new ChatEntry(1,param1,param2,param4,param5,param6,param7,param8,param9);
            if(param9 > 0)
            {
               _SafeStr_8267[param9] = _loc10_;
            }
            recordChatEntry(param1,_loc10_);
         }
      }
      
      private function onConfirmOwnChatMessage(param1:String, param2:String, param3:int) : void
      {
         var _loc5_:ChatEntry = _SafeStr_8267[param3];
         if(_loc5_ != null)
         {
            _loc5_.isConfirmed(param2,param1);
            _SafeStr_7816[param1] = true;
            var _loc4_:int = _SafeStr_6640.numListItems;
            var _loc8_:Boolean = false;
            var _loc7_:int = 0;
            delete _SafeStr_8267[param3];
         }
      }
      
      private function recordNotificationMessage(param1:int, param2:String) : void
      {
         recordChatEntry(param1,new ChatEntry(3,0,param2,0));
      }
      
      private function recordInfoMessage(param1:int, param2:String, param3:Boolean = false) : void
      {
         recordChatEntry(param1,new ChatEntry(4,0,param2,0),param3);
      }
      
      private function recordInvitationMessage(param1:int, param2:String, param3:Boolean = false) : void
      {
         recordChatEntry(param1,new ChatEntry(5,0,param2,0),param3);
      }
      
      private function recordChatEntry(param1:int, param2:ChatEntry, param3:Boolean = false) : void
      {
         if(_messenger == null)
         {
            return;
         }
         if(param2.messageId != "")
         {
            if(param2.messageId in _SafeStr_7816)
            {
               return;
            }
            _SafeStr_7816[param2.messageId] = true;
         }
         if(!(param1 in _SafeStr_6860))
         {
            if(param1 <= 0)
            {
               return;
            }
            startConversation(param1,false,param2.type == 2 ? param2 : null);
         }
         var _loc5_:Array = _SafeStr_6860[param1];
         var _loc6_:ChatEntry = _loc5_.length > 0 ? _loc5_[_loc5_.length - 1] : null;
         _loc5_.push(param2);
         var _loc4_:_SafeCls_5986 = getAvatarWrapper(param1);
         if(_loc4_ != null)
         {
            setAvatarVisibilityTag(_loc4_,true);
            refreshAvatarList();
         }
         if(param1 == _SafeStr_6619)
         {
            addToConversationAndCombine(param2,_loc6_);
            _SafeStr_6640.arrangeListItems();
            _SafeStr_6640.scrollV = 1;
            if(!isOpen && param3)
            {
               setChatIndicatorVisibility(param1,true);
            }
         }
         else
         {
            if(param3)
            {
               setChatIndicatorVisibility(param1,true);
            }
            if(visibleAvatarCount == 1)
            {
               selectConversation(param1);
            }
         }
         refreshChatCount();
      }
      
      private function shouldCombineWithPreviousEntry(param1:int, param2:ChatEntry, param3:ChatEntry) : Boolean
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = false;
         var _loc6_:Array = _SafeStr_6860[param1];
         if(_loc6_.length > 0)
         {
            param3.sentTimeStamp();
            if(param1 > 0)
            {
               if(param2.type == param3.type && (param2.type == 1 || param2.type == 2) && param2.sentTimeStamp() < param3.sentTimeStamp() + 600000)
               {
                  _loc5_ = true;
               }
            }
            else
            {
               _loc4_ = param2.type == 2 && param3.senderId == param2.senderId;
               if(param2.type == param3.type && (param2.type == 1 || _loc4_) && param2.sentTimeStamp() < param3.sentTimeStamp() + 600000)
               {
                  _loc5_ = true;
               }
            }
         }
         return _loc5_;
      }
      
      private function getAvatarWrapper(param1:int) : _SafeCls_5986
      {
         return _SafeStr_6998.getChildByID(param1) as _SafeCls_5986;
      }
      
      private function setChatIndicatorVisibility(param1:int, param2:Boolean) : void
      {
         var _loc3_:_SafeCls_5986 = getAvatarWrapper(param1);
         if(_loc3_ != null)
         {
            _loc3_.findChildByName("chat_indicator").visible = param2;
         }
      }
      
      private function createChatItem(param1:ChatEntry, param2:Boolean = false) : _SafeCls_5959
      {
         var _loc9_:_SafeCls_6062 = null;
         var _loc5_:IIlluminaChatBubbleWidget = null;
         var _loc11_:_SafeCls_5986 = null;
         var _loc10_:_SafeCls_5959 = null;
         var _loc4_:_SafeCls_5986 = null;
         var _loc6_:_SafeCls_5986 = null;
         var _loc3_:* = false;
         var _loc7_:_SafeCls_6034 = null;
         switch(param1.type - 1)
         {
            case 0:
               _loc9_ = _SafeStr_7954.clone() as _SafeCls_6062;
               _loc9_.width = conversationItemWidth;
               _loc5_ = _loc9_.widget as IIlluminaChatBubbleWidget;
               _loc5_.appendMessage(param1.message,false,param1.awaitConfirmationId);
               _loc5_.timeStamp = param1.sentTimeStamp();
               _loc5_.flipped = false;
               _loc5_.figure = _messenger.sessionDataManager.figure;
               _loc5_.userName = _messenger.sessionDataManager.userName;
               _loc7_ = _messenger.getFriend(_SafeStr_6619);
               if(!param2 && _loc7_ != null && !_loc7_.online && (_loc7_.persistedMessageUser || _loc7_.pocketHabboUser))
               {
                  _loc5_.friendOnlineStatus = false;
               }
               return _loc9_;
            case 1:
               _loc9_ = _SafeStr_7954.clone() as _SafeCls_6062;
               _loc9_.width = conversationItemWidth;
               _loc5_ = _loc9_.widget as IIlluminaChatBubbleWidget;
               _loc5_.appendMessage(param1.message);
               _loc5_.timeStamp = param1.sentTimeStamp();
               _loc5_.flipped = true;
               for each(var _loc8_ in _SafeStr_6998.iterator)
               {
                  _loc3_ = _loc8_ != null && _loc8_.id == _SafeStr_6619;
                  if(!_loc3_ && _loc8_ != null && _SafeStr_6619 < 0)
                  {
                     _loc3_ = Number(_loc8_.name) == _SafeStr_6619;
                  }
                  if(_loc3_)
                  {
                     _loc5_.figure = param1.senderFigure;
                     _loc5_.userId = param1.senderId;
                     _loc5_.userName = param1.senderName;
                     break;
                  }
               }
               return _loc9_;
            case 2:
               _loc4_ = _SafeStr_8310.clone() as _SafeCls_5986;
               _loc4_.findChildByName("content").width = conversationItemWidth - 55;
               _loc4_.findChildByName("content").caption = param1.message;
               return _loc4_;
            case 3:
               _loc11_ = _SafeStr_8103.clone() as _SafeCls_5986;
               _loc10_ = _loc11_.findChildByName("content");
               _loc10_.limits.minWidth = conversationItemWidth;
               _loc10_.limits.maxWidth = conversationItemWidth;
               _loc10_.caption = param1.message;
               return _loc11_;
            case 4:
               _loc6_ = _SafeStr_8275.clone() as _SafeCls_5986;
               _loc6_.findChildByName("content").width = conversationItemWidth - 55;
               _loc6_.findChildByName("content").caption = param1.message;
               return _loc6_;
            default:
               return null;
         }
      }
      
      private function appendChatEntry(param1:ChatEntry) : _SafeCls_5959
      {
         var _loc2_:_SafeCls_5959 = createChatItem(param1);
         _SafeStr_6640.addListItem(_loc2_);
         return _loc2_;
      }
      
      private function adjustListItemWidths() : void
      {
         var _loc1_:int = 0;
         var _loc2_:_SafeCls_5959 = null;
         _loc1_ = 0;
         while(_loc1_ < _SafeStr_6640.numListItems)
         {
            _loc2_ = _SafeStr_6640.getListItemAt(_loc1_);
            switch(_loc2_.name)
            {
               case "msg_notification":
                  _SafeCls_5986(_loc2_).findChildByName("content").width = conversationItemWidth - 55;
                  break;
               case "msg_info":
                  var _loc3_:_SafeCls_5959 = _SafeCls_5986(_loc2_).findChildByName("content");
                  null.limits.minWidth = conversationItemWidth;
                  null.limits.maxWidth = conversationItemWidth;
                  break;
               case "msg_normal":
            }
            _loc2_.width = conversationItemWidth;
            _loc1_++;
         }
         _SafeStr_6640.arrangeListItems();
         _frame.invalidate();
      }
      
      private function get conversationItemWidth() : int
      {
         return _frame.width - 27;
      }
      
      private function refreshButtons() : void
      {
         IItemListWindow(_frame.findChildByName("button_strip")).arrangeListItems();
      }
      
      public function loadMessageHistory(param1:int, param2:Array) : void
      {
         var _loc4_:Array = [];
         var _loc3_:int = _messenger.sessionDataManager.userId;
         for each(var _loc5_ in param2)
         {
            if(!(_loc5_.messageId in _SafeStr_7816))
            {
               var _loc6_:ChatEntry = new ChatEntry(_loc5_.senderId == _loc3_ ? 1 : 2,param1,_loc5_.message,_loc5_.secondsSinceSent,_loc5_.senderId,_loc5_.senderName,_loc5_.senderFigure,_loc5_.messageId);
               _loc4_.push(null);
            }
         }
         if(_loc4_.length == 0)
         {
            return;
         }
         var _loc7_:Array = _SafeStr_6860[param1];
         if(_loc7_ == null)
         {
            _loc7_ = [];
            _SafeStr_6860[param1] = _loc7_;
         }
         _SafeStr_6860[param1] = _loc4_.concat(_loc7_);
         if(param1 == _SafeStr_6619)
         {
            if(_SafeStr_6908 != -1)
            {
               _SafeStr_6908 += _loc4_.length;
            }
            addMissingChatEntries();
         }
      }
      
      private function requestHistory(param1:int) : void
      {
         var _loc4_:Object = null;
         var _loc2_:Array = _SafeStr_6860[param1];
         if(_loc2_ == null)
         {
            return;
         }
         var _loc5_:String = "";
         if(_loc2_.length > 0)
         {
            _loc5_ = _loc2_[0].messageId;
         }
         var _loc3_:int = getTimer();
         if(param1 in _historyFetchesTimestamps)
         {
            _loc4_ = _historyFetchesTimestamps[param1];
            if(_loc4_.messageId == _loc5_ && _loc4_.time + 4000 > _loc3_)
            {
               return;
            }
         }
         _historyFetchesTimestamps[param1] = {
            "messageId":_loc5_,
            "time":_loc3_
         };
         _messenger.send(new _SafeCls_799(param1,_loc5_));
      }
      
      private function refreshConversationList() : void
      {
         _SafeStr_7726 = true;
         _SafeStr_6640.destroyListItems();
         _SafeStr_6908 = -1;
         scrollBack(true);
         _SafeStr_6640.arrangeListItems();
         _SafeStr_6640.scrollV = 1;
         _SafeStr_7726 = false;
      }
      
      private function addToConversationAndCombine(param1:ChatEntry, param2:ChatEntry, param3:Boolean = false) : Boolean
      {
         var _loc5_:int = 0;
         var _loc7_:_SafeCls_6062 = null;
         var _loc4_:IIlluminaChatBubbleWidget = null;
         var _loc6_:Boolean = false;
         if(param2 != null && shouldCombineWithPreviousEntry(_SafeStr_6619,param1,param2))
         {
            _loc5_ = param3 ? 0 : _SafeStr_6640.numListItems - 1;
            if(_loc5_ >= 0)
            {
               _loc7_ = _SafeStr_6640.getListItemAt(_loc5_) as _SafeCls_6062;
               if(_loc7_ != null)
               {
                  _loc4_ = _loc7_.widget as IIlluminaChatBubbleWidget;
                  if(_loc4_ != null)
                  {
                     _loc4_.appendMessage(param1.message,param3,param1.awaitConfirmationId);
                     if(!param3)
                     {
                        _loc4_.timeStamp = param1.sentTimeStamp();
                     }
                     _loc6_ = true;
                  }
               }
            }
         }
         if(!_loc6_)
         {
            if(param3)
            {
               _SafeStr_6640.addListItemAt(createChatItem(param1,true),0);
            }
            else
            {
               appendChatEntry(param1);
            }
         }
         return _loc6_;
      }
      
      private function addMissingChatEntries() : void
      {
         if(-_SafeStr_6640.scrollableRegion.y > 150)
         {
            return;
         }
         _SafeStr_7726 = true;
         var _loc1_:Number = Number(_SafeStr_6640.scrollV);
         var _loc2_:int = int(_SafeStr_6640.scrollableRegion.height);
         scrollBack();
         _SafeStr_6640.arrangeListItems();
         _SafeStr_6640.scrollV = 1 - _loc2_ * (1 - _loc1_) / _SafeStr_6640.scrollableRegion.height;
         _SafeStr_7726 = false;
      }
      
      private function scrollBack(param1:Boolean = false) : void
      {
         var _loc7_:int = 0;
         var _loc4_:ChatEntry = null;
         var _loc2_:Array = _SafeStr_6860[_SafeStr_6619];
         if(_loc2_ == null)
         {
            requestHistory(_SafeStr_6619);
            return;
         }
         var _loc10_:int = int(_SafeStr_6908 == -1 ? _loc2_.length : _SafeStr_6908);
         var _loc3_:int = int(param1 ? 3 : 1);
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:* = _SafeStr_6908 == -1 ? null : _loc2_[_SafeStr_6908];
         _loc7_ = _loc10_ - 1;
         while(_loc7_ >= 0)
         {
            _loc4_ = _loc2_[_loc7_];
            if(!addToConversationAndCombine(_loc4_,_loc5_,true))
            {
               _loc8_ += 1;
            }
            _loc5_ = _loc4_;
            _loc6_ += 1;
            _SafeStr_6908 = _loc7_;
            if(_loc8_ >= 3 * _loc3_)
            {
               var _loc9_:Boolean = true;
            }
            if(_loc6_ >= 7 * _loc3_)
            {
               break;
            }
            _loc7_--;
         }
         if(_SafeStr_6908 < 40)
         {
            requestHistory(_SafeStr_6619);
         }
      }
      
      private function refreshAvatarList() : void
      {
         _SafeStr_8174 = false;
         for each(var _loc4_ in _SafeStr_6998.iterator)
         {
            var _loc1_:* = _loc4_.id == _SafeStr_6619;
            if(_loc4_.name.length > 0)
            {
               _loc1_ = Number(_loc4_.name) == _SafeStr_6619;
            }
            var _loc2_:Boolean = avatarVisible(_loc4_);
            _loc4_.visible = false;
         }
         _frame.findChildByName("avatars_scroll_left").visible = _SafeStr_7059 > 0;
         _frame.findChildByName("avatars_scroll_right").visible = _SafeStr_8174;
      }
      
      private function get visibleAvatarCount() : int
      {
         var _loc1_:int = 0;
         for each(var _loc2_ in _SafeStr_6998.iterator)
         {
            if(avatarVisible(_loc2_))
            {
               _loc1_++;
            }
         }
         return _loc1_;
      }
      
      private function get hasUnreadChat() : Boolean
      {
         for each(var _loc2_ in _SafeStr_6998.iterator)
         {
            if(avatarVisible(_loc2_))
            {
               var _loc1_:_SafeCls_5986 = _SafeCls_5986(_loc2_);
            }
         }
         return false;
      }
      
      private function messengerWindowProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         switch(param1.type)
         {
            case "WE_RESIZE":
               if(param2 == _frame)
               {
                  adjustListItemWidths();
                  refreshAvatarList();
               }
               break;
            case "WE_RELOCATED":
               if(param2.name == "_CONTAINER" && !_SafeStr_7726)
               {
                  addMissingChatEntries();
               }
               break;
            case "WME_CLICK":
               switch(param2.name)
               {
                  case "avatar_click_region":
                     selectConversation(param2.parent.id);
                     break;
                  case "avatars_scroll_left":
                     if(_SafeStr_7059 > 0)
                     {
                        _SafeStr_7059 = _SafeStr_7059 - 1;
                        refreshAvatarList();
                     }
                     break;
                  case "avatars_scroll_right":
                     if(_SafeStr_8174)
                     {
                        _SafeStr_7059 = _SafeStr_7059 + 1;
                        refreshAvatarList();
                     }
                     break;
                  case "close_conversation_button":
                     hideConversation(_SafeStr_6619);
                     break;
                  case "follow_button":
                     if(_SafeStr_6619 > 0)
                     {
                        _messenger.send(new _SafeCls_606(_SafeStr_6619));
                        _messenger.send(new _SafeCls_1158("Navigation","IM","go.im"));
                        break;
                     }
                     _messenger.followingToGroupRoom = true;
                     _messenger.send(new _SafeCls_286(Math.abs(_SafeStr_6619),false));
                     break;
                  case "profile_button":
                     if(_SafeStr_6619 > 0)
                     {
                        _messenger.send(new _SafeCls_450(_SafeStr_6619));
                        _messenger.trackGoogle("extendedProfile","messenger_conversation");
                        break;
                     }
                     _messenger.send(new _SafeCls_286(Math.abs(_SafeStr_6619),true));
                     _messenger.trackGoogle("extendedProfile","messenger_conversation");
                     break;
                  case "report_button":
                     _messenger.reportUser(_SafeStr_6619);
                     break;
                  case "header_button_close":
                     hide();
               }
         }
      }
      
      public function onInput(param1:_SafeCls_6062, param2:String) : void
      {
         if(param2 == "")
         {
            return;
         }
         var _loc5_:int = _SafeStr_9266;
         _SafeStr_9266 += 1;
         _messenger.send(new _SafeCls_444(_SafeStr_6619,param2,_loc5_));
         IIlluminaInputWidget(param1.widget).message = "";
         var _loc3_:Array = _SafeStr_6860[_SafeStr_6619];
         if(_loc3_.length == 0 || _loc3_.length == 1 && ChatEntry(_loc3_[0]).type == 3)
         {
            _messenger.playSendSound();
         }
         var _loc4_:String = _messenger.sessionDataManager.figure;
         var _loc6_:String = _messenger.sessionDataManager.userName;
         var _loc7_:int = _messenger.sessionDataManager.userId;
         recordChatMessage(_SafeStr_6619,escapeExternalKeys(param2),false,0,_loc7_,_loc6_,_loc4_,"",_loc5_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_286 = "_-62b"
 * @identifier _SafeCls_444 = "_-q17"
 * @identifier _SafeCls_450 = "_-PF"
 * @identifier _SafeCls_606 = "_-o1D"
 * @identifier _SafeCls_799 = "_-62V"
 * @identifier _SafeCls_1158 = "_-q1Q"
 * @identifier _SafeCls_2067 = "_-z1d"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6034 = "_-Qk"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6167 = "_-AY"
 * @identifier _SafeCls_6168 = "_-O1u"
 * @identifier _SafeCls_6241 = "_-aM"
 * @identifier _SafePkg_166 = "_-71J"
 * @identifier _SafePkg_220 = "_-9Z"
 * @identifier _SafePkg_243 = "_-32"
 * @identifier _SafePkg_296 = "_-x1E"
 * @identifier _SafeStr_6619 = "_-V15"
 * @identifier _SafeStr_6640 = "_-c9"
 * @identifier _SafeStr_6860 = "_-a1p"
 * @identifier _SafeStr_6908 = "_-B1J"
 * @identifier _SafeStr_6998 = "_-Hy"
 * @identifier _SafeStr_7059 = "_-12H"
 * @identifier _SafeStr_7726 = "_-p1r"
 * @identifier _SafeStr_7768 = "_-V1I"
 * @identifier _SafeStr_7816 = "_-H1C"
 * @identifier _SafeStr_7954 = "_-GB"
 * @identifier _SafeStr_8103 = "_-kT"
 * @identifier _SafeStr_8174 = "_-C1A"
 * @identifier _SafeStr_8267 = "_-G2I"
 * @identifier _SafeStr_8275 = "_-X1O"
 * @identifier _SafeStr_8310 = "_-o1u"
 * @identifier _SafeStr_9266 = "_-41p"
 * @identifier _SafeStr_9720 = "_-n19"
 * @identifier _SafeStr_10666 = "_-tV"
 * @identifier _SafeStr_10708 = "_-dq"
 */
