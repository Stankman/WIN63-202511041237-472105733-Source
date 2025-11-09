package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetShowWarningTextEvent;
   
   public class WarningCatalogWidget extends CatalogWidget implements _SafeCls_6184
   {
      
      public function WarningCatalogWidget(param1:_SafeCls_5986)
      {
         super(param1);
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         _window.findChildByName("warning_text").caption = "";
         events.addEventListener("CWE_SHOW_WARNING_TEXT",onWarningText);
         return true;
      }
      
      private function onWarningText(param1:CatalogWidgetShowWarningTextEvent) : void
      {
         _window.findChildByName("warning_text").caption = param1.text;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6184 = "_-HU"
 */
