package com.sulake.habbo.ui.widget.furniture.trophy
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.habbo.window._SafeCls_4295;
   
   public interface ITrophyFurniWidget
   {
      
      function get assets() : _SafeCls_55;
      
      function get name() : String;
      
      function get date() : String;
      
      function get color() : int;
      
      function get windowManager() : _SafeCls_4295;
      
      function get message() : String;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4295 = "_-Ri"
 */
