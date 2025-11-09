package com.sulake.habbo.room.messages
{
   public class RoomObjectAvatarCarryObjectUpdateMessage extends RoomObjectUpdateStateMessage
   {
      
      private var _SafeStr_2250:int;
      
      private var _itemName:String;
      
      public function RoomObjectAvatarCarryObjectUpdateMessage(param1:int, param2:String)
      {
         super();
         _SafeStr_2250 = param1;
         _itemName = param2;
      }
      
      public function get itemType() : int
      {
         return _SafeStr_2250;
      }
      
      public function get itemName() : String
      {
         return _itemName;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2250 = "_-E1Q"
 */
