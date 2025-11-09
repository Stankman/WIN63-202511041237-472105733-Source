package com.sulake.habbo.session.handler
{
   import _SafePkg_1361._SafeCls_1399;
   import _SafePkg_174._SafeCls_1994;
   import _SafePkg_174._SafeCls_1096;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.habbo.session.IRoomHandlerListener;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.session.events.RoomSessionEvent;
   import com.sulake.habbo.session.events.RoomSessionPropertyUpdateEvent;
   
   public class RoomDataHandler extends BaseHandler
   {
      
      public function RoomDataHandler(param1:IConnection, param2:IRoomHandlerListener)
      {
         super(param1,param2);
         if(param1 == null)
         {
            return;
         }
         param1.addMessageEvent(new _SafeCls_1096(onRoomResult));
      }
      
      private function onRoomResult(param1:IMessageEvent) : void
      {
         var _loc5_:_SafeCls_1096 = param1 as _SafeCls_1096;
         if(_loc5_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1399 = _loc5_.getParser();
         if(_loc2_.roomForward)
         {
            return;
         }
         var _loc3_:IRoomSession = listener.getSession(_SafeStr_6576);
         if(_loc3_ == null)
         {
            return;
         }
         var _loc4_:_SafeCls_1994 = _loc2_.data;
         _loc3_.tradeMode = _loc4_.tradeMode;
         _loc3_.isGuildRoom = _loc4_.habboGroupId != 0;
         _loc3_.doorMode = _loc4_.doorMode;
         _loc3_.arePetsAllowed = _loc4_.allowPets;
         _loc3_.roomModerationSettings = _loc2_.roomModerationSettings;
         listener.events.dispatchEvent(new RoomSessionPropertyUpdateEvent("RSDUE_ALLOW_PETS",_loc3_));
         listener.events.dispatchEvent(new RoomSessionEvent("RSE_ROOM_DATA",_loc3_));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1096 = "_-I1A"
 * @identifier _SafeCls_1399 = "_-V1r"
 * @identifier _SafeCls_1994 = "_-I17"
 * @identifier _SafePkg_174 = "_-y1E"
 * @identifier _SafePkg_1361 = "_-sB"
 * @identifier _SafeStr_6576 = "_-rQ"
 */
