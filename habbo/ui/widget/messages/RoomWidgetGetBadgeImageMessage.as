package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetGetBadgeImageMessage extends RoomWidgetMessage
   {
      
      public static const WIDGET_MESSAGE_GET_BADGE_IMAGE:String = "RWGOI_MESSAGE_GET_BADGE_IMAGE";
      
      private var _SafeStr_2649:String = "";
      
      public function RoomWidgetGetBadgeImageMessage(param1:String)
      {
         super("RWGOI_MESSAGE_GET_BADGE_IMAGE");
         _SafeStr_2649 = param1;
      }
      
      public function get badgeId() : String
      {
         return _SafeStr_2649;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2649 = "_-vB"
 */
