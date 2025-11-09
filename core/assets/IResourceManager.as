package com.sulake.core.assets
{
   import com.sulake.core.runtime._SafeCls_47;
   
   public interface IResourceManager extends _SafeCls_47
   {
      
      function createAsset(param1:String, param2:Class, param3:Object) : IAsset;
      
      function retrieveAsset(param1:String, param2:_SafeCls_6238) : void;
      
      function isSameAsset(param1:String, param2:String) : Boolean;
      
      function removeAsset(param1:String) : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_6238 = "_-aY"
 */
