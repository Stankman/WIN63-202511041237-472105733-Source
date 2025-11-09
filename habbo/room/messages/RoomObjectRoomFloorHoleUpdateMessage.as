package com.sulake.habbo.room.messages
{
   import com.sulake.room.messages.RoomObjectUpdateMessage;
   
   public class RoomObjectRoomFloorHoleUpdateMessage extends RoomObjectUpdateMessage
   {
      
      public static const ADD_HOLE:String = "RORPFHUM_ADD";
      
      public static const REMOVE_HOLE:String = "RORPFHUM_REMOVE";
      
      private var _SafeStr_2391:String = "";
      
      private var _SafeStr_2485:int;
      
      private var _SafeStr_2146:int;
      
      private var _SafeStr_2143:int;
      
      private var _width:int;
      
      private var _SafeStr_2160:int;
      
      private var _SafeStr_3017:Boolean;
      
      public function RoomObjectRoomFloorHoleUpdateMessage(param1:String, param2:int, param3:int = 0, param4:int = 0, param5:int = 0, param6:int = 0, param7:Boolean = false)
      {
         super(null,null);
         _SafeStr_2391 = param1;
         _SafeStr_2485 = param2;
         _SafeStr_2146 = param3;
         _SafeStr_2143 = param4;
         _width = param5;
         _SafeStr_2160 = param6;
         _SafeStr_3017 = param7;
      }
      
      public function get type() : String
      {
         return _SafeStr_2391;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get x() : int
      {
         return _SafeStr_2146;
      }
      
      public function get y() : int
      {
         return _SafeStr_2143;
      }
      
      public function get width() : int
      {
         return _width;
      }
      
      public function get height() : int
      {
         return _SafeStr_2160;
      }
      
      public function get invert() : Boolean
      {
         return _SafeStr_3017;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2143 = "_-35"
 * @identifier _SafeStr_2146 = "_-B2y"
 * @identifier _SafeStr_2160 = "_-O1k"
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_3017 = "_-K2j"
 */
