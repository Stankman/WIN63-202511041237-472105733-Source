package com.sulake.habbo.quest
{
   import _SafePkg_477._SafeCls_2039;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6080;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.communication.messages.outgoing.quest._SafeCls_937;
   import com.sulake.habbo.communication.messages.outgoing.quest._SafeCls_618;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   
   public class QuestTracker implements _SafeCls_47
   {
      
      private static const TRACKER_ANIMATION_STATUS_NONE:int = 0;
      
      private static const TRACKER_ANIMATION_STATUS_SLIDE_IN:int = 1;
      
      private static const TRACKER_ANIMATION_STATUS_SLIDE_OUT:int = 2;
      
      private static const TRACKER_ANIMATION_STATUS_COMPLETED_ANIMATION:int = 3;
      
      private static const TRACKER_ANIMATION_STATUS_PROGRESS_NUDGE:int = 4;
      
      private static const TRACKER_ANIMATION_STATUS_CLOSE_WAIT:int = 5;
      
      private static const TRACKER_ANIMATION_STATUS_PROMPT_ANIMATION:int = 6;
      
      private static const MAX_SUCCESS_FRAME:int = 6;
      
      private static const PROMPT_SEQUENCE_REPEATS:int = 4;
      
      private static const PROMPT_SEQUENCE_REPEATS_QUEST_OPEN:int = 2;
      
      private static const PROMPT_FRAME_LENGTH_IN_MSECS:int = 200;
      
      private static const PROMPT_DELAY_IN_MSECS:int = 10000;
      
      private static const PROMPT_DELAY_ON_QUEST_OPEN_IN_MSECS:int = 0;
      
      private static const NO_PROMPT_DELAY:int = -1;
      
      private static const PROGRESS_BAR_WIDTH:int = 162;
      
      private static const TRACKER_SLIDE_IN_SPEED:Number = 0.01;
      
      private static const TRACKER_SLIDE_OUT_SPEED:Number = 100;
      
      private static const COMPLETION_CLOSE_DELAY_IN_MSECS:int = 1000;
      
      private static const TOOLBAR_EXTENSION_ID_PREFIX:String = "quest_tracker_";
      
      private static const _SafeStr_10495:int = 10;
      
      private static var _SafeStr_9358:int = 0;
      
      private static const NUDGE_OFFSETS:Array = [-2,-3,-2,0,2,3,2,0,2,1,0,1];
      
      private static const _SafeStr_9225:Array = [1,1,2,2,3,3,4,4,5,5,6,6,4];
      
      private static const PROMPT_FRAMES:Array = ["a","b","c","d"];
      
      private static const PROGRESS_BAR_LOC:Point = new Point(10,87);
      
      private var _questEngine:HabboQuestEngine;
      
      private var _SafeStr_6701:_SafeCls_2039;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_7103:Timer;
      
      private var _SafeStr_7598:ProgressBar;
      
      private var _trackerAnimationStatus:int = 0;
      
      private var _SafeStr_7716:int = 0;
      
      private var _SafeStr_8665:int = 0;
      
      private var _successFrame:int = -1;
      
      private var _msecsUntilPrompt:int = -1;
      
      private var _promptFrame:int = -1;
      
      private var _msecsUntilNextPromptFrame:int;
      
      private var _SafeStr_8522:int;
      
      private var _SafeStr_9483:Boolean;
      
      private var _SafeStr_9998:Boolean;
      
      private var _SafeStr_7759:Boolean = false;
      
      private var _SafeStr_8623:uint = 4294967295;
      
      private var _SafeStr_8795:int;
      
      public function QuestTracker(param1:HabboQuestEngine)
      {
         super();
         _questEngine = param1;
         _SafeStr_8795 = _SafeStr_9358;
         _SafeStr_9358 += 1;
      }
      
      public function dispose() : void
      {
         if(_questEngine)
         {
            _questEngine.toolbar.extensionView.detachExtension("quest_tracker_" + _SafeStr_8795);
         }
         _questEngine = null;
         _SafeStr_6701 = null;
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_7103)
         {
            _SafeStr_7103.stop();
            _SafeStr_7103 = null;
         }
         if(_SafeStr_7598)
         {
            _SafeStr_7598.dispose();
            _SafeStr_7598 = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _questEngine == null;
      }
      
      public function onQuestCompleted(param1:_SafeCls_2039, param2:Boolean) : void
      {
         if(_window)
         {
            clearPrompt();
            _SafeStr_6701 = param1;
            _SafeStr_7716 = 0;
            refreshTrackerDetails();
            _successFrame = 0;
            _trackerAnimationStatus = 3;
            _SafeStr_9998 = !param2;
         }
      }
      
      public function onQuestCancelled() : void
      {
         _SafeStr_6701 = null;
         if(_window)
         {
            clearPrompt();
            _SafeStr_7598.refresh(0,100,-1,0);
            _trackerAnimationStatus = 2;
         }
      }
      
      public function startDefaultCampaign(param1:String) : void
      {
         var _loc2_:int = 0;
         var _loc3_:* = _questEngine.getInteger("new.identity",0) > 0;
         if(!_loc3_)
         {
            return;
         }
         if(_SafeStr_7103 == null && _loc3_ && param1 != "")
         {
            _loc2_ = _questEngine.getInteger("questing.startQuestDelayInSeconds",30);
            _SafeStr_7103 = new Timer(_loc2_ * 1000,1);
            _SafeStr_7103.addEventListener("timer",onStartQuestTimer);
            _SafeStr_7103.start();
            _SafeCls_48.log("Initialized start quest timer with period: " + _loc2_);
         }
      }
      
      public function onRoomExit() : void
      {
         if(_window != null && Boolean(_window.visible))
         {
            _window.findChildByName("more_info_txt").visible = false;
            _window.findChildByName("more_info_region").visible = false;
         }
      }
      
      public function onQuest(param1:_SafeCls_2039) : void
      {
         if(_SafeStr_7103 != null)
         {
            _SafeStr_7103.stop();
         }
         if(_SafeStr_8623 != 4294967295)
         {
            clearTimeout(_SafeStr_8623);
            _SafeStr_8623 = 4294967295;
         }
         var _loc2_:Boolean = _window && _window.visible;
         if(param1.waitPeriodSeconds > 0)
         {
            if(_loc2_)
            {
               setWindowVisible(false);
            }
            return;
         }
         _SafeStr_6701 = param1;
         prepareTrackerWindow();
         refreshTrackerDetails();
         refreshPromptFrames();
         setWindowVisible(true);
         hideSuccessFrames();
         if(_loc2_)
         {
            if(this._trackerAnimationStatus == 2)
            {
               this._trackerAnimationStatus = 1;
            }
            setupPrompt(_msecsUntilPrompt,4,false);
         }
         else
         {
            this._window.x = getOutScreenLocationX();
            this._trackerAnimationStatus = 1;
            setupPrompt(0,2,false);
         }
      }
      
      private function refreshPromptFrames() : void
      {
         var _loc1_:int = 0;
         if(!_questEngine.isQuestWithPrompts(_SafeStr_6701))
         {
            return;
         }
         _loc1_ = 0;
         while(_loc1_ < PROMPT_FRAMES.length)
         {
            _questEngine.setupPromptFrameImage(_window,_SafeStr_6701,PROMPT_FRAMES[_loc1_]);
            _loc1_++;
         }
      }
      
      private function prepareTrackerWindow() : void
      {
         if(this._window != null)
         {
            return;
         }
         _window = _SafeCls_5986(_questEngine.getXmlWindow("QuestTracker"));
         _window.findChildByName("more_info_region").procedure = onMoreInfo;
         hideSuccessFrames();
         _SafeStr_7598 = new ProgressBar(_questEngine,_SafeCls_5986(_window.findChildByName("content_cont")),162,"quests.tracker.progress",false,PROGRESS_BAR_LOC);
      }
      
      private function hideSuccessFrames() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 1;
         while(_loc1_ <= 6)
         {
            getSuccessFrame(_loc1_).visible = false;
            _loc1_++;
         }
      }
      
      private function hidePromptFrames() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < PROMPT_FRAMES.length)
         {
            getPromptFrame(PROMPT_FRAMES[_loc1_]).visible = false;
            _loc1_++;
         }
      }
      
      private function getSuccessFrame(param1:int) : _SafeCls_5959
      {
         return _window.findChildByName("success_pic_" + param1);
      }
      
      private function getPromptFrame(param1:String) : _SafeCls_5959
      {
         return _window.findChildByName("prompt_pic_" + param1);
      }
      
      private function refreshTrackerDetails() : void
      {
         _window.findChildByName("quest_header_txt").caption = _questEngine.localization.getLocalizationWithParams("quests.tracker.caption","","quest_name",_questEngine.getQuestName(_SafeStr_6701));
         _window.findChildByName("desc_txt").caption = _questEngine.getQuestDesc(_SafeStr_6701);
         _window.findChildByName("more_info_txt").visible = _questEngine.currentlyInRoom;
         _window.findChildByName("more_info_region").visible = _questEngine.currentlyInRoom;
         var _loc1_:int = Math.ceil(100 * _SafeStr_6701.completedSteps / _SafeStr_6701.totalSteps);
         _SafeStr_7598.refresh(_loc1_,100,_SafeStr_6701.id,0);
         _questEngine.setupQuestImage(_window,_SafeStr_6701);
      }
      
      private function onMoreInfo(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _questEngine.questController.questDetails.showDetails(_SafeStr_6701);
         }
      }
      
      public function forceWindowCloseAfterAnimationsFinished() : void
      {
         if(_trackerAnimationStatus == 0)
         {
            setWindowVisible(false);
            _SafeStr_7759 = false;
         }
         else
         {
            _SafeStr_7759 = true;
         }
      }
      
      public function update(param1:uint) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(_window == null)
         {
            return;
         }
         _SafeStr_7598.updateView(param1);
         switch(_trackerAnimationStatus)
         {
            case 0:
               if(_msecsUntilPrompt != -1)
               {
                  _msecsUntilPrompt -= param1;
                  if(_msecsUntilPrompt < 0)
                  {
                     _msecsUntilPrompt = -1;
                     if(_SafeStr_6701 != null && _questEngine.isQuestWithPrompts(_SafeStr_6701))
                     {
                        if(_SafeStr_9483)
                        {
                           startNudge();
                           break;
                        }
                        _trackerAnimationStatus = 6;
                        _promptFrame = 0;
                        _msecsUntilNextPromptFrame = 200;
                     }
                  }
               }
               break;
            case 1:
               _loc4_ = getDefaultLocationX();
               _loc2_ = _window.x - _loc4_;
               if(_loc2_ > 0)
               {
                  _loc3_ = Math.max(1,Math.round(_loc2_ * param1 * 0.01));
                  _window.x -= _loc3_;
                  break;
               }
               _trackerAnimationStatus = 0;
               _window.x = _loc4_;
               break;
            case 2:
               _loc4_ = getOutScreenLocationX();
               _loc2_ = _window.width - _window.x;
               if(_loc2_ > 0)
               {
                  _loc3_ = Math.max(1,Math.round(param1 * 100 / _loc2_));
                  _window.x += _loc3_;
                  break;
               }
               _trackerAnimationStatus = 0;
               _window.x = _loc4_;
               setWindowVisible(false);
               break;
            case 3:
               hideSuccessFrames();
               getSuccessFrame(_SafeStr_9225[_successFrame]).visible = true;
               _successFrame = _successFrame + 1;
               if(_successFrame >= _SafeStr_9225.length)
               {
                  _trackerAnimationStatus = 5;
                  _SafeStr_8665 = 1000;
               }
               break;
            case 4:
               if(_SafeStr_7716 >= NUDGE_OFFSETS.length - 1)
               {
                  _window.x = getDefaultLocationX();
                  _trackerAnimationStatus = 0;
                  setupPrompt(10000,2,false);
                  break;
               }
               _window.x = getDefaultLocationX() + NUDGE_OFFSETS[_SafeStr_7716];
               _SafeStr_7716 = _SafeStr_7716 + 1;
               break;
            case 5:
               _SafeStr_8665 -= param1;
               if(_SafeStr_8665 < 0)
               {
                  _trackerAnimationStatus = 0;
                  if(_SafeStr_9998 && !_SafeStr_7759)
                  {
                     _SafeStr_8623 = setTimeout(onNewQuestNotReceived,600);
                     _questEngine.send(new _SafeCls_618());
                     break;
                  }
                  setWindowVisible(false);
                  _SafeStr_7759 = false;
               }
               break;
            case 6:
               setQuestImageVisible(false);
               hidePromptFrames();
               _msecsUntilNextPromptFrame -= param1;
               getPromptFrame(PROMPT_FRAMES[_promptFrame]).visible = true;
               if(_msecsUntilNextPromptFrame < 0)
               {
                  _msecsUntilNextPromptFrame = 200;
                  _promptFrame = _promptFrame + 1;
                  if(_promptFrame >= PROMPT_FRAMES.length)
                  {
                     _promptFrame = 0;
                     _SafeStr_8522 = _SafeStr_8522 - 1;
                     if(_SafeStr_8522 < 1)
                     {
                        setupPrompt(10000,2,true);
                        _trackerAnimationStatus = 0;
                     }
                  }
               }
         }
      }
      
      private function onNewQuestNotReceived() : void
      {
         setWindowVisible(false);
         _SafeStr_7759 = false;
      }
      
      private function getDefaultLocationX() : int
      {
         return 0;
      }
      
      private function getOutScreenLocationX() : int
      {
         return _window.width + 10;
      }
      
      private function onStartQuestTimer(param1:TimerEvent) : void
      {
         if(this.hasBlockingWindow())
         {
            _SafeCls_48.log("Quest start blocked. Waiting some more");
            _SafeStr_7103.reset();
            _SafeStr_7103.start();
         }
         else
         {
            _questEngine.questController.questDetails.openForNextQuest = _questEngine.getBoolean("questing.showDetailsForNextQuest");
            _questEngine.send(new _SafeCls_937(_questEngine.questController.getDefaultCampaign()));
         }
      }
      
      private function hasBlockingWindow() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:_SafeCls_6080 = null;
         _loc2_ = 0;
         while(_loc2_ <= 2)
         {
            _loc1_ = _questEngine.windowManager.getDesktop(_loc2_);
            if(_loc1_ != null && hasBlockingWindowInLayer(_loc1_))
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      private function hasBlockingWindowInLayer(param1:_SafeCls_5986) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:_SafeCls_5959 = null;
         while(_loc3_ < param1.numChildren)
         {
            _loc2_ = param1.getChildAt(_loc3_);
            if(_loc2_ != null && _loc2_.visible)
            {
               if(_loc2_ as _SafeCls_6138 != null)
               {
                  if(_loc2_.name != "mod_start_panel" && _loc2_.name != "_frame")
                  {
                     return true;
                  }
               }
               else if(_loc2_.name == "welcome_screen")
               {
                  return true;
               }
            }
            _loc3_++;
         }
         return false;
      }
      
      private function setQuestImageVisible(param1:Boolean) : void
      {
         _window.findChildByName("quest_pic_bitmap").visible = param1;
      }
      
      private function clearPrompt() : void
      {
         setupPrompt(-1,0,false);
      }
      
      private function setupPrompt(param1:int, param2:int, param3:Boolean) : void
      {
         setQuestImageVisible(true);
         hidePromptFrames();
         _msecsUntilPrompt = param1;
         _SafeStr_8522 = param2;
         _SafeStr_9483 = param3;
      }
      
      private function startNudge() : void
      {
         _SafeStr_7716 = 0;
         _trackerAnimationStatus = 4;
      }
      
      private function setWindowVisible(param1:Boolean) : void
      {
         _window.visible = param1;
         if(!param1)
         {
            _questEngine.toolbar.extensionView.detachExtension("quest_tracker_" + _SafeStr_8795);
         }
         else
         {
            _questEngine.toolbar.extensionView.attachExtension("quest_tracker_" + _SafeStr_8795,_window);
         }
      }
      
      public function get campaignChainCode() : String
      {
         if(_SafeStr_6701 == null)
         {
            return null;
         }
         return _SafeStr_6701.campaignChainCode;
      }
      
      public function get canBeDisposed() : Boolean
      {
         if(_SafeStr_6701 == null)
         {
            return true;
         }
         if(_window && !_window.visible && _trackerAnimationStatus == 0)
         {
            return true;
         }
         return false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_618 = "_-tk"
 * @identifier _SafeCls_937 = "_-A2o"
 * @identifier _SafeCls_2039 = "_-A2l"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6080 = "_-jE"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafePkg_477 = "_-U1I"
 * @identifier _SafeStr_6701 = "_-b0"
 * @identifier _SafeStr_7103 = "_-K2s"
 * @identifier _SafeStr_7598 = "_-s8"
 * @identifier _SafeStr_7716 = "_-J13"
 * @identifier _SafeStr_7759 = "_-02G"
 * @identifier _SafeStr_8522 = "_-L2b"
 * @identifier _SafeStr_8623 = "_-w1h"
 * @identifier _SafeStr_8665 = "_-629"
 * @identifier _SafeStr_8795 = "_-GS"
 * @identifier _SafeStr_9225 = "_-4G"
 * @identifier _SafeStr_9358 = "_-N"
 * @identifier _SafeStr_9483 = "_-21a"
 * @identifier _SafeStr_9998 = "_-Pw"
 * @identifier _SafeStr_10495 = "_-r1d"
 */
