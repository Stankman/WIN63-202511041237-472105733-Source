package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetRentableBotSkillListUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const SKILL_LIST:String = "RWRBSLUE_SKILL_LIST";
      
      private var _SafeStr_2526:int;
      
      private var _SafeStr_7755:Array;
      
      public function RoomWidgetRentableBotSkillListUpdateEvent(param1:int, param2:Array, param3:Boolean = false, param4:Boolean = false)
      {
         super("RWRBSLUE_SKILL_LIST",param3,param4);
         _SafeStr_2526 = param1;
         _SafeStr_7755 = param2;
      }
      
      public function get botSkillsWithCommands() : Array
      {
         return _SafeStr_7755;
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
 * @identifier _SafeStr_7755 = "_-C2A"
 */
