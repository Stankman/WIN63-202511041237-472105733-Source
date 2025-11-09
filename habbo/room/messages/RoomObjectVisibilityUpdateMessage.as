package com.sulake.habbo.room.messages
{
   import com.sulake.room.messages.RoomObjectUpdateMessage;
   
   public class RoomObjectVisibilityUpdateMessage extends RoomObjectUpdateMessage
   {
      
      public static const _SafeStr_10228:String = "ROVUM_ENABLED";
      
      public static const _SafeStr_10481:String = "ROVUM_DISABLED";
      
      private var _SafeStr_2391:String;
      
      public function RoomObjectVisibilityUpdateMessage(param1:String)
      {
         super(null,null);
         _SafeStr_2391 = param1;
      }
      
      public function get type() : String
      {
         return _SafeStr_2391;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_10228 = "_-wk"
 * @identifier _SafeStr_10481 = "_-C2Y"
 */
