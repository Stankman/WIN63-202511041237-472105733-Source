package com.sulake.habbo.moderation
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window.components._SafeCls_6138;
   
   public interface ITrackedWindow extends _SafeCls_47
   {
      
      function getType() : int;
      
      function getId() : String;
      
      function getFrame() : _SafeCls_6138;
      
      function show() : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_6138 = "_-pT"
 */
