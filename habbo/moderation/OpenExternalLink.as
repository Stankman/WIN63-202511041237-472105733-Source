package com.sulake.habbo.moderation
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.events._SafeCls_5966;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   
   public class OpenExternalLink
   {
      
      private var _SafeStr_2217:String;
      
      public function OpenExternalLink(param1:ModerationManager, param2:_SafeCls_5959, param3:String)
      {
         super();
         param2.procedure = onClick;
         _SafeStr_2217 = param3;
      }
      
      private function onClick(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         navigateToURL(new URLRequest(_SafeStr_2217),"_blank");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeStr_2217 = "_-ot"
 */
