package com.sulake.habbo.inventory
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5986;
   
   public interface IInventoryModel extends _SafeCls_47
   {
      
      function getWindowContainer() : _SafeCls_5986;
      
      function requestInitialization() : void;
      
      function categorySwitch(param1:String) : void;
      
      function subCategorySwitch(param1:String) : void;
      
      function closingInventoryView() : void;
      
      function updateView() : void;
      
      function selectItemById(param1:String) : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5986 = "_-Ru"
 */
