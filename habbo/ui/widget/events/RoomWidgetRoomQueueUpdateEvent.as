package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetRoomQueueUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const VISITOR_QUEUE_STATUS:String = "RWRQUE_VISITOR_QUEUE_STATUS";
      
      public static const SPECTATOR_QUEUE_STATUS:String = "RWRQUE_SPECTATOR_QUEUE_STATUS";
      
      private var _SafeStr_2942:int;
      
      private var _SafeStr_9675:Boolean;
      
      private var _SafeStr_7283:Boolean;
      
      private var _SafeStr_9278:Boolean;
      
      public function RoomWidgetRoomQueueUpdateEvent(param1:String, param2:int, param3:Boolean, param4:Boolean, param5:Boolean, param6:Boolean = false, param7:Boolean = false)
      {
         super(param1,param6,param7);
         _SafeStr_2942 = param2;
         _SafeStr_9675 = param3;
         _SafeStr_7283 = param4;
         _SafeStr_9278 = param5;
      }
      
      public function get position() : int
      {
         return _SafeStr_2942;
      }
      
      public function get hasHabboClub() : Boolean
      {
         return _SafeStr_9675;
      }
      
      public function get isActive() : Boolean
      {
         return _SafeStr_7283;
      }
      
      public function get isClubQueue() : Boolean
      {
         return _SafeStr_9278;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2942 = "_-oX"
 * @identifier _SafeStr_7283 = "_-bY"
 * @identifier _SafeStr_9278 = "_-XQ"
 * @identifier _SafeStr_9675 = "_-Iv"
 */
