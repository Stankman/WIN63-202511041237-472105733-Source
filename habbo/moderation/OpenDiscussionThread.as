package com.sulake.habbo.moderation
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.events._SafeCls_5966;
   
   public class OpenDiscussionThread
   {
      
      private var _main:ModerationManager;
      
      private var _groupId:int;
      
      private var _SafeStr_2392:int;
      
      public function OpenDiscussionThread(param1:ModerationManager, param2:_SafeCls_5959, param3:int, param4:int)
      {
         super();
         _main = param1;
         _groupId = param3;
         _SafeStr_2392 = param4;
         param2.procedure = onClick;
      }
      
      private function onClick(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _main.openThread(_groupId,_SafeStr_2392);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeStr_2392 = "_-L2W"
 */
