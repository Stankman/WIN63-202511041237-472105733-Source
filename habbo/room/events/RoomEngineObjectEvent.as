package com.sulake.habbo.room.events
{
   public class RoomEngineObjectEvent extends RoomEngineEvent
   {
      
      public static const _SafeStr_10226:String = "REOE_SELECTED";
      
      public static const DESELECTED:String = "REOE_DESELECTED";
      
      public static const ADDED:String = "REOE_ADDED";
      
      public static const REMOVED:String = "REOE_REMOVED";
      
      public static const PLACED:String = "REOE_PLACED";
      
      public static const PLACED_ON_USER:String = "REOE_PLACED_ON_USER";
      
      public static const CONTENT_UPDATED:String = "REOE_CONTENT_UPDATED";
      
      public static const REQUEST_MOVE:String = "REOE_REQUEST_MOVE";
      
      public static const REQUEST_ROTATE:String = "REOE_REQUEST_ROTATE";
      
      public static const REQUEST_PICKUP:String = "REOE_REQUEST_PICKUP";
      
      public static const MOUSE_ENTER:String = "REOE_MOUSE_ENTER";
      
      public static const MOUSE_LEAVE:String = "REOE_MOUSE_LEAVE";
      
      private var _SafeStr_2599:int;
      
      private var _SafeStr_2537:int;
      
      public function RoomEngineObjectEvent(param1:String, param2:int, param3:int, param4:int, param5:Boolean = false, param6:Boolean = false)
      {
         super(param1,param2,param5,param6);
         _SafeStr_2599 = param3;
         _SafeStr_2537 = param4;
      }
      
      public function get objectId() : int
      {
         return _SafeStr_2599;
      }
      
      public function get category() : int
      {
         return _SafeStr_2537;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2537 = "_-mx"
 * @identifier _SafeStr_2599 = "_-b1d"
 * @identifier _SafeStr_10226 = "_-410"
 */
