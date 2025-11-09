package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetChatSelectAvatarMessage extends RoomWidgetMessage
   {
      
      public static const WIDGET_MESSAGE_SELECT_AVATAR:String = "RWCSAM_MESSAGE_SELECT_AVATAR";
      
      private var _SafeStr_2599:int;
      
      private var _userName:String;
      
      private var _SafeStr_2585:int;
      
      public function RoomWidgetChatSelectAvatarMessage(param1:String, param2:int, param3:String, param4:int)
      {
         super(param1);
         _SafeStr_2599 = param2;
         _SafeStr_2585 = param4;
         _userName = param3;
      }
      
      public function get objectId() : int
      {
         return _SafeStr_2599;
      }
      
      public function get userName() : String
      {
         return _userName;
      }
      
      public function get roomId() : int
      {
         return _SafeStr_2585;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2585 = "_-s1W"
 * @identifier _SafeStr_2599 = "_-b1d"
 */
