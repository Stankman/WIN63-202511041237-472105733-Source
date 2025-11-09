package com.sulake.habbo.room.events
{
   public class RoomEngineZoomEvent extends RoomEngineEvent
   {
      
      public static const ROOM_ZOOM:String = "REE_ROOM_ZOOM";
      
      private var _SafeStr_2467:Number = 1;
      
      private var _SafeStr_9988:Boolean = false;
      
      public function RoomEngineZoomEvent(param1:int, param2:Number, param3:* = false, param4:Boolean = false, param5:Boolean = false)
      {
         super("REE_ROOM_ZOOM",param1,param4,param5);
         _SafeStr_2467 = param2;
         _SafeStr_9988 = param3;
      }
      
      public function get level() : Number
      {
         return _SafeStr_2467;
      }
      
      public function get isFlipForced() : Boolean
      {
         return _SafeStr_9988;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2467 = "_-o5"
 * @identifier _SafeStr_9988 = "_-x1t"
 */
