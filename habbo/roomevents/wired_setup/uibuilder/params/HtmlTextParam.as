package com.sulake.habbo.roomevents.wired_setup.uibuilder.params
{
   public class HtmlTextParam extends TextParam
   {
      
      private var _SafeStr_9694:Boolean;
      
      public function HtmlTextParam(param1:int, param2:Boolean = false, param3:int = 0)
      {
         super(param1,false,param3);
         _SafeStr_9694 = param2;
      }
      
      public function get selectable() : Boolean
      {
         return _SafeStr_9694;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_9694 = "_-ng"
 */
