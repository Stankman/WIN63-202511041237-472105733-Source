package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetSpamWallPostItEditEvent extends RoomWidgetUpdateEvent
   {
      
      public static const _SafeStr_10332:String = "RWSWPUE_OPEN_EDITOR";
      
      private var _SafeStr_2599:int;
      
      private var _SafeStr_2734:String;
      
      private var _SafeStr_8574:String;
      
      public function RoomWidgetSpamWallPostItEditEvent(param1:String, param2:int, param3:String, param4:String, param5:Boolean = false, param6:Boolean = false)
      {
         super(param1,param5,param6);
         _SafeStr_2599 = param2;
         _SafeStr_2734 = param3;
         _SafeStr_8574 = param4;
      }
      
      public function get location() : String
      {
         return _SafeStr_2734;
      }
      
      public function get objectId() : int
      {
         return _SafeStr_2599;
      }
      
      public function get objectType() : String
      {
         return _SafeStr_8574;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2599 = "_-b1d"
 * @identifier _SafeStr_2734 = "_-11y"
 * @identifier _SafeStr_8574 = "_-QE"
 * @identifier _SafeStr_10332 = "_-pX"
 */
