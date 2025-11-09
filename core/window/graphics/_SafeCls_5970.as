package com.sulake.core.window.graphics
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_6018;
   import flash.display.BitmapData;
   import flash.geom.Rectangle;
   
   public interface _SafeCls_5970 extends _SafeCls_47
   {
      
      function set debug(param1:Boolean) : void;
      
      function render() : void;
      
      function addToRenderQueue(param1:_SafeCls_5959, param2:Rectangle, param3:uint) : void;
      
      function flushRenderQueue() : void;
      
      function invalidate(param1:_SafeCls_6018, param2:Rectangle) : void;
      
      function getDrawBufferForRenderable(param1:_SafeCls_5959) : BitmapData;
      
      function purge(param1:_SafeCls_5959 = null, param2:Boolean = true) : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5970 = "_-41D"
 * @identifier _SafeCls_6018 = "_-kc"
 */
