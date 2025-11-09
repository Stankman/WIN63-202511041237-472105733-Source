package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetRoomObjectUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const _SafeStr_10603:String = "RWROUE_OBJECT_SELECTED";
      
      public static const _SafeStr_10639:String = "RWROUE_OBJECT_DESELECTED";
      
      public static const USER_REMOVED:String = "RWROUE_USER_REMOVED";
      
      public static const _SafeStr_10303:String = "RWROUE_FURNI_REMOVED";
      
      public static const _SafeStr_10642:String = "RWROUE_FURNI_ADDED";
      
      public static const USER_ADDED:String = "RWROUE_USER_ADDED";
      
      public static const OBJECT_ROLL_OVER:String = "RWROUE_OBJECT_ROLL_OVER";
      
      public static const _SafeStr_10932:String = "RWROUE_OBJECT_ROLL_OUT";
      
      private var _SafeStr_2485:int = 0;
      
      private var _SafeStr_2537:int = 0;
      
      private var _SafeStr_2585:int = 0;
      
      public function RoomWidgetRoomObjectUpdateEvent(param1:String, param2:int, param3:int, param4:int, param5:Boolean = false, param6:Boolean = false)
      {
         super(param1,param5,param6);
         _SafeStr_2485 = param2;
         _SafeStr_2537 = param3;
         _SafeStr_2585 = param4;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get category() : int
      {
         return _SafeStr_2537;
      }
      
      public function get roomId() : int
      {
         return _SafeStr_2585;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_2537 = "_-mx"
 * @identifier _SafeStr_2585 = "_-s1W"
 * @identifier _SafeStr_10303 = "_-K1w"
 * @identifier _SafeStr_10603 = "_-UM"
 * @identifier _SafeStr_10639 = "_-ik"
 * @identifier _SafeStr_10642 = "_-41b"
 * @identifier _SafeStr_10932 = "_-H2R"
 */
