package com.sulake.habbo.room.events
{
   public class RoomEngineRoomColorEvent extends RoomEngineEvent
   {
      
      public static const ROOM_COLOR:String = "REE_ROOM_COLOR";
      
      private var _color:uint;
      
      private var _SafeStr_10031:uint;
      
      private var _SafeStr_9680:Boolean;
      
      public function RoomEngineRoomColorEvent(param1:int, param2:uint, param3:uint, param4:Boolean, param5:Boolean = false, param6:Boolean = false)
      {
         super("REE_ROOM_COLOR",param1,param5,param6);
         _color = param2;
         _SafeStr_10031 = param3;
         _SafeStr_9680 = param4;
      }
      
      public function get color() : uint
      {
         return _color;
      }
      
      public function get brightness() : uint
      {
         return _SafeStr_10031;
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
 * @identifier _SafeStr_9680 = "_-B1A"
 * @identifier _SafeStr_10031 = "_-GU"
 */
