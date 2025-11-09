package com.sulake.habbo.room.events
{
   public class RoomEngineUseProductEvent extends RoomEngineObjectEvent
   {
      
      public static const USE_PRODUCT_FROM_ROOM:String = "ROSM_USE_PRODUCT_FROM_ROOM";
      
      public static const USE_PRODUCT_FROM_INVENTORY:String = "ROSM_USE_PRODUCT_FROM_INVENTORY";
      
      private var _SafeStr_9625:int;
      
      private var _SafeStr_9622:int;
      
      public function RoomEngineUseProductEvent(param1:String, param2:int, param3:int, param4:int, param5:int = -1, param6:int = -1, param7:Boolean = false, param8:Boolean = false)
      {
         super(param1,param2,param3,param4,param7,param8);
         _SafeStr_9625 = param5;
         _SafeStr_9622 = param6;
      }
      
      public function get inventoryStripId() : int
      {
         return _SafeStr_9625;
      }
      
      public function get furnitureTypeId() : int
      {
         return _SafeStr_9622;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_9622 = "_-b1C"
 * @identifier _SafeStr_9625 = "_-V2"
 */
