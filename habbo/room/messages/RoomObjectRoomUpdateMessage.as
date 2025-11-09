package com.sulake.habbo.room.messages
{
   import com.sulake.room.messages.RoomObjectUpdateMessage;
   
   public class RoomObjectRoomUpdateMessage extends RoomObjectUpdateMessage
   {
      
      public static const ROOM_WALL_UPDATE:String = "RORUM_ROOM_WALL_UPDATE";
      
      public static const ROOM_FLOOR_UPDATE:String = "RORUM_ROOM_FLOOR_UPDATE";
      
      public static const ROOM_LANDSCAPE_UPDATE:String = "RORUM_ROOM_LANDSCAPE_UPDATE";
      
      private var _SafeStr_2391:String = "";
      
      private var _value:String = "";
      
      public function RoomObjectRoomUpdateMessage(param1:String, param2:String)
      {
         super(null,null);
         _SafeStr_2391 = param1;
         _value = param2;
      }
      
      public function get type() : String
      {
         return _SafeStr_2391;
      }
      
      public function get value() : String
      {
         return _value;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2391 = "_-E2f"
 */
