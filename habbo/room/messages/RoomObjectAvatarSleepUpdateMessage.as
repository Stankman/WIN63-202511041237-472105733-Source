package com.sulake.habbo.room.messages
{
   public class RoomObjectAvatarSleepUpdateMessage extends RoomObjectUpdateStateMessage
   {
      
      private var _SafeStr_8858:Boolean;
      
      public function RoomObjectAvatarSleepUpdateMessage(param1:Boolean = false)
      {
         super();
         _SafeStr_8858 = param1;
      }
      
      public function get isSleeping() : Boolean
      {
         return _SafeStr_8858;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_8858 = "_-92H"
 */
