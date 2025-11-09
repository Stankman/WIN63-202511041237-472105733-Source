package com.sulake.core.window.services
{
   import com.sulake.core.window._SafeCls_5959;
   
   public interface IMouseListenerService
   {
      
      function get eventTypes() : Array;
      
      function get areaLimit() : uint;
      
      function set areaLimit(param1:uint) : void;
      
      function dispose() : void;
      
      function begin(param1:_SafeCls_5959, param2:uint = 0) : _SafeCls_5959;
      
      function end(param1:_SafeCls_5959) : _SafeCls_5959;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 */
