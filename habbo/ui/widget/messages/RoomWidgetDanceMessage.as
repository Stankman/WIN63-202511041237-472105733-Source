package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetDanceMessage extends RoomWidgetMessage
   {
      
      public static const _SafeStr_10773:String = "RWCM_MESSAGE_DANCE";
      
      public static const _SafeStr_10721:int = 0;
      
      public static const _SafeStr_9634:Array = [2,3,4];
      
      private var _style:int = 0;
      
      public function RoomWidgetDanceMessage(param1:int)
      {
         super("RWCM_MESSAGE_DANCE");
         _style = param1;
      }
      
      public function get style() : int
      {
         return _style;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_9634 = "_-dh"
 * @identifier _SafeStr_10721 = "_-G16"
 * @identifier _SafeStr_10773 = "_-41B"
 */
