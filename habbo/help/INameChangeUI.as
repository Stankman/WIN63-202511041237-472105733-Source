package com.sulake.habbo.help
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.habbo.localization._SafeCls_52;
   
   public interface INameChangeUI
   {
      
      function get localization() : _SafeCls_52;
      
      function get assets() : _SafeCls_55;
      
      function get myName() : String;
      
      function buildXmlWindow(param1:String, param2:uint = 1) : _SafeCls_5959;
      
      function checkName(param1:String) : void;
      
      function changeName(param1:String) : void;
      
      function showView() : void;
      
      function hideView() : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_5959 = "_-02Z"
 */
