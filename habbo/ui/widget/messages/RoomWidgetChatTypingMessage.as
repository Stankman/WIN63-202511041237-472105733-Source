package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetChatTypingMessage extends RoomWidgetMessage
   {
      
      public static const TYPING_STATUS:String = "RWCTM_TYPING_STATUS";
      
      private var _SafeStr_2764:Boolean;
      
      public function RoomWidgetChatTypingMessage(param1:Boolean)
      {
         super("RWCTM_TYPING_STATUS");
         _SafeStr_2764 = param1;
      }
      
      public function get isTyping() : Boolean
      {
         return _SafeStr_2764;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2764 = "_-e1B"
 */
