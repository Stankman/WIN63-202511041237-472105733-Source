package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetStickieSendUpdateMessage extends RoomWidgetMessage
   {
      
      public static const _SafeStr_10791:String = "RWSUM_STICKIE_SEND_UPDATE";
      
      public static const _SafeStr_10498:String = "RWSUM_STICKIE_SEND_DELETE";
      
      private var _SafeStr_2599:int;
      
      private var _text:String;
      
      private var _SafeStr_3666:String;
      
      public function RoomWidgetStickieSendUpdateMessage(param1:String, param2:int, param3:String = "", param4:String = "")
      {
         super(param1);
         _SafeStr_2599 = param2;
         _text = param3;
         _SafeStr_3666 = param4;
      }
      
      public function get objectId() : int
      {
         return _SafeStr_2599;
      }
      
      public function get text() : String
      {
         return _text;
      }
      
      public function get colorHex() : String
      {
         return _SafeStr_3666;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2599 = "_-b1d"
 * @identifier _SafeStr_3666 = "_-Pt"
 * @identifier _SafeStr_10498 = "_-c1l"
 * @identifier _SafeStr_10791 = "_-OS"
 */
