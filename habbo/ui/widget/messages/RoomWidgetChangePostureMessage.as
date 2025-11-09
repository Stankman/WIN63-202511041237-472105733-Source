package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetChangePostureMessage extends RoomWidgetMessage
   {
      
      public static const WIDGET_MESSAGE_CHANGE_POSTURE:String = "RWCPM_MESSAGE_CHANGE_POSTURE";
      
      public static const POSTURE_STAND:int = 0;
      
      public static const POSTURE_SIT:int = 1;
      
      private var _SafeStr_3734:int = 0;
      
      public function RoomWidgetChangePostureMessage(param1:int)
      {
         super("RWCPM_MESSAGE_CHANGE_POSTURE");
         _SafeStr_3734 = param1;
      }
      
      public function get posture() : int
      {
         return _SafeStr_3734;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_3734 = "_-J1M"
 */
