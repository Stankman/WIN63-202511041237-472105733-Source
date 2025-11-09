package com.sulake.habbo.session.handler
{
   import _SafePkg_1407._SafeCls_1953;
   import _SafePkg_1407._SafeCls_1406;
   import _SafePkg_1407._SafeCls_1937;
   import _SafePkg_1407._SafeCls_1766;
   import _SafePkg_1407._SafeCls_1825;
   import _SafePkg_1407._SafeCls_1479;
   import _SafePkg_172._SafeCls_816;
   import _SafePkg_172._SafeCls_1151;
   import _SafePkg_172._SafeCls_1097;
   import _SafePkg_172._SafeCls_494;
   import _SafePkg_172._SafeCls_734;
   import _SafePkg_172._SafeCls_1325;
   import _SafePkg_1361._SafeCls_1853;
   import _SafePkg_174._SafeCls_1248;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.utils.ErrorReportStorage;
   import com.sulake.habbo.session.IRoomHandlerListener;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.session.events.RoomSessionDoorbellEvent;
   import com.sulake.habbo.session.events.RoomSessionQueueEvent;
   
   public class RoomSessionHandler extends BaseHandler
   {
      
      public static const _SafeStr_10619:String = "RS_CONNECTED";
      
      public static const _SafeStr_10996:String = "RS_READY";
      
      public static const _SafeStr_10363:String = "RS_DISCONNECTED";
      
      public function RoomSessionHandler(param1:IConnection, param2:IRoomHandlerListener)
      {
         super(param1,param2);
         if(param1 == null)
         {
            return;
         }
         param1.addMessageEvent(new _SafeCls_1325(onRoomConnected));
         param1.addMessageEvent(new _SafeCls_494(onFlatAccessible));
         param1.addMessageEvent(new _SafeCls_1097(onRoomReady));
         param1.addMessageEvent(new _SafeCls_816(onRoomDisconnected));
         param1.addMessageEvent(new _SafeCls_1248(onFlatAccessDenied));
         param1.addMessageEvent(new _SafeCls_1151(onRoomQueueStatus));
         param1.addMessageEvent(new _SafeCls_734(onYouAreSpectator));
      }
      
      private function onRoomConnected(param1:_SafeCls_1325) : void
      {
         var _loc2_:_SafeCls_1406 = param1.getParser();
         if(_loc2_ == null)
         {
            return;
         }
         if(listener)
         {
            listener.sessionUpdate(_loc2_.flatId,"RS_CONNECTED");
         }
      }
      
      private function onFlatAccessible(param1:_SafeCls_494) : void
      {
         var _loc3_:IRoomSession = null;
         var _loc2_:_SafeCls_1825 = param1.getParser();
         if(_loc2_ == null)
         {
            return;
         }
         var _loc4_:String = _loc2_.userName;
         if(_loc4_ != null && _loc4_.length > 0)
         {
            if(listener && listener.events)
            {
               _loc3_ = listener.getSession(_loc2_.flatId);
               if(_loc3_ != null)
               {
                  listener.events.dispatchEvent(new RoomSessionDoorbellEvent("RSDE_ACCEPTED",_loc3_,_loc4_));
               }
            }
         }
      }
      
      private function onRoomReady(param1:_SafeCls_1097) : void
      {
         var _loc2_:_SafeCls_1479 = param1.getParser();
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:int = _loc2_.roomId;
         ErrorReportStorage.addDebugData("RoomID","Room id: " + _loc3_);
         if(listener)
         {
            listener.sessionReinitialize(_loc3_,_loc3_);
            listener.sessionUpdate(_loc3_,"RS_READY");
         }
      }
      
      private function onFlatAccessDenied(param1:_SafeCls_1248) : void
      {
         var _loc3_:IRoomSession = null;
         var _loc2_:_SafeCls_1853 = param1.getParser();
         if(_loc2_ == null)
         {
            return;
         }
         var _loc4_:String = _loc2_.userName;
         if(_loc4_ == null || _loc4_.length == 0)
         {
            if(listener)
            {
               listener.sessionUpdate(_loc2_.flatId,"RS_DISCONNECTED");
            }
         }
         else if(listener && listener.events)
         {
            _loc3_ = listener.getSession(_loc2_.flatId);
            if(_loc3_ != null)
            {
               listener.events.dispatchEvent(new RoomSessionDoorbellEvent("RSDE_REJECTED",_loc3_,_loc4_));
            }
         }
      }
      
      private function onRoomDisconnected(param1:IMessageEvent) : void
      {
         var _loc2_:int = _SafeStr_6576;
         ErrorReportStorage.addDebugData("RoomID","");
         if(listener)
         {
            listener.sessionUpdate(_loc2_,"RS_DISCONNECTED");
         }
      }
      
      private function onRoomQueueStatus(param1:_SafeCls_1151) : void
      {
         var _loc5_:_SafeCls_1953 = null;
         var _loc6_:RoomSessionQueueEvent = null;
         var _loc2_:Array = null;
         if(listener == null || listener.events == null)
         {
            return;
         }
         var _loc3_:_SafeCls_1937 = param1.getParser();
         if(_loc3_ == null)
         {
            return;
         }
         var _loc4_:IRoomSession = listener.getSession(_loc3_.flatId);
         if(_loc4_ == null)
         {
            return;
         }
         var _loc8_:Array = _loc3_.getQueueSetTargets();
         var _loc9_:int = _loc3_.activeTarget;
         for each(var _loc10_ in _loc8_)
         {
            _loc5_ = _loc3_.getQueueSet(_loc10_);
            _loc6_ = new RoomSessionQueueEvent(_loc4_,_loc5_.name,_loc5_.target,_loc5_.target == _loc9_);
            _loc2_ = _loc5_.queueTypes;
            for each(var _loc7_ in _loc2_)
            {
               _loc6_.addQueue(_loc7_,_loc5_.getQueueSize(_loc7_));
            }
            listener.events.dispatchEvent(_loc6_);
         }
      }
      
      private function onYouAreSpectator(param1:_SafeCls_734) : void
      {
         if(listener == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1766 = param1.getParser();
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:IRoomSession = listener.getSession(_loc2_.flatId);
         if(_loc3_ == null)
         {
            return;
         }
         _loc3_.isSpectatorMode = true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_494 = "_-e1N"
 * @identifier _SafeCls_734 = "_-q2"
 * @identifier _SafeCls_816 = "_-41H"
 * @identifier _SafeCls_1097 = "_-Y13"
 * @identifier _SafeCls_1151 = "_-Fn"
 * @identifier _SafeCls_1248 = "_-fu"
 * @identifier _SafeCls_1325 = "_-x1o"
 * @identifier _SafeCls_1406 = "_-5x"
 * @identifier _SafeCls_1479 = "_-U18"
 * @identifier _SafeCls_1766 = "_-GR"
 * @identifier _SafeCls_1825 = "_-N1D"
 * @identifier _SafeCls_1853 = "_-K2I"
 * @identifier _SafeCls_1937 = "_-Dk"
 * @identifier _SafeCls_1953 = "_-41i"
 * @identifier _SafePkg_172 = "_-l18"
 * @identifier _SafePkg_174 = "_-y1E"
 * @identifier _SafePkg_1361 = "_-sB"
 * @identifier _SafePkg_1407 = "_-W15"
 * @identifier _SafeStr_6576 = "_-rQ"
 * @identifier _SafeStr_10363 = "_-bc"
 * @identifier _SafeStr_10619 = "_-M1L"
 * @identifier _SafeStr_10996 = "_-V11"
 */
