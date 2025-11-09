package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetRoomObjectNameEvent extends RoomWidgetUpdateEvent
   {
      
      public static const OBJECT_NAME:String = "RWONE_TYPE";
      
      private var _SafeStr_2533:int;
      
      private var _SafeStr_2537:int;
      
      private var _userName:String;
      
      private var _SafeStr_3373:int;
      
      private var _SafeStr_2934:int;
      
      public function RoomWidgetRoomObjectNameEvent(param1:int, param2:int, param3:String, param4:int, param5:int)
      {
         _SafeStr_2533 = param1;
         _SafeStr_2537 = param2;
         _userName = param3;
         _SafeStr_3373 = param4;
         _SafeStr_2934 = param5;
         super("RWONE_TYPE",false,false);
      }
      
      public function get userId() : int
      {
         return _SafeStr_2533;
      }
      
      public function get category() : int
      {
         return _SafeStr_2537;
      }
      
      public function get userName() : String
      {
         return _userName;
      }
      
      public function get userType() : int
      {
         return _SafeStr_3373;
      }
      
      public function get roomIndex() : int
      {
         return _SafeStr_2934;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2533 = "_-g1E"
 * @identifier _SafeStr_2537 = "_-mx"
 * @identifier _SafeStr_2934 = "_-U16"
 * @identifier _SafeStr_3373 = "_-D1G"
 */
