package com.sulake.habbo.room.messages
{
   public class RoomObjectAvatarUseObjectUpdateMessage extends RoomObjectUpdateStateMessage
   {
      
      private var _SafeStr_2250:int;
      
      public function RoomObjectAvatarUseObjectUpdateMessage(param1:int)
      {
         super();
         _SafeStr_2250 = param1;
      }
      
      public function get itemType() : int
      {
         return _SafeStr_2250;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2250 = "_-E1Q"
 */
