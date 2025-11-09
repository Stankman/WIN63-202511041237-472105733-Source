package com.sulake.habbo.moderation
{
   import _SafePkg_253._SafeCls_874;
   import _SafePkg_253._SafeCls_252;
   import _SafePkg_253._SafeCls_2072;
   import _SafePkg_301.*;
   import _SafePkg_493._SafeCls_492;
   import _SafePkg_1436._SafeCls_1629;
   import _SafePkg_1470._SafeCls_1469;
   import _SafePkg_1374.*;
   import _SafePkg_199._SafeCls_674;
   import _SafePkg_172._SafeCls_816;
   import _SafePkg_1424._SafeCls_1526;
   import _SafePkg_1424._SafeCls_1502;
   import _SafePkg_329._SafeCls_497;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_5964;
   import com.sulake.habbo.userclassification.UserClassificationData;
   import flash.utils.Dictionary;
   
   public class ModerationMessageHandler
   {
      
      private var _moderationManager:ModerationManager;
      
      private var _userInfoListeners:Array = [];
      
      private var _roomVisitsListeners:Array = [];
      
      private var _SafeStr_9051:Array = [];
      
      private var _chatlogListeners:Array = [];
      
      private var _roomInfoListeners:Array = [];
      
      private var _roomEnterListeners:Array = [];
      
      public function ModerationMessageHandler(param1:ModerationManager)
      {
         super();
         _moderationManager = param1;
         var _loc2_:IConnection = param1.connection;
         _loc2_.addMessageEvent(new _SafeCls_544(onUserInfo));
         _loc2_.addMessageEvent(new _SafeCls_743(onUserChatlog));
         _loc2_.addMessageEvent(new _SafeCls_1046(onRoomChatlog));
         _loc2_.addMessageEvent(new _SafeCls_565(onModeratorActionResult));
         _loc2_.addMessageEvent(new _SafeCls_874(onSanctions));
         _loc2_.addMessageEvent(new _SafeCls_492(onRoomUserClassification));
         _loc2_.addMessageEvent(new _SafeCls_679(onRoomInfo));
         _loc2_.addMessageEvent(new _SafeCls_635(onIssuePickFailed));
         _loc2_.addMessageEvent(new _SafeCls_1283(onModeratorInit));
         _loc2_.addMessageEvent(new _SafeCls_1234(onRoomVisits));
         _loc2_.addMessageEvent(new _SafeCls_341(onCfhChatlog));
         _loc2_.addMessageEvent(new _SafeCls_865(onModeratorToolPreferences));
         _loc2_.addMessageEvent(new _SafeCls_816(onRoomExit));
         _loc2_.addMessageEvent(new _SafeCls_252(onCfhTopics));
         _loc2_.addMessageEvent(new _SafeCls_674(onRoomEnter));
         _loc2_.addMessageEvent(new _SafeCls_1300(onIssueInfo));
         _loc2_.addMessageEvent(new _SafeCls_668(onIssueDeleted));
      }
      
      private function onIssueInfo(param1:_SafeCls_1300) : void
      {
         if(param1 == null || _moderationManager == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1936 = param1.getParser();
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:_SafeCls_2046 = _loc2_.issueData;
         _moderationManager.issueManager.playSound(_loc3_);
         _moderationManager.issueManager.updateIssue(_loc3_);
      }
      
      private function onModeratorInit(param1:_SafeCls_1283) : void
      {
         var _loc4_:* = null;
         if(param1 == null || _moderationManager == null)
         {
            return;
         }
         var _loc3_:_SafeCls_1868 = param1.getParser();
         if(_loc3_ == null || _loc3_.data == null)
         {
            return;
         }
         var _loc2_:_SafeCls_2090 = _loc3_.data;
         var _loc6_:Array = _loc2_.issues;
         var _loc5_:Array = _loc2_.messageTemplates;
         for each(_loc4_ in _loc6_)
         {
            _moderationManager.issueManager.updateIssue(_loc4_);
         }
         _moderationManager.issueManager.updateIssueBrowser();
         _moderationManager.initMsg = _loc2_;
         _moderationManager.startPanel.show();
      }
      
      private function onModeratorToolPreferences(param1:_SafeCls_865) : void
      {
         var _loc2_:_SafeCls_1509 = null;
         if(_moderationManager && _moderationManager.issueManager)
         {
            _loc2_ = param1.getParser();
            _moderationManager.issueManager.setToolPreferences(_loc2_.windowX,_loc2_.windowY,_loc2_.windowHeight,_loc2_.windowWidth);
         }
      }
      
      private function onIssuePickFailed(param1:_SafeCls_635) : void
      {
         var alert:Boolean;
         var issues:Array;
         var retryEnabled:Boolean;
         var retryCount:int;
         var pickedAlready:Boolean;
         var event:_SafeCls_635 = param1;
         var parser:_SafeCls_1846 = event.getParser();
         if(parser == null)
         {
            return;
         }
         alert = true;
         issues = parser.issues;
         retryEnabled = parser.retryEnabled;
         retryCount = parser.retryCount;
         pickedAlready = _moderationManager.issueManager.issuePickFailed(issues);
         if(pickedAlready)
         {
            if(retryEnabled)
            {
               if(retryCount < 10)
               {
                  alert = false;
                  _moderationManager.issueManager.autoPick("pick failed retry",retryEnabled,retryCount);
               }
            }
         }
         if(alert)
         {
            _moderationManager.windowManager.alert("Error","Issue picking failed",0,function(param1:_SafeCls_5964, param2:_SafeCls_5966):void
            {
               param1.dispose();
            });
         }
      }
      
      private function onIssueDeleted(param1:_SafeCls_668) : void
      {
         if(param1 == null || _moderationManager == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1569 = param1.getParser();
         if(_loc2_ == null)
         {
            return;
         }
         _moderationManager.issueManager.removeIssue(_loc2_.issueId);
      }
      
      private function onUserInfo(param1:_SafeCls_544) : void
      {
         var _loc3_:_SafeCls_1373 = param1.getParser();
         _SafeCls_48.log("GOT USER INFO: " + _loc3_.data.userId + ", " + _loc3_.data.cautionCount);
         for each(var _loc2_ in _userInfoListeners)
         {
            _loc2_.onUserInfo(_loc3_.data);
         }
      }
      
      private function onRoomInfo(param1:_SafeCls_679) : void
      {
         var _loc2_:* = null;
         var _loc3_:_SafeCls_1916 = param1.getParser();
         for each(_loc2_ in _roomInfoListeners)
         {
            _loc2_.onRoomInfo(_loc3_.data);
         }
      }
      
      private function onCfhChatlog(param1:_SafeCls_341) : void
      {
         var _loc3_:_SafeCls_1535 = param1.getParser();
         var _loc2_:Array = [];
         _loc2_.push(_loc3_.data.chatRecord);
         var _loc4_:Dictionary = new Dictionary();
         _loc4_[_loc3_.data.callerUserId] = 0;
         _loc4_[_loc3_.data.reportedUserId] = 1;
         onChatlog("Call For Help Evidence #" + _loc3_.data.chatRecordId,3,_loc3_.data.callId,_loc2_,_loc4_);
      }
      
      private function onRoomChatlog(param1:_SafeCls_1046) : void
      {
         var _loc3_:_SafeCls_1923 = param1.getParser();
         var _loc2_:Array = [];
         _loc2_.push(_loc3_.data);
         var _loc4_:Dictionary = new Dictionary();
         onChatlog("Room Chatlog: " + _loc3_.data.roomName,4,_loc3_.data.roomId,_loc2_,_loc4_);
      }
      
      private function onUserChatlog(param1:_SafeCls_743) : void
      {
         var _loc2_:_SafeCls_1633 = param1.getParser();
         var _loc3_:Dictionary = new Dictionary();
         _loc3_[_loc2_.data.userId] = 0;
         onChatlog("User Chatlog: " + _loc2_.data.userName,5,_loc2_.data.userId,_loc2_.data.rooms,_loc3_);
      }
      
      private function onChatlog(param1:String, param2:int, param3:int, param4:Array, param5:Dictionary) : void
      {
         var _loc6_:Array = _chatlogListeners.concat();
         for each(var _loc7_ in _loc6_)
         {
            _loc7_.onChatlog(param1,param2,param3,param4,param5);
         }
      }
      
      private function onRoomVisits(param1:_SafeCls_1234) : void
      {
         var _loc2_:* = null;
         var _loc4_:_SafeCls_1571 = param1.getParser();
         var _loc3_:Array = _roomVisitsListeners.concat();
         for each(_loc2_ in _loc3_)
         {
            _loc2_.onRoomVisits(_loc4_.data);
         }
      }
      
      private function onRoomUserClassification(param1:_SafeCls_492) : void
      {
         var _loc9_:* = null;
         var _loc5_:_SafeCls_1469 = (param1 as _SafeCls_492).getParser();
         var _loc10_:_SafeCls_58 = _loc5_.classifiedUsernameMap;
         var _loc3_:_SafeCls_58 = _loc5_.classifiedUserTypeMap;
         var _loc7_:Array = [];
         for each(var _loc8_ in _loc10_.getKeys())
         {
            _loc7_.push(new UserClassificationData(_loc8_,_loc10_[_loc8_],_loc3_[_loc8_]));
         }
         var _loc2_:UserClassificationCtrl = new UserClassificationCtrl(_moderationManager,1);
         _loc2_.show();
         var _loc4_:Array = _SafeStr_9051.concat();
         for each(_loc9_ in _loc4_)
         {
            _loc9_.onUserClassification(1,_loc7_);
         }
      }
      
      private function onSanctions(param1:_SafeCls_874) : void
      {
         var _loc2_:_SafeCls_1502 = param1.getParser();
         _SafeCls_48.log("Got sanction data..." + [_loc2_.issueId,_loc2_.accountId,_loc2_.sanctionType]);
         _moderationManager.issueManager.updateSanctionData(_loc2_.issueId,_loc2_.accountId,_loc2_.sanctionType);
      }
      
      private function onCfhTopics(param1:_SafeCls_252) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:_SafeCls_1526 = param1.getParser();
         _loc2_ = _loc3_.callForHelpCategories;
         _moderationManager.cfhTopics = _loc2_;
      }
      
      private function onRoomEnter(param1:_SafeCls_674) : void
      {
         var _loc2_:* = null;
         var _loc3_:_SafeCls_1629 = param1.getParser();
         this._moderationManager.currentFlatId = _loc3_.guestRoomId;
         this._moderationManager.startPanel.guestRoomEntered(_loc3_);
         for each(_loc2_ in _roomEnterListeners)
         {
            _loc2_.onRoomChange();
         }
      }
      
      private function onRoomExit(param1:_SafeCls_816) : void
      {
         var _loc2_:* = null;
         this._moderationManager.currentFlatId = 0;
         this._moderationManager.startPanel.roomExited();
         for each(_loc2_ in _roomEnterListeners)
         {
            _loc2_.onRoomChange();
         }
      }
      
      private function onModeratorActionResult(param1:_SafeCls_565) : void
      {
         var _loc2_:_SafeCls_1618 = param1.getParser();
         _SafeCls_48.log("GOT MOD ACTION RESULT: " + _loc2_.userId + ", " + _loc2_.success);
         if(_loc2_.success)
         {
            _moderationManager.connection.send(new _SafeCls_497(_loc2_.userId));
         }
         else
         {
            _moderationManager.windowManager.alert("Alert","Moderation action failed. If you tried to ban a user, please check if the user is already banned.",0,onAlertClose);
         }
      }
      
      public function addUserInfoListener(param1:_SafeCls_6248) : void
      {
         _userInfoListeners.push(param1);
      }
      
      public function removeUserInfoListener(param1:_SafeCls_6248) : void
      {
         var _loc3_:Array = [];
         for each(var _loc2_ in _userInfoListeners)
         {
            if(_loc2_ != param1)
            {
               _loc3_.push(_loc2_);
            }
         }
         _userInfoListeners = _loc3_;
      }
      
      public function addRoomInfoListener(param1:RoomToolCtrl) : void
      {
         _roomInfoListeners.push(param1);
      }
      
      public function removeRoomInfoListener(param1:RoomToolCtrl) : void
      {
         var _loc2_:* = null;
         var _loc3_:Array = [];
         for each(_loc2_ in _roomInfoListeners)
         {
            if(_loc2_ != param1)
            {
               _loc3_.push(_loc2_);
            }
         }
         _roomInfoListeners = _loc3_;
      }
      
      public function addRoomEnterListener(param1:RoomToolCtrl) : void
      {
         _roomEnterListeners.push(param1);
      }
      
      public function removeRoomEnterListener(param1:RoomToolCtrl) : void
      {
         var _loc2_:* = null;
         var _loc3_:Array = [];
         for each(_loc2_ in _roomEnterListeners)
         {
            if(_loc2_ != param1)
            {
               _loc3_.push(_loc2_);
            }
         }
         _roomEnterListeners = _loc3_;
      }
      
      public function addRoomVisitsListener(param1:RoomVisitsCtrl) : void
      {
         _roomVisitsListeners.push(param1);
      }
      
      public function removeRoomVisitsListener(param1:RoomVisitsCtrl) : void
      {
         var _loc2_:* = null;
         var _loc3_:Array = [];
         for each(_loc2_ in _roomVisitsListeners)
         {
            if(_loc2_ != param1)
            {
               _loc3_.push(_loc2_);
            }
         }
         _roomVisitsListeners = _loc3_;
      }
      
      public function addChatlogListener(param1:_SafeCls_6226) : void
      {
         _chatlogListeners.push(param1);
      }
      
      public function removeChatlogListener(param1:_SafeCls_6226) : void
      {
         var _loc3_:Array = [];
         for each(var _loc2_ in _chatlogListeners)
         {
            if(_loc2_ != param1)
            {
               _loc3_.push(_loc2_);
            }
         }
         _chatlogListeners = _loc3_;
      }
      
      public function addUserClassificationListener(param1:UserClassificationCtrl) : void
      {
         _SafeStr_9051.push(param1);
      }
      
      public function removeUserClassificationListener(param1:UserClassificationCtrl) : void
      {
         var _loc2_:* = null;
         var _loc3_:Array = [];
         for each(_loc2_ in _SafeStr_9051)
         {
            if(_loc2_ != param1)
            {
               _loc3_.push(_loc2_);
            }
         }
         _roomVisitsListeners = _loc3_;
      }
      
      private function onAlertClose(param1:_SafeCls_5964, param2:_SafeCls_5966) : void
      {
         param1.dispose();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_252 = "_-a5"
 * @identifier _SafeCls_341 = "_-P1s"
 * @identifier _SafeCls_492 = "_-z1R"
 * @identifier _SafeCls_497 = "_-Ar"
 * @identifier _SafeCls_544 = "_-km"
 * @identifier _SafeCls_565 = "_-At"
 * @identifier _SafeCls_635 = "_-f17"
 * @identifier _SafeCls_668 = "_-61s"
 * @identifier _SafeCls_674 = "_-f1e"
 * @identifier _SafeCls_679 = "_-01o"
 * @identifier _SafeCls_743 = "_-k10"
 * @identifier _SafeCls_816 = "_-41H"
 * @identifier _SafeCls_865 = "_-AO"
 * @identifier _SafeCls_874 = "_-I26"
 * @identifier _SafeCls_1046 = "_-g1Z"
 * @identifier _SafeCls_1234 = "_-41y"
 * @identifier _SafeCls_1283 = "_-A22"
 * @identifier _SafeCls_1300 = "_-F1"
 * @identifier _SafeCls_1373 = "_-d7"
 * @identifier _SafeCls_1469 = "_-j1Q"
 * @identifier _SafeCls_1502 = "_-x1q"
 * @identifier _SafeCls_1509 = "_-Cf"
 * @identifier _SafeCls_1526 = "_-81e"
 * @identifier _SafeCls_1535 = "_-51V"
 * @identifier _SafeCls_1569 = "_-tu"
 * @identifier _SafeCls_1571 = "_-01M"
 * @identifier _SafeCls_1618 = "_-iw"
 * @identifier _SafeCls_1629 = "_-113"
 * @identifier _SafeCls_1633 = "_-E2v"
 * @identifier _SafeCls_1846 = "_-E1s"
 * @identifier _SafeCls_1868 = "_-52t"
 * @identifier _SafeCls_1916 = "_-kE"
 * @identifier _SafeCls_1923 = "_-51F"
 * @identifier _SafeCls_1936 = "_-c10"
 * @identifier _SafeCls_2046 = "_-B1R"
 * @identifier _SafeCls_2072 = "_-fv"
 * @identifier _SafeCls_2090 = "_-927"
 * @identifier _SafeCls_5964 = "_-H1p"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_6226 = "_-LK"
 * @identifier _SafeCls_6248 = "_-lP"
 * @identifier _SafePkg_172 = "_-l18"
 * @identifier _SafePkg_199 = "_-k1T"
 * @identifier _SafePkg_253 = "_-92W"
 * @identifier _SafePkg_301 = "_-AE"
 * @identifier _SafePkg_329 = "_-vg"
 * @identifier _SafePkg_493 = "_-CM"
 * @identifier _SafePkg_1374 = "_-PG"
 * @identifier _SafePkg_1424 = "_-t1y"
 * @identifier _SafePkg_1436 = "_-D2E"
 * @identifier _SafePkg_1470 = "_-LH"
 * @identifier _SafeStr_9051 = "_-J1r"
 */
