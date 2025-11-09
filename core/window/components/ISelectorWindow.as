package com.sulake.core.window.components
{
   import com.sulake.core.window._SafeCls_5959;
   
   public interface ISelectorWindow extends _SafeCls_5959
   {
      
      function get numSelectables() : uint;
      
      function getSelected() : ISelectableWindow;
      
      function setSelected(param1:ISelectableWindow) : void;
      
      function addSelectable(param1:ISelectableWindow) : ISelectableWindow;
      
      function addSelectableAt(param1:ISelectableWindow, param2:int) : ISelectableWindow;
      
      function getSelectableAt(param1:int) : ISelectableWindow;
      
      function getSelectableByID(param1:uint) : ISelectableWindow;
      
      function getSelectableByTag(param1:String) : ISelectableWindow;
      
      function getSelectableByName(param1:String) : ISelectableWindow;
      
      function getSelectableIndex(param1:ISelectableWindow) : int;
      
      function removeSelectable(param1:ISelectableWindow) : ISelectableWindow;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 */
