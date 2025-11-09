package com.sulake.habbo.ui.widget.wordquiz
{
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ILabelWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class WordQuizView
   {
      
      public static const STATE_QUESTION:int = 0;
      
      public static const STATE_RESULT:int = 1;
      
      private static const CONTAINER_IN_BOTTOM:Boolean = false;
      
      private static var _SafeStr_10056:int;
      
      private var _SafeStr_6541:WordQuizWidget;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_7151:Timer;
      
      private var _SafeStr_9378:String;
      
      public function WordQuizView(param1:WordQuizWidget)
      {
         super();
         _SafeStr_6541 = param1;
         _SafeStr_10056 = _SafeStr_6541.handler.container.config.getInteger("poll.word.quiz.result.view.seconds",4) * 1000;
      }
      
      public function dispose() : void
      {
         _SafeStr_6541 = null;
         removeWindow();
         if(_window)
         {
            if(_window.desktop)
            {
               _window.desktop.removeEventListener("WE_RESIZED",onDesktopResized);
            }
            _window.dispose();
            _window = null;
         }
      }
      
      private function getCorrectTextWidth(param1:int, param2:String = null) : int
      {
         var _loc4_:String = null;
         var _loc5_:_SafeCls_5986 = null;
         if(param1 == 0)
         {
            _loc4_ = "wordquiz_question_xml";
         }
         else
         {
            _loc4_ = "wordquiz_result_xml";
         }
         _loc5_ = _SafeStr_6541.windowManager.buildFromXML(_SafeStr_6541.assets.getAssetByName(_loc4_).content as XML) as _SafeCls_5986;
         if(_loc5_ == null)
         {
            throw new Error("Failed to construct window from XML!");
         }
         _loc5_.findChildByName("quiz_topic").caption = param2;
         _loc5_.findChildByName("quiz_topic").width = 660;
         var _loc3_:int = int(ITextWindow(_loc5_.findChildByName("quiz_topic")).textWidth);
         _loc5_.dispose();
         return _loc3_;
      }
      
      public function createWindow(param1:int, param2:String = null) : void
      {
         var _loc3_:String = null;
         removeWindow();
         if(param1 == 0)
         {
            _loc3_ = "wordquiz_question_xml";
         }
         else
         {
            _loc3_ = "wordquiz_result_xml";
         }
         _window = _SafeStr_6541.windowManager.buildFromXML(_SafeStr_6541.assets.getAssetByName(_loc3_).content as XML) as _SafeCls_5986;
         if(_window == null)
         {
            throw new Error("Failed to construct window from XML!");
         }
         var _loc4_:_SafeCls_5959 = _window.findChildByName("button_like");
         if(_loc4_)
         {
            _loc4_.addEventListener("WME_CLICK",onLike);
         }
         _loc4_ = _window.findChildByName("button_dislike");
         if(_loc4_)
         {
            _loc4_.addEventListener("WME_CLICK",onDislike);
         }
         if(param2 != null)
         {
            _SafeStr_9378 = param2;
         }
         _window.findChildByName("quiz_topic").caption = _SafeStr_9378;
         _window.findChildByName("quiz_topic").width = Math.min(660,getCorrectTextWidth(param1,_SafeStr_9378) + 6);
         _window.findChildByName("quiz_topic").y = 3;
         positionWindow();
         _window.desktop.addEventListener("WE_RESIZED",onDesktopResized);
      }
      
      public function removeWindow() : void
      {
         if(!_window || _window.numChildren == 0)
         {
            return;
         }
         _window.desktop.addEventListener("WE_RESIZED",onDesktopResized);
         _window.dispose();
         _window = null;
         if(_SafeStr_7151)
         {
            _SafeStr_7151.reset();
            _SafeStr_7151 = null;
         }
      }
      
      public function get mainWindow() : _SafeCls_5959
      {
         return _window;
      }
      
      public function updateCounter(param1:String) : void
      {
         if(!_window || !_window.findChildByName("countdown"))
         {
            return;
         }
         if(param1 == "0")
         {
            param1 = "";
         }
         _window.findChildByName("countdown").caption = param1;
      }
      
      public function updateResults(param1:_SafeCls_58) : void
      {
         if(!_window || !param1)
         {
            return;
         }
         var _loc3_:int = param1["0"] != null ? param1.getValue("0") : 0;
         var _loc2_:ILabelWindow = _window.findChildByName("lbl_dislike_count") as ILabelWindow;
         if(_loc2_)
         {
            _loc2_.text = _loc3_.toString();
         }
         _loc3_ = param1["1"] != null ? param1.getValue("1") : 0;
         _loc2_ = _window.findChildByName("lbl_like_count") as ILabelWindow;
         if(_loc2_)
         {
            _loc2_.text = _loc3_.toString();
         }
      }
      
      public function displayResults(param1:_SafeCls_58) : void
      {
         createWindow(1);
         updateResults(param1);
         _SafeStr_7151 = new Timer(_SafeStr_10056);
         _SafeStr_7151.addEventListener("timer",onWaitTimer);
         _SafeStr_7151.start();
      }
      
      private function onWaitTimer(param1:TimerEvent) : void
      {
         removeWindow();
      }
      
      private function onLike(param1:WindowMouseEvent) : void
      {
         _SafeStr_6541.sendAnswer(1);
      }
      
      private function onDislike(param1:WindowMouseEvent) : void
      {
         _SafeStr_6541.sendAnswer(0);
      }
      
      private function onDesktopResized(param1:_SafeCls_5966) : void
      {
         positionWindow();
      }
      
      private function positionWindow() : void
      {
         if(!_window || _window.numChildren == 0)
         {
            return;
         }
         var _loc1_:_SafeCls_5959 = _window.getChildAt(0);
         _window.x = _window.desktop.width / 2 - _loc1_.width / 2;
         _window.y = 6;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_7151 = "_-Q3"
 * @identifier _SafeStr_9378 = "_-wc"
 * @identifier _SafeStr_10056 = "_-5k"
 */
