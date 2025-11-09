package com.sulake.habbo.friendbar.view.tabs
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5986;
   
   public interface ITab extends _SafeCls_47
   {
      
      function get window() : _SafeCls_5986;
      
      function get selected() : Boolean;
      
      function get recycled() : Boolean;
      
      function select(param1:Boolean) : void;
      
      function deselect(param1:Boolean) : void;
      
      function recycle() : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5986 = "_-Ru"
 */
