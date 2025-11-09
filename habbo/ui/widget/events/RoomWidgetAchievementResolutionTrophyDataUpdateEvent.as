package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetAchievementResolutionTrophyDataUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const UPDATE_TROPHY_DATA:String = "RWARTDUE_TROPHY_DATA";
      
      private var _color:Number;
      
      private var _name:String;
      
      private var _SafeStr_2294:String;
      
      private var _SafeStr_2512:String;
      
      private var _SafeStr_9144:int;
      
      public function RoomWidgetAchievementResolutionTrophyDataUpdateEvent(param1:String, param2:Number, param3:String, param4:String, param5:String, param6:int, param7:Boolean = false, param8:Boolean = false)
      {
         super(param1,param7,param8);
         _color = param2;
         _name = param3;
         _SafeStr_2294 = param4;
         _SafeStr_2512 = param5;
         _SafeStr_9144 = param6;
      }
      
      public function get color() : Number
      {
         return _color;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get date() : String
      {
         return _SafeStr_2294;
      }
      
      public function get message() : String
      {
         return _SafeStr_2512;
      }
      
      public function get viewType() : int
      {
         return _SafeStr_9144;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2294 = "_-R0"
 * @identifier _SafeStr_2512 = "_-zR"
 * @identifier _SafeStr_9144 = "_-xX"
 */
