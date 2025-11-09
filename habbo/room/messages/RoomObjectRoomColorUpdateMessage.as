package com.sulake.habbo.room.messages
{
   import com.sulake.room.messages.RoomObjectUpdateMessage;
   
   public class RoomObjectRoomColorUpdateMessage extends RoomObjectUpdateMessage
   {
      
      public static const BACKGROUND_COLOR:String = "RORCUM_BACKGROUND_COLOR";
      
      private var _SafeStr_2391:String = "";
      
      private var _color:uint = 0;
      
      private var _SafeStr_3568:int = 0;
      
      private var _SafeStr_9680:Boolean = true;
      
      public function RoomObjectRoomColorUpdateMessage(param1:String, param2:uint, param3:int, param4:Boolean)
      {
         super(null,null);
         _SafeStr_2391 = param1;
         _color = param2;
         _SafeStr_3568 = param3;
         _SafeStr_9680 = param4;
      }
      
      public function get type() : String
      {
         return _SafeStr_2391;
      }
      
      public function get color() : uint
      {
         return _color;
      }
      
      public function get light() : uint
      {
         return _SafeStr_3568;
      }
      
      public function get bgOnly() : Boolean
      {
         return _SafeStr_9680;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_3568 = "_-g1J"
 * @identifier _SafeStr_9680 = "_-B1A"
 */
