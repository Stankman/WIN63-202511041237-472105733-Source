package com.sulake.habbo.room.events
{
   public class RoomEngineObjectPlacedOnUserEvent extends RoomEngineObjectEvent
   {
      
      private var _SafeStr_9613:int;
      
      private var _SafeStr_9626:int;
      
      public function RoomEngineObjectPlacedOnUserEvent(param1:String, param2:int, param3:int, param4:int, param5:int, param6:int, param7:Boolean = false, param8:Boolean = false)
      {
         super(param1,param2,param3,param4,param7,param8);
         _SafeStr_9613 = droppedObjectId;
         _SafeStr_9626 = param6;
      }
      
      public function get droppedObjectId() : int
      {
         return _SafeStr_9613;
      }
      
      public function get droppedObjectCategory() : int
      {
         return _SafeStr_9626;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_9613 = "_-q1J"
 * @identifier _SafeStr_9626 = "_-oL"
 */
