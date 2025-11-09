package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetGetBadgeDetailsMessage extends RoomWidgetMessage
   {
      
      public static const WIDGET_MESSAGE_GET_BADGE_DETAILS:String = "RWGOI_MESSAGE_GET_BADGE_DETAILS";
      
      private var _SafeStr_9664:Boolean;
      
      private var _groupId:int = 0;
      
      public function RoomWidgetGetBadgeDetailsMessage(param1:Boolean, param2:int)
      {
         super("RWGOI_MESSAGE_GET_BADGE_DETAILS");
         _SafeStr_9664 = param1;
         _groupId = param2;
      }
      
      public function get own() : Boolean
      {
         return _SafeStr_9664;
      }
      
      public function get groupId() : int
      {
         return _groupId;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_9664 = "_-W1k"
 */
