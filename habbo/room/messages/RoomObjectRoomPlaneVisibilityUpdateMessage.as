package com.sulake.habbo.room.messages
{
   import com.sulake.room.messages.RoomObjectUpdateMessage;
   
   public class RoomObjectRoomPlaneVisibilityUpdateMessage extends RoomObjectUpdateMessage
   {
      
      public static const _SafeStr_10872:String = "RORPVUM_WALL_VISIBILITY";
      
      public static const _SafeStr_10574:String = "RORPVUM_FLOOR_VISIBILITY";
      
      private var _SafeStr_2391:String = "";
      
      private var _SafeStr_3008:Boolean = false;
      
      public function RoomObjectRoomPlaneVisibilityUpdateMessage(param1:String, param2:Boolean)
      {
         super(null,null);
         _SafeStr_2391 = param1;
         _SafeStr_3008 = param2;
      }
      
      public function get type() : String
      {
         return _SafeStr_2391;
      }
      
      public function get visible() : Boolean
      {
         return _SafeStr_3008;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_3008 = "_-Te"
 * @identifier _SafeStr_10574 = "_-M17"
 * @identifier _SafeStr_10872 = "_-Q1u"
 */
