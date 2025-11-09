package com.sulake.habbo.friendbar.groupforums
{
   import _SafePkg_1450._SafeCls_1985;
   import _SafePkg_1450._SafeCls_2066;
   import _SafePkg_1450._SafeCls_2080;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.utils.FriendlyTime;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   public class ComposeMessageView
   {
      
      public static const SUBJECT_MIN_LENGTH:int = 10;
      
      public static const SUBJECT_MAX_LENGTH:int = 120;
      
      public static const MESSAGE_MIN_LENGTH:int = 10;
      
      public static const MESSAGE_MAX_LENGTH:int = 4000;
      
      public static const _SafeStr_10940:int = 30000;
      
      private var _SafeStr_2452:GroupForumController;
      
      private var _SafeStr_6663:GroupForumView;
      
      private var _SafeStr_6799:Timer;
      
      private var _window:_SafeCls_6138;
      
      private var _SafeStr_7339:ITextFieldWindow;
      
      private var _SafeStr_2814:ITextFieldWindow;
      
      private var _SafeStr_7208:_SafeCls_5959;
      
      private var _status:_SafeCls_5959;
      
      private var _SafeStr_2784:_SafeCls_2080;
      
      private var _SafeStr_7547:_SafeCls_2066;
      
      private var _hasErrors:Boolean = false;
      
      private var _SafeStr_8443:Boolean = false;
      
      public function ComposeMessageView(param1:GroupForumView, param2:int, param3:int, param4:_SafeCls_2080, param5:_SafeCls_2066, param6:_SafeCls_1985)
      {
         super();
         _SafeStr_6663 = param1;
         _SafeStr_2452 = _SafeStr_6663.controller;
         _SafeStr_2784 = param4;
         _SafeStr_7547 = param5;
         _window = _SafeCls_6138(_SafeStr_2452.windowManager.buildFromXML(XML(new HabboFriendBarCom.groupforum_compose_message_xml())));
         _window.x = param2;
         var _loc7_:int = int(_SafeStr_2452.windowManager.getDesktop(1).width);
         if(_window.x + _window.width > _loc7_)
         {
            _window.x = _loc7_ - _window.width;
         }
         _window.y = param3;
         initControls(param6);
         if(_status.caption.length == 0)
         {
            _status.caption = _SafeStr_2452.localizationManager.getLocalization("groupforum.compose.reply_hint");
         }
         _SafeStr_6799 = new Timer(1000,0);
         _SafeStr_6799.addEventListener("timer",onTimerEvent);
         _SafeStr_6799.start();
      }
      
      public function focus(param1:_SafeCls_2080, param2:_SafeCls_2066, param3:_SafeCls_1985) : void
      {
         if(!_SafeStr_8443)
         {
            _SafeStr_2784 = param1;
            if(_SafeStr_7547 != null && param2 == null)
            {
               _SafeStr_7339.text = "";
            }
            _SafeStr_7547 = param2;
            initControls(param3);
         }
         _window.activate();
      }
      
      private function initControls(param1:_SafeCls_1985) : void
      {
         var _loc3_:IRegionWindow = GroupForumView.initTopAreaForForum(_window,_SafeStr_2784);
         _loc3_.removeEventListener("WME_CLICK",onTopAreaClick);
         _loc3_.addEventListener("WME_CLICK",onTopAreaClick);
         var _loc5_:_SafeCls_5959 = _window.findChildByName("thread_subject_header");
         _SafeStr_7339 = _window.findChildByName("thread_subject") as ITextFieldWindow;
         if(_SafeStr_7547)
         {
            _loc5_.caption = _SafeStr_2452.localizationManager.getLocalization("groupforum.compose.subject_replying_to");
            _SafeStr_7339.text = _SafeStr_7547.header;
            _SafeStr_7339.disable();
         }
         else
         {
            _loc5_.caption = _SafeStr_2452.localizationManager.getLocalization("groupforum.compose.subject");
            _SafeStr_7339.addEventListener("WKE_KEY_UP",onHeaderKeyUpEvent);
            _SafeStr_7339.maxChars = 120;
            _SafeStr_7339.enable();
         }
         _SafeStr_2814 = _window.findChildByName("message_text") as ITextFieldWindow;
         _SafeStr_2814.removeEventListener("WKE_KEY_UP",onMessageKeyUpEvent);
         _SafeStr_2814.addEventListener("WKE_KEY_UP",onMessageKeyUpEvent);
         _SafeStr_2814.maxChars = 4000;
         if(param1 != null)
         {
            addQuote(param1);
         }
         var _loc2_:_SafeCls_5959 = _window.findChildByName("cancel_btn");
         _loc2_.removeEventListener("WME_CLICK",onCancelButtonClick);
         _loc2_.addEventListener("WME_CLICK",onCancelButtonClick);
         var _loc4_:_SafeCls_5959 = _window.findChildByName("header_button_close");
         _loc4_.removeEventListener("WME_CLICK",onCancelButtonClick);
         _loc4_.addEventListener("WME_CLICK",onCancelButtonClick);
         _SafeStr_7208 = _window.findChildByName("post_btn");
         _SafeStr_7208.removeEventListener("WME_CLICK",onPostButtonClick);
         _SafeStr_7208.addEventListener("WME_CLICK",onPostButtonClick);
         _status = _window.findChildByName("status_text");
         validateInputs();
      }
      
      private function addQuote(param1:_SafeCls_1985) : void
      {
         var _loc2_:* = undefined;
         var _loc4_:StringBuffer = new StringBuffer();
         _loc4_.add(_SafeStr_2814.text);
         if(_loc4_.length > 0)
         {
            _loc4_.add("\r\r");
         }
         _loc4_.add(_SafeStr_2452.localizationManager.getLocalizationWithParams("groupforum.compose.reply_template","","author_name",param1.authorName,"creation_time",_SafeStr_6663.getAsDaysHoursMinutes(param1.creationTimeAsSecondsAgo)));
         _loc4_.add("\r");
         var _loc5_:Array = param1.messageText.split("\r");
         var _loc6_:Boolean = false;
         for each(var _loc3_ in _loc5_)
         {
            _loc2_ = MessageListView._SafeStr_9376.exec(_loc3_);
            if(_loc2_ != null)
            {
               if(!_loc6_)
               {
                  _loc6_ = true;
                  _loc4_.add("> ").add(_SafeStr_2452.localizationManager.getLocalization("groupforum.compose.skipped_quote")).add("\r");
               }
            }
            else
            {
               _loc4_.add("> ").add(_loc3_).add("\r");
               _loc6_ = false;
            }
         }
         _loc4_.add("\r");
         _SafeStr_2814.text = _loc4_.toString();
      }
      
      public function dispose() : void
      {
         _SafeStr_6799.stop();
         _SafeStr_6799.removeEventListener("timer",onTimerEvent);
         _SafeStr_6799 = null;
         _SafeStr_2452.composeMessageView = null;
         _window.dispose();
         _window = null;
      }
      
      private function onTimerEvent(param1:TimerEvent) : void
      {
         validateInputs();
      }
      
      private function onHeaderKeyUpEvent(param1:WindowKeyboardEvent) : void
      {
         validateInputs();
      }
      
      private function onMessageKeyUpEvent(param1:WindowKeyboardEvent) : void
      {
         validateInputs();
      }
      
      private function onTopAreaClick(param1:WindowMouseEvent) : void
      {
         _SafeStr_2452.context.createLinkEvent("group/" + _SafeStr_2784.groupId);
      }
      
      private function onPostButtonClick(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_8443)
         {
            return;
         }
         validateInputs();
         if(_hasErrors)
         {
            return;
         }
         _SafeStr_8443 = true;
         _SafeStr_7339.disable();
         _SafeStr_2814.disable();
         _SafeStr_7208.disable();
         _status.caption = _SafeStr_2452.localizationManager.getLocalization("groupforum.compose.posting");
         if(_SafeStr_7547)
         {
            _SafeStr_2452.postNewMessage(_SafeStr_2784.groupId,_SafeStr_7547.threadId,_SafeStr_2814.text);
         }
         else
         {
            _SafeStr_2452.postNewThread(_SafeStr_2784.groupId,_SafeStr_7339.text,_SafeStr_2814.text);
         }
      }
      
      private function onCancelButtonClick(param1:WindowMouseEvent) : void
      {
         dispose();
      }
      
      private function validateInputs() : void
      {
         _hasErrors = false;
         if(!_SafeStr_7547)
         {
            if(_SafeStr_7339.text.length <= 10)
            {
               _hasErrors = true;
               _status.caption = _SafeStr_2452.localizationManager.getLocalization("groupforum.compose.subject_too_short");
            }
         }
         if(!_hasErrors && _SafeStr_2814.text.length <= 10)
         {
            _hasErrors = true;
            _status.caption = _SafeStr_2452.localizationManager.getLocalization("groupforum.compose.message_too_short");
         }
         if(!_hasErrors && !_SafeStr_8443)
         {
            var _loc1_:int = getTimer() - _SafeStr_2452.lastPostTime;
            _hasErrors = true;
            _status.caption = _SafeStr_2452.localizationManager.getLocalizationWithParams("groupforum.compose.post_cooldown","","time_remaining",FriendlyTime.getFriendlyTime(_SafeStr_2452.localizationManager,(30000 - 0) / 1000 + 1,"",1));
         }
         if(!_SafeStr_8443 && !_hasErrors)
         {
            _SafeStr_7208.enable();
            _status.caption = "";
         }
         else
         {
            _SafeStr_7208.disable();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1985 = "_-326"
 * @identifier _SafeCls_2066 = "_-Cv"
 * @identifier _SafeCls_2080 = "_-PT"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafePkg_1450 = "_-Q1i"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_2784 = "_-vS"
 * @identifier _SafeStr_2814 = "_-31G"
 * @identifier _SafeStr_6663 = "_-2f"
 * @identifier _SafeStr_6799 = "_-J2T"
 * @identifier _SafeStr_7208 = "_-52n"
 * @identifier _SafeStr_7339 = "_-Nh"
 * @identifier _SafeStr_7547 = "_-M14"
 * @identifier _SafeStr_8443 = "_-ra"
 * @identifier _SafeStr_9376 = "_-MT"
 * @identifier _SafeStr_10940 = "_-U1D"
 */
