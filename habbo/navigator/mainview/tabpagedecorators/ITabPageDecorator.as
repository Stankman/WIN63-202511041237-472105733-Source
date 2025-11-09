package com.sulake.habbo.navigator.mainview.tabpagedecorators
{
   import com.sulake.core.window._SafeCls_5986;
   
   public interface ITabPageDecorator
   {
      
      function refreshCustomContent(param1:_SafeCls_5986) : void;
      
      function tabSelected() : void;
      
      function navigatorOpenedWhileInTab() : void;
      
      function refreshFooter(param1:_SafeCls_5986) : void;
      
      function get filterCategory() : String;
      
      function setSubSelection(param1:int) : void;
      
      function processSearchParam(param1:String) : String;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5986 = "_-Ru"
 */
