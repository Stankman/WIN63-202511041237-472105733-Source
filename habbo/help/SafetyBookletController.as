package com.sulake.habbo.help
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.window.utils.IModalDialog;
   import com.sulake.habbo.window.widgets._SafeCls_6152;
   
   public class SafetyBookletController implements _SafeCls_47
   {
      
      private const START_PAGE:int = 0;
      
      private const FINAL_PAGE:int = 7;
      
      private var _habboHelp:HabboHelp;
      
      private var _SafeStr_6834:IModalDialog;
      
      private var _window:_SafeCls_5986;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_3127:int = 0;
      
      public function SafetyBookletController(param1:HabboHelp)
      {
         super();
         _habboHelp = param1;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            closeWindow();
            if(_habboHelp)
            {
               _habboHelp = null;
            }
            _disposed = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function openSafetyBooklet() : void
      {
         closeWindow();
         _SafeStr_6834 = _habboHelp.getModalXmlWindow("safety_booklet");
         _window = _SafeCls_5986(_SafeStr_6834.rootWindow);
         _window.procedure = onWindowEvent;
         setCurrentPage(0);
         _habboHelp.tracking.trackEventLog("Quiz","","talent.quiz.open");
      }
      
      public function closeWindow() : void
      {
         _window = null;
         if(_SafeStr_6834)
         {
            _SafeStr_6834.dispose();
            _SafeStr_6834 = null;
         }
      }
      
      private function onWindowEvent(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(_disposed || !_window || param1.type != "WME_CLICK")
         {
            return;
         }
         switch(param2.name)
         {
            case "header_button_close":
               closeWindow();
               break;
            case "next_button":
               setCurrentPage(Math.min(7,_SafeStr_3127 + 1));
               _habboHelp.tracking.trackEventLog("Quiz","" + _SafeStr_3127,"talent.quiz.change_page");
               _habboHelp.trackGoogle("safetyBooklet","clickNextPage_" + _SafeStr_3127);
               break;
            case "back_button":
            case "previous_button":
               setCurrentPage(Math.max(0,_SafeStr_3127 - 1));
               _habboHelp.tracking.trackEventLog("Quiz","" + _SafeStr_3127,"talent.quiz.change_page");
               _habboHelp.trackGoogle("safetyBooklet","clickPrevPage_" + _SafeStr_3127);
               break;
            case "quiz_button":
               _habboHelp.trackGoogle("safetyBooklet","clickQuiz");
               _habboHelp.showSafetyQuiz();
               break;
            case "ok_button":
               _habboHelp.trackGoogle("safetyBooklet","clickOk");
               _habboHelp.showSafetyQuiz();
               _habboHelp.closeSafetyBooklet();
         }
      }
      
      private function setCurrentPage(param1:int) : void
      {
         _SafeStr_3127 = param1;
         _window.findChildByName("safety.quiz.explanation").visible = !_habboHelp.safetyQuizDisabled;
         if(_SafeStr_3127 < 7)
         {
            if(_SafeStr_3127 == 0)
            {
               _window.findChildByName("previous_button").visible = false;
            }
            else
            {
               _window.findChildByName("previous_button").visible = true;
            }
            IStaticBitmapWrapperWindow(_window.findChildByName("illustration")).assetUri = "${image.library.url}safetyquiz/page_" + _SafeStr_3127 + ".png";
            IStaticBitmapWrapperWindow(_window.findChildByName("safety_image")).assetUri = "${image.library.url}safetyquiz/safety_off.png";
            _SafeCls_6152(_SafeCls_6062(_window.findChildByName("page_widget")).widget).position = _SafeStr_3127 + 1;
            _window.findChildByName("title").caption = "${safety.booklet.page." + _SafeStr_3127 + ".title}";
            _window.findChildByName("description").caption = "${safety.booklet.page." + _SafeStr_3127 + ".description}";
            _window.findChildByName("page_container").visible = true;
            _window.findChildByName("final_page").visible = false;
            _window.findChildByName("final_page_no_questions").visible = false;
            _window.findChildByName("page_container").invalidate();
         }
         else
         {
            IStaticBitmapWrapperWindow(_window.findChildByName("illustration")).assetUri = "${image.library.url}safetyquiz/page_end.png";
            IStaticBitmapWrapperWindow(_window.findChildByName("safety_image")).assetUri = "${image.library.url}safetyquiz/safety_on.png";
            _SafeCls_6152(_SafeCls_6062(_window.findChildByName("page_widget")).widget).position = 0;
            _window.findChildByName("page_container").visible = false;
            if(_habboHelp.safetyQuizDisabled)
            {
               _window.findChildByName("final_page_no_questions").visible = true;
               _window.findChildByName("final_page_no_questions").invalidate();
            }
            else
            {
               _window.findChildByName("final_page").visible = true;
               _window.findChildByName("final_page").invalidate();
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6152 = "_-r18"
 * @identifier _SafeStr_3127 = "_-gv"
 * @identifier _SafeStr_6834 = "_-81D"
 */
