package com.sulake.habbo.ui.widget.crafting.renderer
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.ui.widget.crafting.CraftingWidget;
   import com.sulake.habbo.ui.widget.crafting.utils.CraftingFurnitureItem;
   
   public class CraftingInventoryItemRenderer extends FurniThumbnailRendererBase
   {
      
      public function CraftingInventoryItemRenderer(param1:CraftingFurnitureItem, param2:_SafeCls_5986, param3:CraftingWidget)
      {
         super(param1,param2,param3);
      }
      
      override protected function onTriggered() : void
      {
         if(!_SafeStr_6541 || _SafeStr_6541.craftingInProgress || _SafeStr_6541.inventoryDirty)
         {
            return;
         }
         if(!_SafeStr_6541.mixerCtrl.canAdd())
         {
            return;
         }
         var _loc1_:int = content.getItemToMixer();
         if(_loc1_ == 0)
         {
            return;
         }
         _SafeStr_6541.showSecretRecipeView();
         _SafeStr_6541.mixerCtrl.addItemToMixer(content,_loc1_);
         _SafeStr_6541.inventoryCtrl.updateItemCounts();
      }
      
      override public function updateItemCount() : void
      {
         if(content)
         {
            updateGroupItemCount(content.countInInventory);
            updateBitmapBlend(content.countInInventory > 0);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_6541 = "_-c1n"
 */
