package com.sulake.habbo.help.enum
{
   import flash.events.Event;
   
   public class HabboHelpTutorialEvent extends Event
   {
      
      public static const _SafeStr_10161:String = "HHTPNUFWE_AVATAR_TUTORIAL_START";
      
      public static const _SafeStr_10635:String = "HHTPNUFWE_LIGHT_CLOTHES_ICON";
      
      public static const DONE_AVATAR_EDITOR_OPENING:String = "HHTE_DONE_AVATAR_EDITOR_OPENING";
      
      public static const DONE_AVATAR_EDITOR_CLOSING:String = "HHTE_DONE_AVATAR_EDITOR_CLOSING";
      
      public function HabboHelpTutorialEvent(param1:String, param2:Boolean = false, param3:Boolean = false)
      {
         super(param1,param2,param3);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_10161 = "_-kh"
 * @identifier _SafeStr_10635 = "_-E1Y"
 */
