package com.sulake.habbo.room.messages
{
   public class RoomObjectAvatarMutedUpdateMessage extends RoomObjectUpdateStateMessage
   {
      
      private var _SafeStr_9751:Boolean;
      
      public function RoomObjectAvatarMutedUpdateMessage(param1:Boolean = false)
      {
         super();
         _SafeStr_9751 = param1;
      }
      
      public function get isMuted() : Boolean
      {
         return _SafeStr_9751;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_9751 = "_-aP"
 */
