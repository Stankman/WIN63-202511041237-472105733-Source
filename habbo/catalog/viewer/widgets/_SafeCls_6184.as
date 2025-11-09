package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.catalog.viewer._SafeCls_6075;
   import flash.events.IEventDispatcher;
   
   public interface _SafeCls_6184
   {
      
      function set page(param1:_SafeCls_6075) : void;
      
      function set events(param1:IEventDispatcher) : void;
      
      function get window() : _SafeCls_5986;
      
      function get events() : IEventDispatcher;
      
      function get page() : _SafeCls_6075;
      
      function dispose() : void;
      
      function init() : Boolean;
      
      function closed() : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6075 = "_-K1x"
 * @identifier _SafeCls_6184 = "_-HU"
 */
