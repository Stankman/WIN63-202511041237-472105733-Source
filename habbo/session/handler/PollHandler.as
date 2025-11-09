package com.sulake.habbo.session.handler
{
   import _SafePkg_320._SafeCls_319;
   import _SafePkg_320._SafeCls_1124;
   import _SafePkg_320._SafeCls_624;
   import _SafePkg_1468._SafeCls_1555;
   import _SafePkg_1468._SafeCls_1817;
   import _SafePkg_1468._SafeCls_1467;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.habbo.session.IRoomHandlerListener;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.session.events.RoomSessionPollEvent;
   
   public class PollHandler extends BaseHandler
   {
      
      public function PollHandler(param1:IConnection, param2:IRoomHandlerListener)
      {
         super(param1,param2);
         if(!param1)
         {
            return;
         }
         param1.addMessageEvent(new _SafeCls_319(onPollContentsEvent));
         param1.addMessageEvent(new _SafeCls_1124(onPollOfferEvent));
         param1.addMessageEvent(new _SafeCls_624(onPollErrorEvent));
      }
      
      private function onPollOfferEvent(param1:_SafeCls_1124) : void
      {
         var _loc4_:RoomSessionPollEvent = null;
         if(!param1)
         {
            return;
         }
         var _loc3_:IRoomSession = listener.getSession(_SafeStr_6576);
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1817 = param1.getParser();
         _loc4_ = new RoomSessionPollEvent("RSPE_POLL_OFFER",_loc3_,_loc2_.id);
         _loc4_.summary = _loc2_.headline;
         _loc4_.summary = _loc2_.summary;
         listener.events.dispatchEvent(_loc4_);
      }
      
      private function onPollErrorEvent(param1:_SafeCls_624) : void
      {
         var _loc4_:RoomSessionPollEvent = null;
         if(!param1)
         {
            return;
         }
         var _loc3_:IRoomSession = listener.getSession(_SafeStr_6576);
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1555 = param1.getParser();
         _loc4_ = new RoomSessionPollEvent("RSPE_POLL_ERROR",_loc3_,-1);
         _loc4_.headline = "???";
         _loc4_.summary = "???";
         listener.events.dispatchEvent(_loc4_);
      }
      
      private function onPollContentsEvent(param1:_SafeCls_319) : void
      {
         var _loc4_:RoomSessionPollEvent = null;
         if(!param1)
         {
            return;
         }
         var _loc3_:IRoomSession = listener.getSession(_SafeStr_6576);
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1467 = param1.getParser();
         _loc4_ = new RoomSessionPollEvent("RSPE_POLL_CONTENT",_loc3_,_loc2_.id);
         _loc4_.startMessage = _loc2_.startMessage;
         _loc4_.endMessage = _loc2_.endMessage;
         _loc4_.numQuestions = _loc2_.numQuestions;
         _loc4_.questionArray = _loc2_.questionArray;
         _loc4_.npsPoll = _loc2_.npsPoll;
         listener.events.dispatchEvent(_loc4_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_319 = "_-817"
 * @identifier _SafeCls_624 = "_-kg"
 * @identifier _SafeCls_1124 = "_-O1a"
 * @identifier _SafeCls_1467 = "_-r13"
 * @identifier _SafeCls_1555 = "_-82v"
 * @identifier _SafeCls_1817 = "_-j7"
 * @identifier _SafePkg_320 = "_-B2L"
 * @identifier _SafePkg_1468 = "_-O2N"
 * @identifier _SafeStr_6576 = "_-rQ"
 */
