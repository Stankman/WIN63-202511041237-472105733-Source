package com.sulake.habbo.messenger.events
{
   import flash.events.Event;
   
   public class MiniMailMessageEvent extends Event
   {
      
      public static const _SafeStr_10185:String = "MMME_new";
      
      public static const _SafeStr_10948:String = "MMME_unread";
      
      private var _SafeStr_9858:int;
      
      public function MiniMailMessageEvent(param1:String, param2:int = -1)
      {
         super(param1);
         _SafeStr_9858 = param2;
      }
      
      public function get unreadCount() : int
      {
         return _SafeStr_9858;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_9858 = "_-91z"
 * @identifier _SafeStr_10185 = "_-01p"
 * @identifier _SafeStr_10948 = "_-It"
 */
