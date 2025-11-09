package com.sulake.habbo.ui.widget.events
{
   import flash.events.Event;
   
   public class HideRoomWidgetEvent extends Event
   {
      
      public static const HIDE_ROOM_WIDGET:String = "hrwe_hide_room_widget";
      
      private var _SafeStr_9215:String;
      
      public function HideRoomWidgetEvent(param1:String, param2:Boolean = false, param3:Boolean = false)
      {
         super("hrwe_hide_room_widget",param2,param3);
         _SafeStr_9215 = param1;
      }
      
      public function get widgetType() : String
      {
         return _SafeStr_9215;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_9215 = "_-31Y"
 */
