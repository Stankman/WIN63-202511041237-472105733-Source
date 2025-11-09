package com.sulake.habbo.ui.widget.wordquiz
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components._SafeCls_6057;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.session._SafeCls_6113;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.handler.WordQuizWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.ui.widget.events.RoomWidgetWordQuizUpdateEvent;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetPollMessage;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.events.IEventDispatcher;
   import flash.events.TimerEvent;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   
   public class WordQuizWidget extends RoomWidgetBase
   {
      
      private static const ASSET_NAME_LIKE:String = "wordquiz_like_xml";
      
      private static const ASSET_NAME_DISLIKE:String = "wordquiz_unlike_xml";
      
      private static const SIGN_FADE_IN_TIME:int = 750;
      
      private static const SIGN_FADE_OUT_TIME:int = 750;
      
      private static const UPDATE_FREQUENCY:int = 40;
      
      public static const VALUE_KEY_DISLIKE:String = "0";
      
      public static const VALUE_KEY_LIKE:String = "1";
      
      private var _SafeStr_6543:WordQuizView;
      
      private var _SafeStr_9334:Timer;
      
      private var _SafeStr_7041:Timer;
      
      private var _SafeStr_6821:Timer;
      
      private var _SafeStr_9857:int = 0;
      
      private var _showResultTime:int;
      
      private var _countdown:int = 0;
      
      private var _SafeStr_2665:int;
      
      private var _SafeStr_2162:Dictionary;
      
      private var _SafeStr_10096:int;
      
      private var _showSignCounters:Dictionary = new Dictionary();
      
      private var _answerWindows:Vector.<_SafeCls_5986> = new Vector.<_SafeCls_5986>(0);
      
      private var _SafeStr_8561:Vector.<_SafeCls_5986> = new Vector.<_SafeCls_5986>(0);
      
      private var _SafeStr_8455:Vector.<_SafeCls_5986> = new Vector.<_SafeCls_5986>(0);
      
      private var _SafeStr_9099:Boolean;
      
      public function WordQuizWidget(param1:IRoomWidgetHandler, param2:_SafeCls_4295, param3:_SafeCls_55, param4:_SafeCls_52)
      {
         super(handler,param2,param3,param4);
         _SafeStr_6562 = param1;
         _SafeStr_6543 = new WordQuizView(this);
         _showResultTime = handler.container.config.getInteger("poll.word.quiz.answer.bubble.seconds",3) * 1000;
      }
      
      override public function get mainWindow() : _SafeCls_5959
      {
         return _SafeStr_6543 ? _SafeStr_6543.mainWindow : null;
      }
      
      override public function registerUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.addEventListener("RWPUW_NEW_QUESTION",newQuestion);
         param1.addEventListener("RWPUW_QUESTION_ANSWERED",answeredQuestion);
         param1.addEventListener("RWPUW_QUESION_FINSIHED",questionFinished);
         super.registerUpdateEvents(param1);
      }
      
      override public function unregisterUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.removeEventListener("RWPUW_NEW_QUESTION",newQuestion);
         param1.removeEventListener("RWPUW_QUESTION_ANSWERED",answeredQuestion);
         param1.removeEventListener("RWPUW_QUESION_FINSIHED",questionFinished);
         super.unregisterUpdateEvents(param1);
      }
      
      public function get handler() : WordQuizWidgetHandler
      {
         return _SafeStr_6562 as WordQuizWidgetHandler;
      }
      
      override public function dispose() : void
      {
         var _loc2_:_SafeCls_5986 = null;
         var _loc1_:int = 0;
         if(disposed)
         {
            return;
         }
         if(_SafeStr_6543)
         {
            _SafeStr_6543.dispose();
            _SafeStr_6543 = null;
         }
         if(_SafeStr_9334)
         {
            _SafeStr_9334.reset();
            _SafeStr_9334 = null;
         }
         if(_SafeStr_7041)
         {
            _SafeStr_7041.reset();
            _SafeStr_7041 = null;
         }
         if(_SafeStr_6821)
         {
            _SafeStr_6821.reset();
            _SafeStr_6821 = null;
         }
         if(windowManager)
         {
            if(_answerWindows)
            {
               _loc1_ = 0;
               while(_loc1_ < _answerWindows.length)
               {
                  _loc2_ = _answerWindows[_loc1_] as _SafeCls_5986;
                  if(_loc2_)
                  {
                     windowManager.removeWindow(_loc2_.name);
                  }
                  _loc1_++;
               }
            }
            for each(_loc2_ in _SafeStr_8561)
            {
               _loc2_.destroy();
            }
            _SafeStr_8561.length = 0;
            for each(_loc2_ in _SafeStr_8455)
            {
               _loc2_.destroy();
            }
            _SafeStr_8455.length = 0;
         }
         super.dispose();
      }
      
      private function newQuestion(param1:RoomWidgetWordQuizUpdateEvent) : void
      {
         _SafeStr_2665 = param1.id;
         _SafeStr_2162 = param1.question;
         _SafeStr_9099 = false;
         _showSignCounters = new Dictionary();
         showNewQuestion(_SafeStr_2162,param1.duration);
      }
      
      private function questionFinished(param1:RoomWidgetWordQuizUpdateEvent) : void
      {
         var _loc2_:int = 0;
         clearTimers();
         if(_SafeStr_6543 && _SafeStr_2162 && _SafeStr_2162.id == param1.questionId)
         {
            _SafeStr_6543.displayResults(param1.answerCounts);
         }
         _loc2_ = 0;
         while(_loc2_ < _answerWindows.length)
         {
            poolWindow(_answerWindows[_loc2_].name);
            _loc2_++;
         }
         _answerWindows.length = 0;
      }
      
      private function poolWindow(param1:String) : void
      {
         if(windowManager == null)
         {
            return;
         }
         windowManager.removeWindow(param1);
      }
      
      private function answeredQuestion(param1:RoomWidgetWordQuizUpdateEvent) : void
      {
         var _loc7_:_SafeCls_5986 = null;
         if(_SafeStr_6543)
         {
            _SafeStr_6543.updateResults(param1.answerCounts);
         }
         var _loc8_:int = param1.userId;
         var _loc9_:String = param1.value;
         var _loc3_:Vector.<_SafeCls_5986> = _loc9_ == "1" ? _SafeStr_8561 : _SafeStr_8455;
         var _loc4_:String = _loc9_ == "1" ? "wordquiz_like_xml" : "wordquiz_unlike_xml";
         var _loc5_:String = _SafeStr_2665 + "_" + _loc8_ + "_" + _loc4_;
         if(_loc3_.length)
         {
            _loc7_ = _loc3_.pop();
         }
         else
         {
            _loc7_ = windowManager.buildFromXML(assets.getAssetByName(_loc4_).content as XML) as _SafeCls_5986;
         }
         _loc7_.name = _loc5_;
         _answerWindows.push(_loc7_);
         _showSignCounters[_loc5_] = _showResultTime + 750 + 750;
         var _loc6_:Rectangle = getAvatarRect(_loc8_);
         if(_loc6_)
         {
            _loc7_.x = _loc6_.left + 20;
            _loc7_.y = _loc6_.top - 20;
         }
         if(!_SafeStr_6821)
         {
            _SafeStr_6821 = new Timer(40);
            _SafeStr_6821.addEventListener("timer",onLocationTimer);
            _SafeStr_6821.start();
         }
         var _loc2_:_SafeCls_6057 = _loc7_.getChildByName("colored") as _SafeCls_6057;
         if(_loc2_)
         {
            _loc2_.blend = 0;
         }
      }
      
      private function onLocationTimer(param1:TimerEvent) : void
      {
         var _loc3_:int = 0;
         var _loc5_:_SafeCls_5986 = null;
         _loc3_ = 0;
         while(_loc3_ < _answerWindows.length)
         {
            _loc5_ = _answerWindows[_loc3_];
            if(_loc5_)
            {
               var _loc2_:Array = String(_answerWindows[_loc3_].name).split("_");
               if(null.length > 1)
               {
                  var _loc6_:int = int(null[1]);
                  var _loc4_:Rectangle = getAvatarRect(0);
                  if(!_loc4_)
                  {
                     poolWindow(_answerWindows[_loc3_].name);
                     return;
                  }
                  _loc5_.x = null.left + 29;
                  _loc5_.y = null.top - 11;
                  handleSignWindowVisibility(_loc5_);
               }
            }
            _loc3_++;
         }
      }
      
      private function handleSignWindowVisibility(param1:_SafeCls_5986) : void
      {
         var _loc5_:Number = NaN;
         var _loc4_:int = 0;
         var _loc2_:_SafeCls_6057 = param1.getChildByName("colored") as _SafeCls_6057;
         var _loc3_:IRegionWindow = param1.getChildByName("button_like") as IRegionWindow;
         if(_showSignCounters.hasOwnProperty(param1.name) && _loc2_ && _loc3_)
         {
            _loc4_ = int(_showSignCounters[param1.name]);
            _loc4_ = _loc4_ - 40;
            _showSignCounters[param1.name] = _loc4_;
            if(_loc4_ > _showResultTime + 750)
            {
               _loc5_ = 0.1875;
               _loc2_.blend += _loc5_;
               _loc3_.blend = _loc2_.blend;
            }
            else if(_loc4_ > 750)
            {
               _loc2_.blend = 1;
               _loc3_.blend = 1;
            }
            else if(_loc4_ < 750 && _loc4_ > 0)
            {
               _loc5_ = 750 / 40;
               param1.blend -= _loc5_ * 0.01;
               param1.y -= 20 + (70 - param1.blend * 120);
            }
            else if(_loc4_ < 0)
            {
               param1.y -= 20 + (70 - param1.blend * 120);
               poolWindow(param1.name);
            }
         }
      }
      
      private function getAvatarRect(param1:int) : Rectangle
      {
         if(!handler || !handler.container || !handler.container.roomSession || !handler.container.roomEngine)
         {
            return null;
         }
         var _loc3_:int = handler.container.roomSession.roomId;
         var _loc2_:_SafeCls_6113 = handler.container.roomSessionManager.getSession(_loc3_).userDataManager.getUserData(param1);
         if(_loc2_)
         {
            return handler.container.roomEngine.getRoomObjectBoundingRectangle(_loc3_,_loc2_.roomObjectId,100,handler.container.getFirstCanvasId());
         }
         return null;
      }
      
      private function onCountdownDownTimer(param1:TimerEvent) : void
      {
         if(_SafeStr_7041 == null)
         {
            return;
         }
         _countdown = _countdown - 1;
         _SafeStr_6543.updateCounter(String(_countdown));
         if(_countdown == 0)
         {
            clearTimers();
            _SafeStr_6543.removeWindow();
         }
      }
      
      private function showNewQuestion(param1:Dictionary, param2:int) : void
      {
         if(!param1)
         {
            return;
         }
         _SafeStr_6543.createWindow(0,param1.content);
         _SafeStr_9857 = _SafeStr_9857 + 1;
         _countdown = 4;
         _SafeStr_10096 = param1.id;
         if(param2 > 0)
         {
            _SafeStr_7041 = new Timer(1000);
            _countdown = param2 / 1000;
            _SafeStr_7041.addEventListener("timer",onCountdownDownTimer);
            _SafeStr_7041.start();
            _SafeStr_6821 = new Timer(40);
            _SafeStr_6821.addEventListener("timer",onLocationTimer);
            _SafeStr_6821.start();
            _SafeStr_6543.updateCounter(String(_countdown));
         }
      }
      
      private function clearTimers() : void
      {
         if(_SafeStr_7041)
         {
            _SafeStr_7041.reset();
            _SafeStr_7041 = null;
         }
         if(_SafeStr_6821)
         {
            _SafeStr_6821.reset();
            _SafeStr_6821 = null;
         }
      }
      
      public function sendAnswer(param1:int) : void
      {
         _SafeStr_6543.removeWindow();
         if(_SafeStr_9099)
         {
            return;
         }
         var _loc3_:RoomWidgetPollMessage = new RoomWidgetPollMessage("RWPM_ANSWER",_SafeStr_2665);
         _loc3_.questionId = _SafeStr_2162["id"] as int;
         var _loc2_:Array = [];
         _loc2_.push("" + param1);
         _loc3_.answers = _loc2_;
         messageListener.processWidgetMessage(_loc3_);
         _SafeStr_9099 = true;
         _SafeStr_6543.createWindow(1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6057 = "_-P1v"
 * @identifier _SafeCls_6113 = "_-62m"
 * @identifier _SafeStr_2162 = "_-K13"
 * @identifier _SafeStr_2665 = "_-M29"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_6562 = "_-61m"
 * @identifier _SafeStr_6821 = "_-j1t"
 * @identifier _SafeStr_7041 = "_-M2"
 * @identifier _SafeStr_8455 = "_-B1z"
 * @identifier _SafeStr_8561 = "_-O1K"
 * @identifier _SafeStr_9099 = "_-H1i"
 * @identifier _SafeStr_9334 = "_-B1S"
 * @identifier _SafeStr_9857 = "_-Bb"
 * @identifier _SafeStr_10096 = "_-M1Q"
 */
