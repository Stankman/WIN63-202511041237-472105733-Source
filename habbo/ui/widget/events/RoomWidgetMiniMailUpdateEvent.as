package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetMiniMailUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const _SafeStr_10185:String = "RWMMUE_new_mini_mail";
      
      public static const _SafeStr_10831:String = "RWMMUE_unread_mini_mail";
      
      public function RoomWidgetMiniMailUpdateEvent(param1:String, param2:Boolean = false, param3:Boolean = false)
      {
         super(param1,param2,param3);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_10185 = "_-01p"
 * @identifier _SafeStr_10831 = "_-O1W"
 */
