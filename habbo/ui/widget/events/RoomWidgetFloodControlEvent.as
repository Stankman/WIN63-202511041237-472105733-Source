package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetFloodControlEvent extends RoomWidgetUpdateEvent
   {
      
      public static const _SafeStr_10868:String = "RWFCE_FLOOD_CONTROL";
      
      private var _SafeStr_2493:int = 0;
      
      public function RoomWidgetFloodControlEvent(param1:int)
      {
         super("RWFCE_FLOOD_CONTROL",false,false);
         _SafeStr_2493 = param1;
      }
      
      public function get seconds() : int
      {
         return _SafeStr_2493;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2493 = "_-z1I"
 * @identifier _SafeStr_10868 = "_-Y1l"
 */
