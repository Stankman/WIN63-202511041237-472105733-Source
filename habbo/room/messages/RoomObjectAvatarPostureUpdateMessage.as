package com.sulake.habbo.room.messages
{
   public class RoomObjectAvatarPostureUpdateMessage extends RoomObjectUpdateStateMessage
   {
      
      private var _SafeStr_9512:String;
      
      private var _SafeStr_2329:String;
      
      public function RoomObjectAvatarPostureUpdateMessage(param1:String, param2:String = "")
      {
         super();
         _SafeStr_9512 = param1;
         _SafeStr_2329 = param2;
      }
      
      public function get postureType() : String
      {
         return _SafeStr_9512;
      }
      
      public function get parameter() : String
      {
         return _SafeStr_2329;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2329 = "_-a1Y"
 * @identifier _SafeStr_9512 = "_-u1f"
 */
