package com.sulake.habbo.window.widgets
{
   import com.sulake.core.window._SafeCls_6024;
   
   public interface IRunningNumberWidget extends _SafeCls_6024
   {
      
      function get number() : int;
      
      function set number(param1:int) : void;
      
      function set initialNumber(param1:int) : void;
      
      function get digits() : uint;
      
      function set digits(param1:uint) : void;
      
      function get colorStyle() : int;
      
      function set colorStyle(param1:int) : void;
      
      function get updateFrequency() : int;
      
      function set updateFrequency(param1:int) : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6024 = "_-62O"
 */
