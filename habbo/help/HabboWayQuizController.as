package com.sulake.habbo.help
{
   import _SafePkg_160._SafeCls_1171;
   import _SafePkg_160._SafeCls_1005;
   import _SafePkg_374._SafeCls_1257;
   import _SafePkg_374._SafeCls_396;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ISelectableWindow;
   import com.sulake.core.window.components.ISelectorListWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.communication.messages.parser.help._SafeCls_1521;
   import com.sulake.habbo.communication.messages.parser.help._SafeCls_1525;
   import com.sulake.habbo.window.utils.IModalDialog;
   
   public class HabboWayQuizController implements _SafeCls_47
   {
      
      private static const HABBO_WAY_QUIZ_CODE:String = "HabboWay1";
      
      private static const SAFETY_QUIZ_CODE:String = "SafetyQuiz1";
      
      private static const PAGE_QUESTION:int = 1;
      
      private static const PAGE_SUCCESS:int = 2;
      
      private static const PAGE_FAILURE:int = 3;
      
      private static const PAGE_ANALYSIS:int = 4;
      
      private var _disposed:Boolean;
      
      private var _habboHelp:HabboHelp;
      
      private var _SafeStr_6834:IModalDialog;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_8632:_SafeCls_5986;
      
      private var _SafeStr_7169:ISelectorListWindow;
      
      private var _SafeStr_7870:ISelectableWindow;
      
      private var _SafeStr_7290:IItemListWindow;
      
      private var _SafeStr_7829:_SafeCls_5959;
      
      private var _SafeStr_2564:String;
      
      private var _SafeStr_2422:Array;
      
      private var _SafeStr_8233:Array;
      
      private var _answerOrders:Array;
      
      private var _questionIdsForWrongAnswers:Array;
      
      private var _SafeStr_7174:int;
      
      public function HabboWayQuizController(param1:HabboHelp)
      {
         super();
         _habboHelp = param1;
         _habboHelp.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_1005(onQuizData));
         _habboHelp.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_1171(onQuizResults));
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            _SafeStr_8632 = null;
            _SafeStr_7169 = null;
            if(_SafeStr_7870 != null)
            {
               _SafeStr_7870.dispose();
               _SafeStr_7870 = null;
            }
            _SafeStr_7290 = null;
            if(_SafeStr_7829 != null)
            {
               _SafeStr_7829.dispose();
               _SafeStr_7829 = null;
            }
            closeWindow();
            _disposed = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function showHabboWayQuiz() : void
      {
         _habboHelp.sendMessage(new _SafeCls_1257("HabboWay1"));
      }
      
      public function showSafetyQuiz() : void
      {
         _habboHelp.sendMessage(new _SafeCls_1257("SafetyQuiz1"));
      }
      
      private function onQuizData(param1:_SafeCls_1005) : void
      {
         var _loc2_:_SafeCls_1521 = param1.getParser();
         _habboHelp.closeHabboWay();
         _habboHelp.closeSafetyBooklet();
         showWindow(_loc2_.quizCode,_loc2_.questionIds);
      }
      
      private function onQuizResults(param1:_SafeCls_1171) : void
      {
         var _loc2_:_SafeCls_1525 = param1.getParser();
         _questionIdsForWrongAnswers = _loc2_.questionIdsForWrongAnswers;
         if(_questionIdsForWrongAnswers.length == 0)
         {
            showPage(2);
         }
         else
         {
            showPage(3);
         }
      }
      
      private function showWindow(param1:String, param2:Array) : void
      {
         closeWindow();
         _SafeStr_6834 = _habboHelp.getModalXmlWindow("habbo_way_quiz");
         _window = _SafeCls_5986(_SafeStr_6834.rootWindow);
         _window.procedure = onWindowEvent;
         _SafeStr_8632 = _SafeCls_5986(_window.findChildByName("question_pane"));
         _SafeStr_7169 = ISelectorListWindow(_SafeStr_8632.findChildByName("answer_list"));
         _SafeStr_7870 = _SafeStr_7169.getSelectableAt(0);
         _SafeStr_7169.removeSelectable(_SafeStr_7870);
         _SafeStr_7290 = IItemListWindow(_window.findChildByName("analysis_pane"));
         _SafeStr_7829 = _SafeStr_7290.getListItemAt(0);
         _SafeStr_7290.removeListItems();
         _SafeStr_7290.spacing = 4;
         _SafeStr_2564 = param1;
         _SafeStr_2422 = param2;
         _SafeStr_8233 = new Array(questionCount);
         _answerOrders = new Array(questionCount);
         setCurrentQuestion(0);
         var _loc3_:_SafeCls_5986 = _SafeCls_5986(IItemListWindow(_SafeStr_7829).getListItemByName("explanation_container"));
         switch(_SafeStr_2564)
         {
            case "HabboWay1":
               IStaticBitmapWrapperWindow(_window.findChildByName("question_illustration")).assetUri = "${image.library.url}habboway/quiz_question.png";
               IStaticBitmapWrapperWindow(_window.findChildByName("indicator_image")).assetUri = "help_habboway_dove_on";
               IStaticBitmapWrapperWindow(_window.findChildByName("success_illustration")).assetUri = "${image.library.url}habboway/quiz_success.png";
               IStaticBitmapWrapperWindow(_loc3_.findChildByName("explanation_illustration")).assetUri = "help_habboway_dove_quizz";
               break;
            case "SafetyQuiz1":
               IStaticBitmapWrapperWindow(_window.findChildByName("question_illustration")).assetUri = "${image.library.url}safetyquiz/question_illustration.png";
               IStaticBitmapWrapperWindow(_window.findChildByName("indicator_image")).assetUri = "${image.library.url}safetyquiz/safety_on.png";
               IStaticBitmapWrapperWindow(_window.findChildByName("failure_illustration")).assetUri = "${image.library.url}safetyquiz/result_failure.png";
               IStaticBitmapWrapperWindow(_window.findChildByName("success_illustration")).assetUri = "${image.library.url}safetyquiz/result_success.png";
               IStaticBitmapWrapperWindow(_loc3_.findChildByName("explanation_illustration")).assetUri = "${image.library.url}safetyquiz/safety_on.png";
         }
         showPage(1);
      }
      
      private function closeWindow() : void
      {
         _window = null;
         if(_SafeStr_6834 != null)
         {
            _SafeStr_6834.dispose();
            _SafeStr_6834 = null;
         }
      }
      
      private function showPage(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc8_:IItemListWindow = null;
         var _loc6_:String = null;
         var _loc9_:String = null;
         _window.findChildByName("question_pane").visible = param1 == 1;
         _window.findChildByName("success_pane").visible = param1 == 2;
         _window.findChildByName("failure_pane").visible = param1 == 3;
         _SafeStr_7290.visible = param1 == 4;
         _window.findChildByName("prev_next_buttons").visible = param1 == 1;
         _window.findChildByName("failure_buttons").visible = param1 == 3;
         _window.findChildByName("exit_button_container").visible = param1 == 2 || param1 == 4;
         var _loc3_:_SafeCls_5959 = _window.findChildByName("top_indicator");
         var _loc7_:_SafeCls_5959 = _window.findChildByName("indicator_image");
         switch(param1 - 1)
         {
            case 0:
               _window.caption = getFullLocalizationKey("question.title");
               _loc7_.visible = true;
               _loc3_.visible = true;
               _loc3_.caption = _habboHelp.localization.getLocalizationWithParams(getRawLocalizationKey("question.page"),"","current_page",1,"page_count",questionCount.toString());
               _loc3_.caption = getFullLocalizationKey("question.page");
               break;
            case 1:
               _window.caption = getFullLocalizationKey("success.title");
               _window.findChildByName("failure_advice").caption = getFullLocalizationKey("failure.advice");
               _window.findChildByName("success_results").caption = _habboHelp.localization.getLocalizationWithParams(getRawLocalizationKey("success.results"),"","question_count",questionCount.toString());
               _loc7_.visible = false;
               _loc3_.visible = false;
               _loc3_.caption = "";
               break;
            case 2:
               _loc5_ = _SafeStr_2422.length - _questionIdsForWrongAnswers.length;
               _window.caption = getFullLocalizationKey("failure.title");
               _window.findChildByName("failure_advice").caption = getFullLocalizationKey("failure.advice");
               _window.findChildByName("failure_results").caption = _habboHelp.localization.getLocalizationWithParams(getRawLocalizationKey("failure.results"),"","correct_count",_loc5_.toString(),"total_count",questionCount.toString());
               _loc7_.visible = false;
               _loc3_.visible = false;
               _loc3_.caption = "";
               break;
            case 3:
               _window.caption = getFullLocalizationKey("analysis.title");
               _loc7_.visible = true;
               _loc3_.visible = true;
               _loc3_.caption = getFullLocalizationKey("analysis.top");
               for each(var _loc4_ in _questionIdsForWrongAnswers)
               {
                  _loc2_ = int(_SafeStr_8233[_SafeStr_2422.indexOf(_loc4_)]);
                  _loc8_ = IItemListWindow(_SafeStr_7829.clone());
                  _loc6_ = "${quiz." + _SafeStr_2564 + ".";
                  _loc9_ = "." + _loc4_ + "." + _loc2_ + "}";
                  _loc8_.getListItemByName("question").caption = _loc6_ + "question." + _loc4_ + "}";
                  _SafeCls_5986(_loc8_.getListItemByName("answer_container")).findChildByName("answer").caption = _loc6_ + "answer" + _loc9_;
                  _SafeCls_5986(_loc8_.getListItemByName("explanation_container")).findChildByName("explanation").caption = _loc6_ + "explanation" + _loc9_;
                  _SafeStr_7290.addListItem(_loc8_);
               }
               IItemListWindow(_SafeStr_7290.getListItemAt(_SafeStr_7290.numListItems - 1)).getListItemByName("separator").dispose();
         }
      }
      
      private function onWindowEvent(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(_disposed || _window == null || param1.type != "WME_CLICK")
         {
            return;
         }
         if(param2 is ISelectableWindow)
         {
            _SafeStr_8233[_SafeStr_7174] = int(param2.name);
            _window.findChildByName("next_dimmer").visible = false;
         }
         else
         {
            switch(param2.name)
            {
               case "header_button_close":
               case "exit_button":
                  closeWindow();
                  break;
               case "prev_button":
                  setCurrentQuestion(_SafeStr_7174 - 1);
                  break;
               case "next_button":
                  setCurrentQuestion(_SafeStr_7174 + 1);
                  break;
               case "review_button":
                  showPage(4);
            }
         }
      }
      
      private function setCurrentQuestion(param1:int) : void
      {
         if(param1 >= questionCount)
         {
            _habboHelp.sendMessage(new _SafeCls_396(_SafeStr_2564,_SafeStr_8233));
         }
         else if(param1 >= 0)
         {
            _SafeStr_7174 = param1;
            _window.findChildByName("prev_dimmer").visible = param1 <= 0;
            _window.findChildByName("next_dimmer").visible = _SafeStr_8233[_SafeStr_7174] == null;
            _window.findChildByName("top_indicator").caption = _habboHelp.localization.getLocalizationWithParams(getRawLocalizationKey("question.page"),"","current_page",String(param1 + 1),"page_count",questionCount.toString());
            while(_SafeStr_7169.numSelectables > 0)
            {
               _SafeStr_7169.removeSelectable(_SafeStr_7169.getSelectableAt(0)).dispose();
            }
            var _loc3_:int = int(_SafeStr_2422[_SafeStr_7174]);
            var _loc10_:Array = [];
            _SafeStr_8632.findChildByName("question").caption = "${quiz." + _SafeStr_2564 + ".question." + 0 + "}";
            var _loc2_:int = 0;
            while(true)
            {
               var _loc4_:String = _habboHelp.localization.getLocalization("quiz." + _SafeStr_2564 + ".answer." + 0 + "." + 0,"");
               if(_loc4_.length <= 0)
               {
                  break;
               }
               var _loc6_:ISelectableWindow = ISelectableWindow(_SafeStr_7870.clone());
               _loc6_.caption = null;
               null.name = (0).toString();
               null.push(null);
               _loc2_++;
            }
            if(_answerOrders[_SafeStr_7174] == null)
            {
               _answerOrders[_SafeStr_7174] = [];
               var _loc7_:int = 0;
            }
            else
            {
               for each(var _loc8_ in _answerOrders[_SafeStr_7174])
               {
                  _SafeStr_7169.addSelectable(null[_loc8_]);
               }
            }
            var _loc9_:ISelectableWindow = _SafeStr_7169.getSelectableByName(String(_SafeStr_8233[_SafeStr_7174]));
            if(_loc9_ != null)
            {
               null.select();
            }
         }
      }
      
      private function get questionCount() : int
      {
         return _SafeStr_2422 != null ? _SafeStr_2422.length : 0;
      }
      
      private function getFullLocalizationKey(param1:String) : String
      {
         return "${" + getRawLocalizationKey(param1) + "}";
      }
      
      private function getRawLocalizationKey(param1:String) : String
      {
         var _loc2_:String = _SafeStr_2564;
         if("HabboWay1" !== _loc2_)
         {
            return "quiz." + _SafeStr_2564 + "." + param1;
         }
         return "habbo.way.quiz." + param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_396 = "_-D1m"
 * @identifier _SafeCls_1005 = "_-p1H"
 * @identifier _SafeCls_1171 = "_-QB"
 * @identifier _SafeCls_1257 = "_-81G"
 * @identifier _SafeCls_1521 = "_-Y7"
 * @identifier _SafeCls_1525 = "_-hO"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafePkg_160 = "_-Ry"
 * @identifier _SafePkg_374 = "_-xz"
 * @identifier _SafeStr_2422 = "_-A2S"
 * @identifier _SafeStr_2564 = "_-rC"
 * @identifier _SafeStr_6834 = "_-81D"
 * @identifier _SafeStr_7169 = "_-41N"
 * @identifier _SafeStr_7174 = "_-h1u"
 * @identifier _SafeStr_7290 = "_-PD"
 * @identifier _SafeStr_7829 = "_-gS"
 * @identifier _SafeStr_7870 = "_-r1s"
 * @identifier _SafeStr_8233 = "_-Nb"
 * @identifier _SafeStr_8632 = "_-G2i"
 */
