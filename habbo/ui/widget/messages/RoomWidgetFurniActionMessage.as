package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetFurniActionMessage extends RoomWidgetMessage
   {
      
      public static const ROTATE:String = "RWFUAM_ROTATE";
      
      public static const MOVE:String = "RWFAM_MOVE";
      
      public static const _SafeStr_10472:String = "RWFAM_PICKUP";
      
      public static const _SafeStr_10704:String = "RWFAM_EJECT";
      
      public static const USE:String = "RWFAM_USE";
      
      public static const SAVE_STUFF_DATA:String = "RWFAM_SAVE_STUFF_DATA";
      
      public static const _SafeStr_10201:String = "RWFAM_WIRED_INSPECT";
      
      private var _SafeStr_2624:int = 0;
      
      private var _SafeStr_9854:int = 0;
      
      private var _offerId:int;
      
      private var _SafeStr_10013:String;
      
      public function RoomWidgetFurniActionMessage(param1:String, param2:int, param3:int, param4:int = -1, param5:String = null)
      {
         super(param1);
         _SafeStr_2624 = param2;
         _SafeStr_9854 = param3;
         _offerId = param4;
         _SafeStr_10013 = param5;
      }
      
      public function get furniId() : int
      {
         return _SafeStr_2624;
      }
      
      public function get furniCategory() : int
      {
         return _SafeStr_9854;
      }
      
      public function get objectData() : String
      {
         return _SafeStr_10013;
      }
      
      public function get offerId() : int
      {
         return _offerId;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2624 = "_-iO"
 * @identifier _SafeStr_9854 = "_-Z1S"
 * @identifier _SafeStr_10013 = "_-G1M"
 * @identifier _SafeStr_10201 = "_-32E"
 * @identifier _SafeStr_10472 = "_-T16"
 * @identifier _SafeStr_10704 = "_-x1A"
 */
