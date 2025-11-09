package com.sulake.habbo.moderation
{
   import _SafePkg_209._SafeCls_826;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.events._SafeCls_5966;
   
   public class HideDiscussionMessage
   {
      
      private var _main:ModerationManager;
      
      private var _popup:ChatlogCtrl;
      
      private var _groupId:int;
      
      private var _SafeStr_2392:int;
      
      private var _SafeStr_2652:int;
      
      public function HideDiscussionMessage(param1:ModerationManager, param2:ChatlogCtrl, param3:_SafeCls_5959, param4:int, param5:int, param6:int)
      {
         super();
         _main = param1;
         _popup = param2;
         _groupId = param4;
         _SafeStr_2392 = param5;
         _SafeStr_2652 = param6;
         param3.procedure = onClick;
      }
      
      private function onClick(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _popup.dispose();
         _main.connection.send(new _SafeCls_826(_groupId,_SafeStr_2392,_SafeStr_2652,20));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_826 = "_-81W"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafePkg_209 = "_-31d"
 * @identifier _SafeStr_2392 = "_-L2W"
 * @identifier _SafeStr_2652 = "_-ym"
 */
