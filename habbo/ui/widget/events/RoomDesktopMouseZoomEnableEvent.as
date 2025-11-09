package com.sulake.habbo.ui.widget.events
{
   import flash.events.Event;
   
   public class RoomDesktopMouseZoomEnableEvent extends Event
   {
      
      public static const _SafeStr_10228:String = "RDMZEE_ENABLED";
      
      private var _SafeStr_2628:Boolean;
      
      public function RoomDesktopMouseZoomEnableEvent(param1:Boolean)
      {
         super("RDMZEE_ENABLED");
         _SafeStr_2628 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2628 = "_-51a"
 * @identifier _SafeStr_10228 = "_-wk"
 */
