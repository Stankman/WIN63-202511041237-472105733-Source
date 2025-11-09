package com.sulake.habbo.room.messages
{
   public class RoomObjectAvatarTypingUpdateMessage extends RoomObjectUpdateStateMessage
   {
      
      private var _SafeStr_2764:Boolean;
      
      public function RoomObjectAvatarTypingUpdateMessage(param1:Boolean = false)
      {
         super();
         _SafeStr_2764 = param1;
      }
      
      public function get isTyping() : Boolean
      {
         return _SafeStr_2764;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2764 = "_-e1B"
 */
