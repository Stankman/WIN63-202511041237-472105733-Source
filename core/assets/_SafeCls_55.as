package com.sulake.core.assets
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_73;
   import flash.net.URLRequest;
   
   public interface _SafeCls_55 extends _SafeCls_47
   {
      
      function get url() : String;
      
      function get name() : String;
      
      function get isReady() : Boolean;
      
      function get numAssets() : uint;
      
      function get manifest() : XML;
      
      function get nameArray() : Array;
      
      function loadFromFile(param1:_SafeCls_73, param2:Boolean = true) : void;
      
      function loadFromResource(param1:XML, param2:Class) : Boolean;
      
      function unload() : void;
      
      function loadAssetFromFile(param1:String, param2:URLRequest, param3:String = null, param4:int = -1) : AssetLoaderStruct;
      
      function getAssetByName(param1:String) : IAsset;
      
      function getAssetByContent(param1:Object) : IAsset;
      
      function getAssetByIndex(param1:uint) : IAsset;
      
      function getAssetIndex(param1:IAsset) : int;
      
      function hasAsset(param1:String) : Boolean;
      
      function setAsset(param1:String, param2:IAsset, param3:Boolean = true) : Boolean;
      
      function createAsset(param1:String, param2:AssetTypeDeclaration) : IAsset;
      
      function removeAsset(param1:IAsset) : IAsset;
      
      function registerAssetTypeDeclaration(param1:AssetTypeDeclaration, param2:Boolean = true) : Boolean;
      
      function getAssetTypeDeclarationByMimeType(param1:String, param2:Boolean = true) : AssetTypeDeclaration;
      
      function getAssetTypeDeclarationByClass(param1:Class, param2:Boolean = true) : AssetTypeDeclaration;
      
      function getAssetTypeDeclarationByFileName(param1:String, param2:Boolean = true) : AssetTypeDeclaration;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_73 = "_-ry"
 */
