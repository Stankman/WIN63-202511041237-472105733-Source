package com.sulake.core.window.graphics.renderer
{
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.window.utils.IChildEntityArray;
   import com.sulake.core.window.utils._SafeCls_6111;
   
   public interface ISkinTemplate extends IChildEntityArray, _SafeCls_6111
   {
      
      function get asset() : IAsset;
      
      function dispose() : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6111 = "_-cj"
 */
