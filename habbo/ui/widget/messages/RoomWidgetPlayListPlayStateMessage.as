package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetPlayListPlayStateMessage extends RoomWidgetMessage
   {
      
      public static const TOGGLE_PLAY_PAUSE:String = "RWPLPS_TOGGLE_PLAY_PAUSE";
      
      private var _SafeStr_2624:int;
      
      private var _SafeStr_2942:int;
      
      public function RoomWidgetPlayListPlayStateMessage(param1:String, param2:int, param3:int = -1)
      {
         super(param1);
         _SafeStr_2624 = param2;
         _SafeStr_2942 = param3;
      }
      
      public function get furniId() : int
      {
         return _SafeStr_2624;
      }
      
      public function get position() : int
      {
         return _SafeStr_2942;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2624 = "_-iO"
 * @identifier _SafeStr_2942 = "_-oX"
 */
