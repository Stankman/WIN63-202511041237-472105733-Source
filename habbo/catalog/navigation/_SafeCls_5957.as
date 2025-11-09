package com.sulake.habbo.catalog.navigation
{
   import _SafePkg_168._SafeCls_1668;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.habbo.catalog.IHabboCatalog;
   
   public interface _SafeCls_5957
   {
      
      function dispose() : void;
      
      function get catalog() : IHabboCatalog;
      
      function buildCatalogIndex(param1:_SafeCls_1668) : void;
      
      function showIndex() : void;
      
      function activateNode(param1:_SafeCls_6031) : void;
      
      function loadFrontPage() : void;
      
      function get initialized() : Boolean;
      
      function getNodesByOfferId(param1:int, param2:Boolean = false) : Vector.<_SafeCls_6031>;
      
      function getNodeByName(param1:String) : _SafeCls_6031;
      
      function getOptionalNodeByName(param1:String) : _SafeCls_6031;
      
      function getNodeById(param1:int, param2:_SafeCls_6031 = null) : _SafeCls_6031;
      
      function openPage(param1:String) : void;
      
      function openPageById(param1:int, param2:int) : void;
      
      function openPageByOfferId(param1:int) : void;
      
      function deactivateCurrentNode() : void;
      
      function filter(param1:String, param2:Array) : void;
      
      function get listTemplate() : _SafeCls_5959;
      
      function getItemTemplate(param1:int) : _SafeCls_5959;
      
      function get isDeepHierarchy() : Boolean;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1668 = "_-n1J"
 * @identifier _SafeCls_5957 = "_-Z1B"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_6031 = "_-Cr"
 * @identifier _SafePkg_168 = "_-41m"
 */
