package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetStickieDataUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const UPDATE_STICKIE_DATA:String = "RWSDUE_STICKIE_DATA";
      
      private var _SafeStr_2599:int = -1;
      
      private var _SafeStr_8574:String;
      
      private var _text:String;
      
      private var _SafeStr_3666:String;
      
      private var _SafeStr_2452:Boolean;
      
      public function RoomWidgetStickieDataUpdateEvent(param1:String, param2:int, param3:String, param4:String, param5:String, param6:Boolean, param7:Boolean = false, param8:Boolean = false)
      {
         super(param1,param7,param8);
         _SafeStr_2599 = param2;
         _SafeStr_8574 = param3;
         _text = param4;
         _SafeStr_3666 = param5;
         _SafeStr_2452 = param6;
      }
      
      public function get objectId() : int
      {
         return _SafeStr_2599;
      }
      
      public function get objectType() : String
      {
         return _SafeStr_8574;
      }
      
      public function get text() : String
      {
         return _text;
      }
      
      public function get colorHex() : String
      {
         return _SafeStr_3666;
      }
      
      public function get controller() : Boolean
      {
         return _SafeStr_2452;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_2599 = "_-b1d"
 * @identifier _SafeStr_3666 = "_-Pt"
 * @identifier _SafeStr_8574 = "_-QE"
 */
