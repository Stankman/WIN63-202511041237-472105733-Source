package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetHabboClubUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const _SafeStr_10191:String = "RWBIUE_HABBO_CLUB";
      
      private var _SafeStr_9828:int = 0;
      
      private var _SafeStr_9617:int = 0;
      
      private var _SafeStr_9519:int = 0;
      
      private var _SafeStr_9490:Boolean = false;
      
      private var _SafeStr_3333:int;
      
      public function RoomWidgetHabboClubUpdateEvent(param1:int, param2:int, param3:int, param4:Boolean, param5:int, param6:Boolean = false, param7:Boolean = false)
      {
         super("RWBIUE_HABBO_CLUB",param6,param7);
         _SafeStr_9828 = param1;
         _SafeStr_9617 = param2;
         _SafeStr_9519 = param3;
         _SafeStr_9490 = param4;
         _SafeStr_3333 = param5;
      }
      
      public function get daysLeft() : int
      {
         return _SafeStr_9828;
      }
      
      public function get periodsLeft() : int
      {
         return _SafeStr_9617;
      }
      
      public function get pastPeriods() : int
      {
         return _SafeStr_9519;
      }
      
      public function get allowClubDances() : Boolean
      {
         return _SafeStr_9490;
      }
      
      public function get clubLevel() : int
      {
         return _SafeStr_3333;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_3333 = "_-l1B"
 * @identifier _SafeStr_9490 = "_-S16"
 * @identifier _SafeStr_9519 = "_-A1o"
 * @identifier _SafeStr_9617 = "_-yf"
 * @identifier _SafeStr_9828 = "_-Ms"
 * @identifier _SafeStr_10191 = "_-uN"
 */
