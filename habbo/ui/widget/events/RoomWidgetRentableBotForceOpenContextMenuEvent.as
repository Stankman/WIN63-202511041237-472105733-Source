package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetRentableBotForceOpenContextMenuEvent extends RoomWidgetUpdateEvent
   {
      
      public static const _SafeStr_10584:String = "RWRBFOCME_OPEN";
      
      private var _SafeStr_2526:int;
      
      public function RoomWidgetRentableBotForceOpenContextMenuEvent(param1:int)
      {
         _SafeStr_2526 = param1;
         super("RWRBFOCME_OPEN");
      }
      
      public function get botId() : int
      {
         return _SafeStr_2526;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2526 = "_-gz"
 * @identifier _SafeStr_10584 = "_-x1R"
 */
