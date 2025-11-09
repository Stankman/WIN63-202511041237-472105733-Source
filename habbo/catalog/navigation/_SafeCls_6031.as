package com.sulake.habbo.catalog.navigation
{
   public interface _SafeCls_6031
   {
      
      function dispose() : void;
      
      function get isOpen() : Boolean;
      
      function get depth() : int;
      
      function get isBranch() : Boolean;
      
      function get isLeaf() : Boolean;
      
      function get visible() : Boolean;
      
      function get localization() : String;
      
      function get pageId() : int;
      
      function get pageName() : String;
      
      function get children() : Vector.<_SafeCls_6031>;
      
      function get offerIds() : Vector.<int>;
      
      function activate() : void;
      
      function deactivate() : void;
      
      function addChild(param1:_SafeCls_6031) : void;
      
      function open() : void;
      
      function close() : void;
      
      function get parent() : _SafeCls_6031;
      
      function get iconName() : String;
      
      function get offsetV() : int;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6031 = "_-Cr"
 */
