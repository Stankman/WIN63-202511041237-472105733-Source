package com.sulake.habbo.freeflowchat.data
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.freeflowchat.HabboFreeFlowChat;
   import com.sulake.habbo.session.events.RoomSessionEvent;
   
   public class RoomSessionEventHandler implements _SafeCls_47
   {
      
      private var _SafeStr_6578:HabboFreeFlowChat;
      
      public function RoomSessionEventHandler(param1:HabboFreeFlowChat)
      {
         super();
         _SafeStr_6578 = param1;
         _SafeStr_6578.roomSessionManager.events.addEventListener("RSE_CREATED",onRoomSessionCreated);
         _SafeStr_6578.roomSessionManager.events.addEventListener("RSE_ENDED",onRoomSessionEnded);
      }
      
      public function dispose() : void
      {
         if(!disposed)
         {
            if(_SafeStr_6578)
            {
               _SafeStr_6578.roomSessionManager.events.removeEventListener("RSE_CREATED",onRoomSessionCreated);
               _SafeStr_6578.roomSessionManager.events.removeEventListener("RSE_ENDED",onRoomSessionEnded);
               _SafeStr_6578 = null;
            }
         }
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_6578 == null;
      }
      
      private function onRoomSessionCreated(param1:RoomSessionEvent) : void
      {
         _SafeStr_6578.roomEntered();
      }
      
      private function onRoomSessionEnded(param1:RoomSessionEvent) : void
      {
         _SafeStr_6578.roomLeft();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeStr_6578 = "_-w1v"
 */
