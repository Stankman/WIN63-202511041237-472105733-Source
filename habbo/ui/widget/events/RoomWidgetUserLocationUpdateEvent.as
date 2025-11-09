package com.sulake.habbo.ui.widget.events
{
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class RoomWidgetUserLocationUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const USER_LOCATION_UPDATE:String = "RWULUE_USER_LOCATION_UPDATE";
      
      private var _SafeStr_2533:int;
      
      private var _SafeStr_8468:Rectangle;
      
      private var _SafeStr_10023:Point;
      
      public function RoomWidgetUserLocationUpdateEvent(param1:int, param2:Rectangle, param3:Point, param4:Boolean = false, param5:Boolean = false)
      {
         super("RWULUE_USER_LOCATION_UPDATE",param4,param5);
         _SafeStr_2533 = param1;
         _SafeStr_8468 = param2;
         _SafeStr_10023 = param3;
      }
      
      public function get userId() : int
      {
         return _SafeStr_2533;
      }
      
      public function get rectangle() : Rectangle
      {
         return _SafeStr_8468;
      }
      
      public function get screenLocation() : Point
      {
         return _SafeStr_10023;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2533 = "_-g1E"
 * @identifier _SafeStr_8468 = "_-K1n"
 * @identifier _SafeStr_10023 = "_-R1L"
 */
