package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetRoomObjectMessage extends RoomWidgetMessage
   {
      
      public static const GET_OBJECT_INFO:String = "RWROM_GET_OBJECT_INFO";
      
      public static const GET_OBJECT_NAME:String = "RWROM_GET_OBJECT_NAME";
      
      public static const _SafeStr_10559:String = "RWROM_SELECT_OBJECT";
      
      public static const GET_OWN_CHARACTER_INFO:String = "RWROM_GET_OWN_CHARACTER_INFO";
      
      public static const GET_AVATAR_LIST:String = "RWROM_GET_AVATAR_LIST";
      
      private var _SafeStr_2485:int = 0;
      
      private var _SafeStr_2537:int = 0;
      
      public function RoomWidgetRoomObjectMessage(param1:String, param2:int, param3:int)
      {
         super(param1);
         _SafeStr_2485 = param2;
         _SafeStr_2537 = param3;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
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
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_2537 = "_-mx"
 * @identifier _SafeStr_10559 = "_-gT"
 */
