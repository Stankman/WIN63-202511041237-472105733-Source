package com.sulake.habbo.freeflowchat.data
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.freeflowchat.HabboFreeFlowChat;
   import com.sulake.habbo.game.events.GameChatEvent;
   import com.sulake.habbo.session.events.RoomSessionChatEvent;
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.utils.IVector3d;
   import flash.utils.getTimer;
   
   public class ChatEventHandler implements _SafeCls_47
   {
      
      public static const CHAT_STYLE_SNOWWAR_RED:int = 120;
      
      public static const CHAT_STYLE_SNOWWAR_BLUE:int = 121;
      
      private var _SafeStr_6578:HabboFreeFlowChat;
      
      private var _SafeStr_9866:uint = 0;
      
      private var _SafeStr_8524:uint = 0;
      
      public function ChatEventHandler(param1:HabboFreeFlowChat)
      {
         super();
         _SafeStr_6578 = param1;
         _SafeStr_6578.roomSessionManager.events.addEventListener("RSCE_CHAT_EVENT",onRoomChat);
         if(_SafeStr_6578.gameManager)
         {
            _SafeStr_6578.gameManager.events.addEventListener("gce_game_chat",gameEventHandler);
         }
      }
      
      public function dispose() : void
      {
         if(!disposed)
         {
            if(_SafeStr_6578)
            {
               _SafeStr_6578.roomSessionManager.events.removeEventListener("RSCE_CHAT_EVENT",onRoomChat);
               _SafeStr_6578.gameManager.events.removeEventListener("gce_game_chat",gameEventHandler);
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
         var _loc3_:IRoomObject = _SafeStr_6578.roomEngine.getRoomObject(param1.session.roomId,param1.userId,100);
         var _loc4_:IVector3d = null;
         if(_loc3_ != null)
         {
            _loc4_ = _loc3_.getLocation();
         }
         var _loc2_:uint = uint(getTimer());
         if(_loc2_ == _SafeStr_9866)
         {
            _SafeStr_8524 = _SafeStr_8524 + 1;
         }
         else
         {
            _SafeStr_8524 = 0;
         }
         _SafeStr_6578.insertChat(new ChatItem(param1,_loc2_ + _SafeStr_8524,_loc4_,param1.extraParam));
         _SafeStr_9866 = _loc2_;
      }
      
      private function gameEventHandler(param1:GameChatEvent) : void
      {
         var _loc3_:int = param1.teamId == 1 ? 121 : 120;
         var _loc2_:RoomSessionChatEvent = new RoomSessionChatEvent("RSCE_CHAT_EVENT",null,param1.userId,param1.message,0,_loc3_);
         _SafeStr_6578.insertChat(new ChatItem(_loc2_,getTimer(),null,0,param1.locX,param1.color,param1.figure,param1.name));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeStr_6578 = "_-w1v"
 * @identifier _SafeStr_8524 = "_-N2I"
 * @identifier _SafeStr_9866 = "_-J1H"
 */
