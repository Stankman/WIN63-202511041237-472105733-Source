package com.sulake.habbo.room.events
{
   import com.sulake.room.events.RoomObjectMouseEvent;
   import com.sulake.room.object.IRoomObject;
   
   public class RoomObjectTileMouseEvent extends RoomObjectMouseEvent
   {
      
      private var _SafeStr_9159:Number;
      
      private var _SafeStr_9213:Number;
      
      private var _SafeStr_9345:Number;
      
      public function RoomObjectTileMouseEvent(param1:String, param2:IRoomObject, param3:String, param4:Number, param5:Number, param6:Number, param7:Boolean = false, param8:Boolean = false, param9:Boolean = false, param10:Boolean = false, param11:Boolean = false, param12:Boolean = false)
      {
         super(param1,param2,param3,param7,param8,param9,param10,param11,param12);
         _SafeStr_9159 = param4;
         _SafeStr_9213 = param5;
         _SafeStr_9345 = param6;
      }
      
      public function get tileX() : Number
      {
         return _SafeStr_9159;
      }
      
      public function get tileY() : Number
      {
         return _SafeStr_9213;
      }
      
      public function get tileZ() : Number
      {
         return _SafeStr_9345;
      }
      
      public function get tileXAsInt() : int
      {
         return _SafeStr_9159 + 0.499;
      }
      
      public function get tileYAsInt() : int
      {
         return _SafeStr_9213 + 0.499;
      }
      
      public function get tileZAsInt() : int
      {
         return _SafeStr_9345 + 0.499;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_9159 = "_-bI"
 * @identifier _SafeStr_9213 = "_-yw"
 * @identifier _SafeStr_9345 = "_-T1F"
 */
