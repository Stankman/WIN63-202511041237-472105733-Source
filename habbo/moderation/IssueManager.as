package com.sulake.habbo.moderation
{
   import _SafePkg_253._SafeCls_2070;
   import _SafePkg_253._SafeCls_2072;
   import _SafePkg_1374._SafeCls_2046;
   import _SafePkg_329._SafeCls_475;
   import _SafePkg_329._SafeCls_1029;
   import _SafePkg_329._SafeCls_1277;
   import _SafePkg_329._SafeCls_973;
   import _SafePkg_329._SafeCls_666;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.habbo.utils.StringUtil;
   import flash.events.Event;
   import flash.utils.Timer;
   
   public class IssueManager
   {
      
      public static const _SafeStr_10853:String = "issue_bundle_open";
      
      public static const BUNDLE_MY:String = "issue_bundle_my";
      
      public static const _SafeStr_10728:String = "issue_bundle_picked";
      
      public static const PRIORITY_UPDATE_INTERVAL_MS:int = 15000;
      
      public static const RESOLUTION_USELESS:int = 1;
      
      public static const RESOLUTION_RESOLVED:int = 3;
      
      private var _moderationManager:ModerationManager;
      
      private var _SafeStr_7563:IssueBrowser;
      
      private var _SafeStr_2429:_SafeCls_58;
      
      private var _SafeStr_6675:_SafeCls_58;
      
      private var _SafeStr_8013:_SafeCls_58;
      
      private var _SafeStr_7573:Array;
      
      private var _SafeStr_8093:Array;
      
      private var _issueHandlers:_SafeCls_58;
      
      private var _SafeStr_9053:_SafeCls_58;
      
      private var _SafeStr_9722:int = 1;
      
      private var _SafeStr_10152:int;
      
      private var _SafeStr_9297:Timer;
      
      private var _SafeStr_9081:int;
      
      private var _SafeStr_2543:int;
      
      private var _SafeStr_2561:int;
      
      private var _windowWidth:int;
      
      private var _SafeStr_2674:int;
      
      private var _SafeStr_9959:Vector.<_SafeCls_2072>;
      
      public function IssueManager(param1:ModerationManager)
      {
         super();
         _moderationManager = param1;
         _SafeStr_2429 = new _SafeCls_58();
         _SafeStr_6675 = new _SafeCls_58();
         _SafeStr_8013 = new _SafeCls_58();
         _SafeStr_7563 = new IssueBrowser(this,_moderationManager.windowManager,_moderationManager.assets);
         _SafeStr_7573 = [];
         _SafeStr_8093 = [];
         _issueHandlers = new _SafeCls_58();
         _SafeStr_9053 = new _SafeCls_58();
         _SafeStr_10152 = _moderationManager.getInteger("chf.score.updatefactor",60);
         _SafeStr_9081 = _moderationManager.getInteger("max.call_for_help.results",200);
         _SafeStr_9297 = new Timer(15000,0);
         _SafeStr_9297.addEventListener("timer",updateIssueBrowser);
         _SafeStr_9297.start();
      }
      
      public function get issueListLimit() : int
      {
         return _SafeStr_9081;
      }
      
      public function init() : void
      {
         _SafeStr_7563.show();
      }
      
      public function pickBundle(param1:int, param2:String, param3:Boolean = false, param4:int = 0) : void
      {
         var _loc5_:IssueBundle = _SafeStr_6675.getValue(param1) as IssueBundle;
         if(_loc5_ == null)
         {
            return;
         }
         sendPick(_loc5_.getIssueIds(),param3,param4,param2);
         _SafeStr_7573 = _SafeStr_7573.concat(_loc5_.getIssueIds());
      }
      
      public function autoPick(param1:String, param2:Boolean = false, param3:int = 0) : void
      {
         var _loc4_:* = null;
         var _loc6_:* = null;
         var _loc5_:Array = _SafeStr_6675.getValues();
         for each(_loc6_ in _loc5_)
         {
            if(_loc6_.state == 1 && (_loc4_ == null || isBundleHigherPriorityOrOlder(_loc6_,_loc4_)))
            {
               _loc4_ = _loc6_;
            }
         }
         if(_loc4_ == null)
         {
            return;
         }
         pickBundle(_loc4_.id,param1,param2,param3);
      }
      
      private function isBundleHigherPriorityOrOlder(param1:IssueBundle, param2:IssueBundle) : Boolean
      {
         if(param1.highestPriority < param2.highestPriority)
         {
            return true;
         }
         return param1.highestPriority == param2.highestPriority && param1.issueAgeInMilliseconds < param2.issueAgeInMilliseconds;
      }
      
      public function releaseAll() : void
      {
         var _loc3_:* = null;
         if(_SafeStr_6675 == null)
         {
            return;
         }
         var _loc1_:int = _moderationManager.sessionDataManager.userId;
         var _loc2_:Array = [];
         for each(_loc3_ in _SafeStr_6675)
         {
            if(_loc3_.state == 2 && _loc3_.pickerUserId == _loc1_)
            {
               _loc2_ = _loc2_.concat(_loc3_.getIssueIds());
            }
         }
         sendRelease(_loc2_);
      }
      
      public function releaseBundle(param1:int) : void
      {
         if(_SafeStr_6675 == null)
         {
            return;
         }
         var _loc2_:IssueBundle = _SafeStr_6675.getValue(param1) as IssueBundle;
         if(_loc2_ == null)
         {
            return;
         }
         sendRelease(_loc2_.getIssueIds());
      }
      
      private function sendRelease(param1:Array) : void
      {
         if(param1 == null || param1.length == 0 || _moderationManager == null || _moderationManager.connection == null)
         {
            return;
         }
         _moderationManager.connection.send(new _SafeCls_475(param1));
         _SafeStr_8093 = _SafeStr_8093.concat(param1);
      }
      
      public function playSound(param1:_SafeCls_2046) : void
      {
         if(_SafeStr_2429[param1.issueId] != null)
         {
            return;
         }
         if(_SafeStr_7563 == null || !_SafeStr_7563.isOpen())
         {
            _moderationManager.soundManager.playSound("HBST_call_for_help");
         }
      }
      
      public function updateIssue(param1:_SafeCls_2046) : void
      {
         var _loc9_:* = null;
         var _loc3_:* = null;
         var _loc4_:Array = null;
         var _loc5_:Boolean = false;
         var _loc7_:* = null;
         var _loc8_:int = 0;
         if(param1 == null)
         {
            return;
         }
         _SafeStr_2429.remove(param1.issueId);
         _SafeStr_2429.add(param1.issueId,param1);
         var _loc6_:int = _SafeStr_8013.getValue(param1.issueId);
         if(_loc6_ != 0)
         {
            _loc9_ = _SafeStr_6675.getValue(_loc6_) as IssueBundle;
            if(_loc9_ != null)
            {
               if(_loc9_.matches(param1))
               {
                  _loc9_.updateIssue(param1);
               }
               else
               {
                  _loc9_.removeIssue(param1.issueId);
                  if(_loc9_.getIssueCount() == 0)
                  {
                     _SafeStr_6675.remove(_loc9_.id);
                     removeHandler(_loc9_.id);
                  }
                  _SafeStr_8013.remove(param1.issueId);
                  _loc9_ = null;
               }
            }
         }
         if(param1.state == 3)
         {
            _SafeStr_2429.remove(param1.issueId);
            return;
         }
         if(_loc9_ == null)
         {
            for each(_loc3_ in _SafeStr_6675)
            {
               if(_loc3_.matches(param1))
               {
                  _loc9_ = _loc3_;
                  _loc9_.updateIssue(param1);
                  _SafeStr_8013.add(param1.issueId,_loc9_.id);
                  break;
               }
            }
         }
         if(_loc9_ == null)
         {
            _loc6_ = _SafeStr_9722++;
            _loc9_ = new IssueBundle(_loc6_,param1);
            _SafeStr_8013.add(param1.issueId,_loc6_);
            _SafeStr_6675.add(_loc6_,_loc9_);
         }
         if(_loc9_ == null)
         {
            return;
         }
         if(_SafeStr_7573.indexOf(param1.issueId) != -1)
         {
            handleBundle(_loc9_.id);
            var _loc2_:int = _moderationManager.sessionDataManager.userId;
            if(0 != param1.pickerUserId)
            {
               if(param1.state == 2)
               {
                  unhandleBundle(_loc9_.id);
               }
            }
         }
         if(param1.state == 1)
         {
            _loc4_ = getBundles("issue_bundle_my");
            _loc5_ = false;
            for each(_loc7_ in _loc4_)
            {
               if(_loc7_.matches(param1,true))
               {
                  _loc5_ = true;
                  break;
               }
            }
            _loc8_ = int(_SafeStr_8093.indexOf(param1.issueId));
            if(_loc8_ == -1 && _loc5_)
            {
               sendPick([param1.issueId],false,0,"matches bundle with issue: " + _loc7_.getHighestPriorityIssue().issueId);
            }
            else
            {
               _SafeStr_8093.splice(_loc8_,1);
            }
         }
         updateHandler(_loc9_.id);
         _SafeStr_7563.update();
      }
      
      public function updateIssueBrowser(param1:Event = null) : void
      {
         if(_moderationManager == null)
         {
            return;
         }
         if(_SafeStr_7563 != null)
         {
            _SafeStr_7563.update();
         }
      }
      
      private function updateHandler(param1:int) : void
      {
         var _loc2_:IIssueHandler = _issueHandlers.getValue(param1);
         if(_loc2_ != null)
         {
            _loc2_.updateIssuesAndMessages();
         }
      }
      
      public function removeHandler(param1:int) : void
      {
         var _loc2_:IIssueHandler = _issueHandlers.remove(param1);
         if(_loc2_ != null)
         {
            _loc2_.dispose();
            _loc2_ = null;
         }
      }
      
      public function addModActionView(param1:int, param2:ModActionCtrl) : void
      {
         _SafeStr_9053.add(param1,param2);
      }
      
      public function removeModActionView(param1:int) : void
      {
         _SafeStr_9053.remove(param1);
      }
      
      public function removeIssue(param1:int) : void
      {
         if(_SafeStr_2429 == null)
         {
            return;
         }
         var _loc2_:int = _SafeStr_8013.getValue(param1);
         if(_loc2_ != 0)
         {
            var _loc3_:IssueBundle = _SafeStr_6675.getValue(_loc2_) as IssueBundle;
         }
         _SafeStr_2429.remove(param1);
         _SafeStr_7563.update();
      }
      
      public function getBundles(param1:String) : Array
      {
         var _loc4_:* = null;
         if(_SafeStr_6675 == null)
         {
            return [];
         }
         var _loc3_:Array = [];
         var _loc2_:int = _moderationManager.sessionDataManager.userId;
         for each(_loc4_ in _SafeStr_6675)
         {
            switch(param1)
            {
               case "issue_bundle_open":
                  if(_loc4_.state == 1)
                  {
                     _loc3_.push(_loc4_);
                  }
                  break;
               case "issue_bundle_my":
                  if(_loc4_.state == 2 && _loc4_.pickerUserId == _loc2_)
                  {
                     _loc3_.push(_loc4_);
                  }
                  break;
               case "issue_bundle_picked":
                  if(_loc4_.state == 2 && _loc4_.pickerUserId != _loc2_)
                  {
                     _loc3_.push(_loc4_);
                  }
            }
         }
         return _loc3_;
      }
      
      public function handleBundle(param1:int) : void
      {
         var _loc5_:IssueBundle = _SafeStr_6675.getValue(param1) as IssueBundle;
         if(_loc5_ == null)
         {
            return;
         }
         var _loc4_:IIssueHandler = new IssueHandler(_moderationManager,_loc5_,_SafeStr_9959,_SafeStr_2543,_SafeStr_2561,_windowWidth,_SafeStr_2674);
         _moderationManager.windowTracker.show(_loc4_ as ITrackedWindow,null,false,false,false,true,_SafeStr_2543,_SafeStr_2561,_windowWidth,_SafeStr_2674);
         removeHandler(param1);
         _issueHandlers.add(param1,_loc4_);
         var _loc2_:Array = [];
         for each(var _loc3_ in _SafeStr_7573)
         {
            if(!_loc5_.contains(_loc3_))
            {
               _loc2_ = _loc2_.concat(_loc3_);
            }
         }
         _SafeStr_7573 = _loc2_;
      }
      
      public function unhandleBundle(param1:int) : void
      {
         var _loc3_:IssueBundle = _SafeStr_6675.getValue(param1) as IssueBundle;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:ITrackedWindow = _issueHandlers.remove(param1);
         if(_loc2_ != null)
         {
            _loc2_.dispose();
         }
      }
      
      public function closeBundle(param1:int, param2:int) : void
      {
         var _loc3_:IssueBundle = _SafeStr_6675.getValue(param1) as IssueBundle;
         if(_loc3_ == null)
         {
            return;
         }
         sendClose(_loc3_.getIssueIds(),param2);
      }
      
      public function closeDefaultAction(param1:int, param2:int) : void
      {
         var _loc6_:IssueBundle = _SafeStr_6675.getValue(param1) as IssueBundle;
         if(_loc6_ == null)
         {
            return;
         }
         var _loc5_:int = _loc6_.getHighestPriorityIssue().issueId;
         var _loc4_:Array = [];
         for each(var _loc3_ in _loc6_.getIssueIds())
         {
            if(_loc3_ != _loc5_)
            {
               _loc4_.push(_loc3_);
            }
         }
         sendCloseDefaultAction(_loc5_,_loc4_,param2);
      }
      
      public function requestSanctionData(param1:int, param2:int) : void
      {
         var _loc3_:IssueBundle = _SafeStr_6675.getValue(param1) as IssueBundle;
         if(_loc3_ == null)
         {
            return;
         }
         if(_loc3_.getHighestPriorityIssue() != null)
         {
            _moderationManager.connection.send(new _SafeCls_973(_loc3_.getHighestPriorityIssue().issueId,-1,param2));
         }
      }
      
      public function requestSanctionDataForAccount(param1:int, param2:int) : void
      {
         _moderationManager.connection.send(new _SafeCls_973(-1,param1,param2));
      }
      
      public function updateSanctionData(param1:int, param2:int, param3:_SafeCls_2070) : void
      {
         var _loc4_:IIssueHandler = null;
         var _loc5_:ModActionCtrl = null;
         var _loc6_:String = param3.name + (param3.avatarOnly ? " (avatar) " : " ");
         if(param3.sanctionLengthInHours > 24)
         {
            _loc6_ += param3.sanctionLengthInHours / 24 + " days";
         }
         else
         {
            _loc6_ += param3.sanctionLengthInHours + "h";
         }
         if(!StringUtil.isEmpty(param3.tradeLockInfo))
         {
            _loc6_ += " & " + param3.tradeLockInfo;
         }
         if(!StringUtil.isEmpty(param3.machineBanInfo))
         {
            _loc6_ += " & " + param3.machineBanInfo;
         }
         if(param1 > 0)
         {
            for each(var _loc7_ in _SafeStr_6675)
            {
               if(_loc7_.contains(param1))
               {
                  _loc4_ = _issueHandlers.getValue(_loc7_.id);
                  if(_loc4_ != null)
                  {
                     _loc4_.showDefaultSanction(param2,_loc6_);
                  }
               }
            }
         }
         else
         {
            _loc5_ = _SafeStr_9053.getValue(param2);
            if(_loc5_ != null)
            {
               _loc5_.showDefaultSanction(param2,_loc6_);
            }
         }
      }
      
      private function sendClose(param1:Array, param2:int) : void
      {
         if(param1 == null || _moderationManager == null || _moderationManager.connection == null)
         {
            return;
         }
         _moderationManager.connection.send(new _SafeCls_666(param1,param2));
      }
      
      private function sendPick(param1:Array, param2:Boolean, param3:int, param4:String) : void
      {
         if(param1 == null || _moderationManager == null || _moderationManager.connection == null)
         {
            return;
         }
         _moderationManager.connection.send(new _SafeCls_1277(param1,param2,param3,param4));
      }
      
      private function sendCloseDefaultAction(param1:int, param2:Array, param3:int) : void
      {
         _moderationManager.connection.send(new _SafeCls_1029(param1,param2,param3));
      }
      
      public function autoHandle(param1:int) : void
      {
         var _loc3_:* = null;
         var _loc5_:* = null;
         var _loc4_:Array = _SafeStr_6675.getValues();
         var _loc2_:int = _moderationManager.sessionDataManager.userId;
         for each(_loc5_ in _loc4_)
         {
            if(_loc5_.state == 2 && _loc5_.pickerUserId == _loc2_ && _loc5_.id != param1 && (_loc3_ == null || _loc5_.highestPriority < _loc3_.highestPriority))
            {
               _loc3_ = _loc5_;
            }
         }
         if(_loc3_ == null)
         {
            autoPick("issue manager pick next");
            return;
         }
         handleBundle(_loc3_.id);
      }
      
      public function issuePickFailed(param1:Array) : Boolean
      {
         var _loc6_:* = null;
         var _loc4_:int = 0;
         var _loc10_:String = null;
         var _loc2_:int = 0;
         var _loc13_:* = null;
         var _loc5_:* = null;
         var _loc11_:Array = null;
         var _loc12_:int = 0;
         var _loc8_:int = 0;
         var _loc3_:IIssueHandler = null;
         if(!param1)
         {
            return false;
         }
         var _loc7_:Boolean = false;
         var _loc9_:int = _moderationManager.sessionDataManager.userId;
         for each(_loc6_ in param1)
         {
            _loc4_ = _loc6_.issueId;
            _loc10_ = _loc6_.pickerUserName;
            _loc2_ = _loc6_.pickerUserId;
            if(_loc2_ != -1 && _loc2_ != _loc9_)
            {
               _loc7_ = true;
            }
            _loc13_ = null;
            for each(_loc5_ in _SafeStr_6675)
            {
               _loc11_ = _loc5_.getIssueIds();
               if(_loc11_ != null)
               {
                  for each(_loc12_ in _loc11_)
                  {
                     if(_loc4_ == _loc12_)
                     {
                        _loc13_ = _loc5_;
                        break;
                     }
                  }
               }
            }
            if(_loc13_ != null)
            {
               _loc8_ = _loc13_.id;
               _loc3_ = _issueHandlers.getValue(_loc8_);
               if(_loc3_ != null)
               {
                  _loc3_.dispose();
               }
               releaseBundle(_loc8_);
            }
         }
         return _loc7_;
      }
      
      public function setToolPreferences(param1:int, param2:int, param3:int, param4:int) : void
      {
         _SafeStr_2543 = param1;
         _SafeStr_2561 = param2;
         _SafeStr_2674 = param3;
         _windowWidth = param4;
      }
      
      public function setCfhTopics(param1:Vector.<_SafeCls_2072>) : void
      {
         this._SafeStr_9959 = param1;
      }
      
      public function getCfhTopics() : Vector.<_SafeCls_2072>
      {
         return _SafeStr_9959;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_475 = "_-F14"
 * @identifier _SafeCls_666 = "_-uR"
 * @identifier _SafeCls_973 = "_-k1y"
 * @identifier _SafeCls_1029 = "_-Nj"
 * @identifier _SafeCls_1277 = "_-h1Q"
 * @identifier _SafeCls_2046 = "_-B1R"
 * @identifier _SafeCls_2070 = "_-XF"
 * @identifier _SafeCls_2072 = "_-fv"
 * @identifier _SafePkg_253 = "_-92W"
 * @identifier _SafePkg_329 = "_-vg"
 * @identifier _SafePkg_1374 = "_-PG"
 * @identifier _SafeStr_2429 = "_-O2M"
 * @identifier _SafeStr_2543 = "_-A1X"
 * @identifier _SafeStr_2561 = "_-k15"
 * @identifier _SafeStr_2674 = "_-pA"
 * @identifier _SafeStr_6675 = "_-e18"
 * @identifier _SafeStr_7563 = "_-N1d"
 * @identifier _SafeStr_7573 = "_-q1T"
 * @identifier _SafeStr_8013 = "_-N14"
 * @identifier _SafeStr_8093 = "_-82g"
 * @identifier _SafeStr_9053 = "_-G1v"
 * @identifier _SafeStr_9081 = "_-12O"
 * @identifier _SafeStr_9297 = "_-21b"
 * @identifier _SafeStr_9722 = "_-aJ"
 * @identifier _SafeStr_9959 = "_-Y1X"
 * @identifier _SafeStr_10152 = "_-M1R"
 * @identifier _SafeStr_10728 = "_-C2W"
 * @identifier _SafeStr_10853 = "_-Vj"
 */
