package com.sulake.habbo.quest.events
{
   import flash.events.Event;
   
   public class QuestsListEvent extends Event
   {
      
      public static const QUESTS_SEASONAL:String = "qe_quests_seasonal";
      
      public static const QUESTS:String = "qu_quests";
      
      private var _SafeStr_2890:Array;
      
      private var _SafeStr_3493:Boolean;
      
      public function QuestsListEvent(param1:String, param2:Array, param3:Boolean, param4:Boolean = false, param5:Boolean = false)
      {
         super(param1,param4,param5);
         _SafeStr_2890 = param2;
      }
      
      public function get quests() : Array
      {
         return _SafeStr_2890;
      }
      
      public function get openWindow() : Boolean
      {
         return _SafeStr_3493;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2890 = "_-sV"
 * @identifier _SafeStr_3493 = "_-j1N"
 */
