package com.sulake.habbo.moderation
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.events._SafeCls_5966;
   
   public class OpenRoomInSpectatorMode
   {
      
      private var _main:ModerationManager;
      
      private var _SafeStr_2585:int;
      
      public function OpenRoomInSpectatorMode(param1:ModerationManager, param2:_SafeCls_5959, param3:int)
      {
         super();
         _main = param1;
         _SafeStr_2585 = param3;
         param2.procedure = onClick;
      }
      
      private function onClick(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _main.goToRoom(_SafeStr_2585);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeStr_2585 = "_-s1W"
 */
