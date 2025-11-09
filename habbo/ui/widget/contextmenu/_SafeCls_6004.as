package com.sulake.habbo.ui.widget.contextmenu
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.friendlist._SafeCls_4501;
   import com.sulake.habbo.ui.widget.IRoomWidgetMessageListener;
   import com.sulake.habbo.window._SafeCls_4295;
   
   public interface _SafeCls_6004
   {
      
      function get assets() : _SafeCls_55;
      
      function get windowManager() : _SafeCls_4295;
      
      function get messageListener() : IRoomWidgetMessageListener;
      
      function get catalog() : IHabboCatalog;
      
      function get friendList() : _SafeCls_4501;
      
      function removeView(param1:ContextInfoView, param2:Boolean) : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4501 = "_-b1J"
 * @identifier _SafeCls_6004 = "_-xS"
 */
