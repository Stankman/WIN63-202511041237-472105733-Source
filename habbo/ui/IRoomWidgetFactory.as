package com.sulake.habbo.ui
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.ui.widget.IRoomWidget;
   
   public interface IRoomWidgetFactory extends _SafeCls_47
   {
      
      function createWidget(param1:String, param2:IRoomWidgetHandler) : IRoomWidget;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 */
