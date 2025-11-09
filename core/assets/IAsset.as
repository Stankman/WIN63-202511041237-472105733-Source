package com.sulake.core.assets
{
   import com.sulake.core.runtime._SafeCls_47;
   
   public interface IAsset extends _SafeCls_47
   {
      
      function get url() : String;
      
      function get content() : Object;
      
      function get declaration() : AssetTypeDeclaration;
      
      function setUnknownContent(param1:Object) : void;
      
      function setFromOtherAsset(param1:IAsset) : void;
      
      function setParamsDesc(param1:XMLList) : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 */
