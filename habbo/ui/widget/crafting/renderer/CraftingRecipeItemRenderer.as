package com.sulake.habbo.ui.widget.crafting.renderer
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.ui.widget.crafting.CraftingWidget;
   import com.sulake.habbo.ui.widget.crafting.utils.CraftingFurnitureItem;
   
   public class CraftingRecipeItemRenderer extends FurniThumbnailRendererBase
   {
      
      public function CraftingRecipeItemRenderer(param1:CraftingFurnitureItem, param2:_SafeCls_5986, param3:CraftingWidget)
      {
         super(param1,param2,param3);
         hideItemCount();
      }
      
      override protected function onTriggered() : void
      {
         if(!_SafeStr_6541 || !content || _SafeStr_6541.craftingInProgress)
         {
            return;
         }
         _SafeStr_6541.showCraftableProduct(content);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_6541 = "_-c1n"
 */
