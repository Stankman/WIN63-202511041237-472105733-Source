package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetGetObjectLocationMessage extends RoomWidgetMessage
   {
      
      public static const _SafeStr_10310:String = "RWGOI_MESSAGE_GET_OBJECT_LOCATION";
      
      public static const _SafeStr_10399:String = "RWGOI_MESSAGE_GET_GAME_OBJECT_LOCATION";
      
      private var _SafeStr_2599:int;
      
      private var _SafeStr_8574:int;
      
      public function RoomWidgetGetObjectLocationMessage(param1:String, param2:int, param3:int)
      {
         super(param1);
         _SafeStr_2599 = param2;
         _SafeStr_8574 = param3;
      }
      
      public function get objectId() : int
      {
         return _SafeStr_2599;
      }
      
      public function get objectType() : int
      {
         return _SafeStr_8574;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2599 = "_-b1d"
 * @identifier _SafeStr_8574 = "_-QE"
 * @identifier _SafeStr_10310 = "_-G2H"
 * @identifier _SafeStr_10399 = "_-32u"
 */
