package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetSpamWallPostItFinishEditingMessage extends RoomWidgetMessage
   {
      
      public static const SEND_POSTIT_DATA:String = "RWSWPFEE_SEND_POSTIT_DATA";
      
      private var _SafeStr_2599:int;
      
      private var _SafeStr_2734:String;
      
      private var _text:String;
      
      private var _SafeStr_3666:String;
      
      public function RoomWidgetSpamWallPostItFinishEditingMessage(param1:String, param2:int, param3:String, param4:String, param5:String)
      {
         super(param1);
         _SafeStr_2599 = param2;
         _SafeStr_2734 = param3;
         _text = param4;
         _SafeStr_3666 = param5;
      }
      
      public function get location() : String
      {
         return _SafeStr_2734;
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
 * @identifier _SafeStr_2734 = "_-11y"
 * @identifier _SafeStr_3666 = "_-Pt"
 */
