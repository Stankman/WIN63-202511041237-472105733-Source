package com.sulake.core.window.components
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.utils.IIterable;
   
   public interface _SafeCls_6165 extends IInteractiveWindow, IIterable
   {
      
      function get selection() : int;
      
      function set selection(param1:int) : void;
      
      function get numMenuItems() : int;
      
      function addMenuItem(param1:_SafeCls_5959) : _SafeCls_5959;
      
      function addMenuItemAt(param1:_SafeCls_5959, param2:int) : _SafeCls_5959;
      
      function getMenuItemIndex(param1:_SafeCls_5959) : int;
      
      function getMenuItemAt(param1:int) : _SafeCls_5959;
      
      function removeMenuItem(param1:_SafeCls_5959) : _SafeCls_5959;
      
      function removeMenuItemAt(param1:int) : _SafeCls_5959;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_6165 = "_-X4"
 */
