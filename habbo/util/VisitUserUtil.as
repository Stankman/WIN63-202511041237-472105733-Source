package com.sulake.habbo.util
{
   import _SafePkg_243._SafeCls_606;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.moderation.ModerationManager;
   
   public class VisitUserUtil
   {
      
      private var _main:ModerationManager;
      
      private var _SafeStr_2533:int;
      
      public function VisitUserUtil(param1:ModerationManager, param2:_SafeCls_5959, param3:int)
      {
         super();
         _main = param1;
         _SafeStr_2533 = param3;
         param2.procedure = onClick;
      }
      
      private function onClick(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _main.connection.send(new _SafeCls_606(_SafeStr_2533));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_606 = "_-o1D"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafePkg_243 = "_-32"
 * @identifier _SafeStr_2533 = "_-g1E"
 */
