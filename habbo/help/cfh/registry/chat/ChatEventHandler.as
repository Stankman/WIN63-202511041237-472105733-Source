package com.sulake.habbo.help.cfh.registry.chat
{
   import _SafePkg_174._SafeCls_1994;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.freeflowchat.viewer.visualization.style.ChatStyle;
   import com.sulake.habbo.help.HabboHelp;
   import com.sulake.habbo.session._SafeCls_6113;
   import com.sulake.habbo.session.events.RoomSessionChatEvent;
   
   public class ChatEventHandler implements _SafeCls_47
   {
      
      private var _SafeStr_6578:HabboHelp;
      
      public function ChatEventHandler(param1:HabboHelp)
      {
         super();
         _SafeStr_6578 = param1;
         _SafeStr_6578.roomSessionManager.events.addEventListener("RSCE_CHAT_EVENT",onRoomChat);
      }
      
      public function dispose() : void
      {
         if(!disposed)
         {
            if(_SafeStr_6578)
            {
               _SafeStr_6578.roomSessionManager.events.removeEventListener("RSCE_CHAT_EVENT",onRoomChat);
               _SafeStr_6578 = null;
            }
         }
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_6578 == null;
      }
      
      private function onRoomChat(param1:RoomSessionChatEvent) : void
      {
         var _loc2_:_SafeCls_6113 = _SafeStr_6578.roomSessionManager.getSession(param1.session.roomId).userDataManager.getUserDataByIndex(param1.userId);
         var _loc3_:_SafeCls_1994 = _SafeStr_6578.navigator.enteredGuestRoomData;
         if(!_loc2_ || _loc2_.type != 1 || !_loc3_)
         {
            return;
         }
         var _loc4_:String = _loc3_ ? _loc3_.roomName : "Unknown Room";
         var _loc5_:ChatStyle = _SafeStr_6578.freeFlowChat.chatStyleLibrary.getStyle(param1.style) as ChatStyle;
         if(!_loc5_.isNotification)
         {
            _SafeStr_6578.chatRegistry.addItem(param1.session.roomId,_loc4_,_loc2_.webID,_loc2_.name,param1.text);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_1994 = "_-I17"
 * @identifier _SafeCls_6113 = "_-62m"
 * @identifier _SafePkg_174 = "_-y1E"
 * @identifier _SafeStr_6578 = "_-w1v"
 */
