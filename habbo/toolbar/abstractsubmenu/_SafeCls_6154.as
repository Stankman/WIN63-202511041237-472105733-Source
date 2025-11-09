package com.sulake.habbo.toolbar.abstractsubmenu
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import flash.geom.Rectangle;
   
   public interface _SafeCls_6154 extends _SafeCls_47
   {
      
      function getIconPosition(param1:String) : Rectangle;
      
      function getIcon(param1:String) : _SafeCls_5959;
      
      function getUnseenItemCounter(param1:String) : _SafeCls_5986;
      
      function setUnseenItemCount(param1:String, param2:int) : void;
      
      function toggleVisibility() : void;
      
      function reposition() : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6154 = "_-s4"
 */
