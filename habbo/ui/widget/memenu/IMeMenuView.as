package com.sulake.habbo.ui.widget.memenu
{
   import com.sulake.core.window._SafeCls_5986;
   
   public interface IMeMenuView
   {
      
      function init(param1:MeMenuWidget, param2:String) : void;
      
      function dispose() : void;
      
      function get window() : _SafeCls_5986;
      
      function updateUnseenItemCount(param1:String, param2:int) : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5986 = "_-Ru"
 */
