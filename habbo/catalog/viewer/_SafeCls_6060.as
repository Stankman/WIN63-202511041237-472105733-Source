package com.sulake.habbo.catalog.viewer
{
   public interface _SafeCls_6060
   {
      
      function get imageCount() : int;
      
      function get textCount() : int;
      
      function getTextElementName(param1:int, param2:String) : String;
      
      function getImageElementName(param1:int, param2:String) : String;
      
      function getTextElementContent(param1:int) : String;
      
      function getImageElementContent(param1:int) : String;
      
      function dispose() : void;
      
      function hasLinks(param1:String) : Boolean;
      
      function getLinks(param1:String) : Array;
      
      function getColorUintFromText(param1:int) : uint;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6060 = "_-m0"
 */
