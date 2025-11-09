package com.sulake.core.window.components
{
   import com.sulake.core.window._SafeCls_5959;
   import flash.geom.Rectangle;
   
   public interface IScrollableWindow extends _SafeCls_5959
   {
      
      function get scrollH() : Number;
      
      function get scrollV() : Number;
      
      function set scrollH(param1:Number) : void;
      
      function set scrollV(param1:Number) : void;
      
      function get scrollStepH() : Number;
      
      function get scrollStepV() : Number;
      
      function set scrollStepH(param1:Number) : void;
      
      function set scrollStepV(param1:Number) : void;
      
      function get maxScrollH() : int;
      
      function get maxScrollV() : int;
      
      function get visibleRegion() : Rectangle;
      
      function get scrollableRegion() : Rectangle;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 */
