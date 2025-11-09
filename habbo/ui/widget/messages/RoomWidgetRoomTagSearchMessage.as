package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetRoomTagSearchMessage extends RoomWidgetMessage
   {
      
      public static const ROOM_TAG_SEARCH:String = "RWRTSM_ROOM_TAG_SEARCH";
      
      private var _SafeStr_3232:String = "";
      
      public function RoomWidgetRoomTagSearchMessage(param1:String)
      {
         super("RWRTSM_ROOM_TAG_SEARCH");
         _SafeStr_3232 = param1;
      }
      
      public function get tag() : String
      {
         return _SafeStr_3232;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_3232 = "_-x1Z"
 */
