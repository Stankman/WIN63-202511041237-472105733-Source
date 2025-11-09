package com.sulake.habbo.avatar.events
{
   import flash.events.Event;
   
   public class AvatarUpdateEvent extends Event
   {
      
      public static const AVATAR_FIGURE_UPDATED:String = "AVATAR_FIGURE_UPDATED";
      
      private var _SafeStr_2519:String;
      
      public function AvatarUpdateEvent(param1:String, param2:Boolean = false, param3:Boolean = false)
      {
         super("AVATAR_FIGURE_UPDATED",param2,param3);
         _SafeStr_2519 = param1;
      }
      
      public function get figure() : String
      {
         return _SafeStr_2519;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2519 = "_-81N"
 */
