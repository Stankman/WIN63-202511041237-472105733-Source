package com.sulake.habbo.quest.events
{
   import _SafePkg_477._SafeCls_2039;
   import flash.events.Event;
   
   public class QuestCompletedEvent extends Event
   {
      
      public static const QUEST_SEASONAL:String = "qce_seasonal";
      
      private var _SafeStr_2728:_SafeCls_2039;
      
      public function QuestCompletedEvent(param1:String, param2:_SafeCls_2039, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param3,param4);
         _SafeStr_2728 = param2;
      }
      
      public function get questData() : _SafeCls_2039
      {
         return _SafeStr_2728;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2039 = "_-A2l"
 * @identifier _SafePkg_477 = "_-U1I"
 * @identifier _SafeStr_2728 = "_-C0"
 */
