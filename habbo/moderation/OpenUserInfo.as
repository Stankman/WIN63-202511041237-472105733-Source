package com.sulake.habbo.moderation
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   
   public class OpenUserInfo
   {
      
      private var _frame:_SafeCls_6138;
      
      private var _main:ModerationManager;
      
      private var _SafeStr_2533:int;
      
      public function OpenUserInfo(param1:_SafeCls_6138, param2:ModerationManager, param3:_SafeCls_5959, param4:int)
      {
         super();
         _frame = param1;
         _main = param2;
         _SafeStr_2533 = param4;
         param3.procedure = onClick;
      }
      
      private function onClick(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _main.windowTracker.show(new UserInfoFrameCtrl(_main,_SafeStr_2533),_frame,false,false,true);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeStr_2533 = "_-g1E"
 */
