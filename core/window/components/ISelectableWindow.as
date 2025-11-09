package com.sulake.core.window.components
{
   import com.sulake.core.window._SafeCls_5959;
   
   public interface ISelectableWindow extends _SafeCls_5959
   {
      
      function get selector() : ISelectorWindow;
      
      function get isSelected() : Boolean;
      
      function set isSelected(param1:Boolean) : void;
      
      function select() : Boolean;
      
      function unselect() : Boolean;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 */
