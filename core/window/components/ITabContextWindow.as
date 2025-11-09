package com.sulake.core.window.components
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.utils.IIterable;
   
   public interface ITabContextWindow extends _SafeCls_5959, IIterable
   {
      
      function get selector() : ISelectorListWindow;
      
      function get container() : _SafeCls_5986;
      
      function get numTabItems() : uint;
      
      function addTabItem(param1:ITabButtonWindow) : ITabButtonWindow;
      
      function addTabItemAt(param1:ITabButtonWindow, param2:uint) : ITabButtonWindow;
      
      function removeTabItem(param1:ITabButtonWindow) : void;
      
      function getTabItemAt(param1:uint) : ITabButtonWindow;
      
      function getTabItemByName(param1:String) : ITabButtonWindow;
      
      function getTabItemByID(param1:uint) : ITabButtonWindow;
      
      function getTabItemIndex(param1:ITabButtonWindow) : uint;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 */
