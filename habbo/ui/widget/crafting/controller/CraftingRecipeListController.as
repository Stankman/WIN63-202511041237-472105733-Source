package com.sulake.habbo.ui.widget.crafting.controller
{
   import _SafePkg_1401._SafeCls_1959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.habbo.session.furniture._SafeCls_5982;
   import com.sulake.habbo.ui.widget.crafting.CraftingWidget;
   import com.sulake.habbo.ui.widget.crafting.renderer.CraftingRecipeItemRenderer;
   import com.sulake.habbo.ui.widget.crafting.utils.CraftingFurnitureItem;
   
   public class CraftingRecipeListController extends CraftingGridControllerBase
   {
      
      private var _SafeStr_8582:CraftingFurnitureItem;
      
      private var _items:Vector.<CraftingRecipeItemRenderer>;
      
      public function CraftingRecipeListController(param1:CraftingWidget)
      {
         super(param1);
         _items = new Vector.<CraftingRecipeItemRenderer>(0);
      }
      
      override public function dispose() : void
      {
         clearItems();
         _SafeStr_8582 = null;
         super.dispose();
      }
      
      public function clearItems() : void
      {
         if(_items)
         {
            for each(var _loc1_ in _items)
            {
               _loc1_.dispose();
            }
            _items.length = 0;
         }
         if(container)
         {
            container.destroyGridItems();
         }
      }
      
      public function populateRecipeItems(param1:Vector.<CraftingFurnitureItem>) : void
      {
         var _loc4_:int = 0;
         var _loc3_:CraftingRecipeItemRenderer = null;
         if(!container)
         {
            return;
         }
         var _loc2_:_SafeCls_5986 = getItemTemplate();
         container.removeGridItems();
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc3_ = new CraftingRecipeItemRenderer(param1[_loc4_],_loc2_.clone() as _SafeCls_5986,_SafeStr_6541);
            container.addGridItem(_loc3_.window);
            _items.push(_loc3_);
            _loc4_++;
         }
      }
      
      public function showRecipe(param1:CraftingFurnitureItem, param2:Vector.<_SafeCls_1959>) : void
      {
         _SafeStr_8582 = param1;
         if(!param2)
         {
            _SafeStr_6541.setInfoState(7);
            return;
         }
         _SafeStr_6541.mixerCtrl.clearItems();
         var _loc10_:Boolean = true;
         var _loc6_:Vector.<String> = new Vector.<String>(0);
         for each(var _loc5_ in param2)
         {
            var _loc7_:Boolean = false;
            var _loc9_:_SafeCls_5982 = _SafeStr_6541.sessionDataManager.getFloorItemDataByName(_loc5_.furnitureClassName);
            if(!_loc9_)
            {
               _loc9_ = _SafeStr_6541.sessionDataManager.getWallItemDataByName(_loc5_.furnitureClassName);
               _loc7_ = true;
               return;
            }
            var _loc4_:Array = _SafeStr_6541.handler.container.inventory.getNonRentedInventoryIds("furni",null.id,false);
            if(_loc4_ == null || null.length < _loc5_.count)
            {
               _loc10_ = false;
            }
            var _loc8_:int = 0;
            while(0 < _loc5_.count)
            {
               var _loc11_:CraftingFurnitureItem = new CraftingFurnitureItem(null,null,null);
               var _loc3_:int = 0;
               if(_loc6_.indexOf(null.localizedName) == -1)
               {
                  _loc6_.push(null.localizedName);
               }
               _SafeStr_6541.mixerCtrl.addItemToMixer(null,0);
               _loc8_++;
            }
         }
         if(_loc10_)
         {
            _SafeStr_6541.setInfoState(8,_SafeStr_8582.furnitureData);
         }
         else
         {
            _SafeStr_6541.setInfoState(7,_SafeStr_8582.furnitureData,_loc6_);
         }
      }
      
      private function get container() : IItemGridWindow
      {
         return mainWindow ? mainWindow.findChildByName("itemgrid_products") as IItemGridWindow : null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1959 = "_-e1r"
 * @identifier _SafeCls_5982 = "_-111"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafePkg_1401 = "_-12J"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_8582 = "_-y1m"
 */
