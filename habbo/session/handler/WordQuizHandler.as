package com.sulake.habbo.session.handler
{
   import _SafePkg_320._SafeCls_671;
   import _SafePkg_320._SafeCls_903;
   import _SafePkg_320._SafeCls_393;
   import _SafePkg_1468._SafeCls_1558;
   import _SafePkg_1468._SafeCls_1847;
   import _SafePkg_1468._SafeCls_1657;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.habbo.session.IRoomHandlerListener;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.session.events.RoomSessionWordQuizEvent;
   
   public class WordQuizHandler extends BaseHandler
   {
      
      public function WordQuizHandler(param1:IConnection, param2:IRoomHandlerListener)
      {
         super(param1,param2);
         if(!param1)
         {
            return;
         }
         param1.addMessageEvent(new _SafeCls_393(onQuestionStatus));
         param1.addMessageEvent(new _SafeCls_903(onQuestionAnsweredEvent));
         param1.addMessageEvent(new _SafeCls_671(onQuestionFinishedEvent));
      }
      
      private function onQuestionStatus(param1:_SafeCls_393) : void
      {
         var _loc4_:RoomSessionWordQuizEvent = null;
         if(!param1)
         {
            return;
         }
         var _loc3_:IRoomSession = listener.getSession(_SafeStr_6576);
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1847 = param1.getParser();
         _loc4_ = new RoomSessionWordQuizEvent("RWPUW_NEW_QUESTION",_loc3_,_loc2_.pollId);
         _loc4_.question = _loc2_.question;
         _loc4_.duration = _loc2_.duration;
         _loc4_.pollType = _loc2_.pollType;
         _loc4_.questionId = _loc2_.questionId;
         _loc4_.pollId = _loc2_.pollId;
         listener.events.dispatchEvent(_loc4_);
      }
      
      private function onQuestionAnsweredEvent(param1:_SafeCls_903) : void
      {
         var _loc4_:RoomSessionWordQuizEvent = null;
         if(!param1)
         {
            return;
         }
         var _loc3_:IRoomSession = listener.getSession(_SafeStr_6576);
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1657 = param1.getParser();
         _loc4_ = new RoomSessionWordQuizEvent("RWPUW_QUESTION_ANSWERED",_loc3_,_loc2_.userId);
         _loc4_.value = _loc2_.value;
         _loc4_.userId = _loc2_.userId;
         _loc4_.answerCounts = _loc2_.answerCounts;
         listener.events.dispatchEvent(_loc4_);
      }
      
      private function onQuestionFinishedEvent(param1:_SafeCls_671) : void
      {
         var _loc4_:RoomSessionWordQuizEvent = null;
         if(!param1)
         {
            return;
         }
         var _loc3_:IRoomSession = listener.getSession(_SafeStr_6576);
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1558 = param1.getParser();
         _loc4_ = new RoomSessionWordQuizEvent("RWPUW_QUESION_FINSIHED",_loc3_);
         _loc4_.questionId = _loc2_.questionId;
         _loc4_.answerCounts = _loc2_.answerCounts;
         listener.events.dispatchEvent(_loc4_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_393 = "_-n1m"
 * @identifier _SafeCls_671 = "_-72c"
 * @identifier _SafeCls_903 = "_-91e"
 * @identifier _SafeCls_1558 = "_-EI"
 * @identifier _SafeCls_1657 = "_-N1l"
 * @identifier _SafeCls_1847 = "_-F1T"
 * @identifier _SafePkg_320 = "_-B2L"
 * @identifier _SafePkg_1468 = "_-O2N"
 * @identifier _SafeStr_6576 = "_-rQ"
 */
