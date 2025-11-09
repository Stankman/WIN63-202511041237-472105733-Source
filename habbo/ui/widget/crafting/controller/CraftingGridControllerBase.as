package com.sulake.habbo.ui.widget.crafting.controller
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.ui.widget.crafting.CraftingWidget;
   
   public class CraftingGridControllerBase
   {
      
      protected var _SafeStr_6541:CraftingWidget;
      
      public function CraftingGridControllerBase(param1:CraftingWidget)
      {
         super();
         _SafeStr_6541 = param1;
      }
      
      public function dispose() : void
      {
         _SafeStr_6541 = null;
      }
      
      public function get mainWindow() : _SafeCls_5986
      {
         return _SafeStr_6541.window;
      }
      
      public function getItemTemplate() : _SafeCls_5986
      {
         return _SafeStr_6541.itemTemplate;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_6541 = "_-c1n"
 */
