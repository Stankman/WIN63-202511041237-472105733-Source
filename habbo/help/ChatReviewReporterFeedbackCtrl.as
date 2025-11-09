package com.sulake.habbo.help
{
   import _SafePkg_160._SafeCls_264;
   import _SafePkg_160._SafeCls_827;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   
   public class ChatReviewReporterFeedbackCtrl implements _SafeCls_47
   {
      
      private var _habboHelp:HabboHelp;
      
      private var _window:_SafeCls_6138;
      
      public function ChatReviewReporterFeedbackCtrl(param1:HabboHelp)
      {
         super();
         _habboHelp = param1;
         _habboHelp.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_827(onTicketResolved));
         _habboHelp.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_264(onCreateResult));
      }
      
      public function dispose() : void
      {
         _habboHelp = null;
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _habboHelp == null;
      }
      
      private function onTicketResolved(param1:_SafeCls_827) : void
      {
         show(param1.getParser().localizationCode);
      }
      
      private function onCreateResult(param1:_SafeCls_264) : void
      {
         show(param1.getParser().localizationCode);
      }
      
      public function show(param1:String) : void
      {
         if(!enabled)
         {
            return;
         }
         prepare();
         setText("caption_txt",param1,"caption");
         setText("body_txt",param1,"body");
         setText("note_txt",param1,"note");
         var _loc2_:ITextWindow = ITextWindow(_window.findChildByName("caption_txt"));
         _window.findChildByName("body_txt").y = _loc2_.y + _loc2_.textHeight + 5;
         _window.visible = true;
      }
      
      private function setText(param1:String, param2:String, param3:String) : void
      {
         var _loc4_:String = "guide.bully.request.reporter." + param2 + "." + param3;
         if(_habboHelp.localization.getLocalization(_loc4_,"") == "")
         {
            _loc4_ = "guide.bully.request.reporter." + param3;
         }
         _window.findChildByName(param1).caption = "${" + _loc4_ + "}";
      }
      
      private function prepare() : void
      {
         if(_window != null)
         {
            return;
         }
         _window = _SafeCls_6138(_habboHelp.getXmlWindow("chat_review_reporter_feedback"));
         _window.procedure = windowProcedure;
         _window.center();
      }
      
      private function windowProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK" || _window == null || Boolean(_window.disposed))
         {
            return;
         }
         if(param2.name == "close_button" || param2.name == "header_button_close")
         {
            _window.visible = false;
         }
      }
      
      private function get enabled() : Boolean
      {
         return _habboHelp.getBoolean("chatreviewreporterfeedbackctrl.enabled");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_264 = "_-41I"
 * @identifier _SafeCls_827 = "_-H1K"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafePkg_160 = "_-Ry"
 */
