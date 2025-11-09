package com.sulake.habbo.session.events
{
   import flash.events.Event;
   
   public class SessionDataPreferencesEvent extends Event
   {
      
      public static const _SafeStr_10671:String = "APUE_UPDATED";
      
      private var _SafeStr_2681:int;
      
      public function SessionDataPreferencesEvent(param1:int, param2:Boolean = false, param3:Boolean = false)
      {
         _SafeStr_2681 = param1;
         super("APUE_UPDATED",param2,param3);
      }
      
      public function get uiFlags() : int
      {
         return _SafeStr_2681;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2681 = "_-nX"
 * @identifier _SafeStr_10671 = "_-y1T"
 */
