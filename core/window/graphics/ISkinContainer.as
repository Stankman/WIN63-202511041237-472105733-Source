package com.sulake.core.window.graphics
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window.graphics.renderer.ISkinRenderer;
   import com.sulake.core.window.utils.DefaultAttStruct;
   
   public interface ISkinContainer extends _SafeCls_47
   {
      
      function getSkinRendererByTypeAndStyle(param1:uint, param2:uint) : ISkinRenderer;
      
      function getDefaultAttributesByTypeAndStyle(param1:uint, param2:uint) : DefaultAttStruct;
      
      function getTheActualState(param1:uint, param2:uint, param3:uint) : uint;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 */
