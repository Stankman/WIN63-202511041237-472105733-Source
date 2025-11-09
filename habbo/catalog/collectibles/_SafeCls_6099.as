package com.sulake.habbo.catalog.collectibles
{
   import com.sulake.habbo.window.widgets.IProductDisplayInfo;
   
   public interface _SafeCls_6099
   {
      
      function itemAddedToInventory(param1:int, param2:int, param3:Boolean) : void;
      
      function itemRemovedFromInventory(param1:int, param2:int, param3:Boolean) : void;
      
      function getProductName(param1:IProductDisplayInfo) : String;
      
      function getProductType(param1:IProductDisplayInfo) : String;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6099 = "_-ue"
 */
