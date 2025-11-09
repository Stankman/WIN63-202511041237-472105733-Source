package com.sulake.habbo.ui.widget.crafting.renderer
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.ui.widget.crafting.CraftingWidget;
   import com.sulake.habbo.ui.widget.crafting.utils.CraftingFurnitureItem;
   
   public class CraftingMixerItemRenderer extends FurniThumbnailRendererBase
   {
      
      private var _SafeStr_8224:int;
      
      public function CraftingMixerItemRenderer(param1:CraftingFurnitureItem, param2:_SafeCls_5986, param3:CraftingWidget)
      {
         super(param1,param2,param3);
      }
      
      override protected function onTriggered() : void
      {
         if(!_SafeStr_6541 || _SafeStr_6541.craftingInProgress || _SafeStr_6541.inventoryDirty)
         {
            return;
         }
         if(_SafeStr_8224 == 0)
         {
            _SafeStr_6541.setInfoState(9,furnitureData);
            return;
         }
         if(_SafeStr_6541.inSecretRecipeMode)
         {
            _SafeStr_6541.mixerCtrl.removeListItem(this);
         }
      }
      
      public function returnItemToInventory() : void
      {
         if(_SafeStr_8224 != 0)
         {
            _SafeStr_2158.returnItemToInventory(_SafeStr_8224);
         }
         this.dispose();
      }
      
      override public function updateItemCount() : void
      {
         updateBitmapBlend(_SafeStr_8224 != 0);
      }
      
      public function get inventoryId() : int
      {
         return _SafeStr_8224;
      }
      
      public function set inventoryId(param1:int) : void
      {
         _SafeStr_8224 = param1;
         updateItemCount();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_2158 = "_-G1A"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_8224 = "_-B2J"
 */
