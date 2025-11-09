package com.sulake.habbo.ui.widget.crafting
{
   import _SafePkg_1401._SafeCls_1959;
   import _SafePkg_1401._SafeCls_1968;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.session.furniture._SafeCls_5982;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.RoomUI;
   import com.sulake.habbo.ui.handler.CraftingWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.ui.widget.crafting.controller.CraftingInfoController;
   import com.sulake.habbo.ui.widget.crafting.controller.CraftingInventoryListController;
   import com.sulake.habbo.ui.widget.crafting.controller.CraftingMixerController;
   import com.sulake.habbo.ui.widget.crafting.controller.CraftingRecipeListController;
   import com.sulake.habbo.ui.widget.crafting.utils.CraftingFurnitureItem;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.habbo.window.utils.IModalDialog;
   
   public class CraftingWidget extends RoomWidgetBase
   {
      
      public static const MODE_NONE:int = 0;
      
      public static const MODE_SECRET_RECIPE:int = 1;
      
      public static const MODE_PUBLIC_RECIPE:int = 2;
      
      private var _roomUI:RoomUI;
      
      private var _SafeStr_7982:CraftingFurnitureItem;
      
      private var _SafeStr_6750:IModalDialog;
      
      private var _SafeStr_7789:_SafeCls_5986;
      
      private var _SafeStr_7602:CraftingInventoryListController;
      
      private var _SafeStr_7510:CraftingRecipeListController;
      
      private var _SafeStr_7244:CraftingMixerController;
      
      private var _SafeStr_7378:CraftingInfoController;
      
      private var _SafeStr_7377:int = 0;
      
      public function CraftingWidget(param1:IRoomWidgetHandler, param2:_SafeCls_4295, param3:RoomUI)
      {
         super(param1,param2,assets,localizations);
         _roomUI = param3;
         _SafeStr_7602 = new CraftingInventoryListController(this);
         _SafeStr_7510 = new CraftingRecipeListController(this);
         _SafeStr_7244 = new CraftingMixerController(this);
         _SafeStr_7378 = new CraftingInfoController(this);
         _assets = param3.assets;
         this.handler.widget = this;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         hide();
         _roomUI = null;
         if(_SafeStr_7602)
         {
            _SafeStr_7602.dispose();
            _SafeStr_7602 = null;
         }
         if(_SafeStr_7510)
         {
            _SafeStr_7510.dispose();
            _SafeStr_7510 = null;
         }
         if(_SafeStr_7244)
         {
            _SafeStr_7244.dispose();
            _SafeStr_7244 = null;
         }
         if(_SafeStr_7378)
         {
            _SafeStr_7378.dispose();
            _SafeStr_7378 = null;
         }
         if(_SafeStr_7789)
         {
            _SafeStr_7789.dispose();
            _SafeStr_7789 = null;
         }
         super.dispose();
      }
      
      public function hide() : void
      {
         handler.removeInventoryUpdateEvent();
         _SafeStr_7244.clearItems();
         _SafeStr_7602.clearItems();
         _SafeStr_7510.clearItems();
         if(craftingInProgress)
         {
            _SafeStr_7378.cancelCrafting();
         }
         _SafeStr_7377 = 0;
         if(_SafeStr_6750 != null)
         {
            _SafeStr_6750.dispose();
            _SafeStr_6750 = null;
         }
      }
      
      private function createMainWindow() : void
      {
         if(window != null)
         {
            return;
         }
         _SafeStr_6750 = windowManager.buildModalDialogFromXML(XML(assets.getAssetByName("craftingwidget_xml").content));
         if(!_SafeStr_6750 || !_SafeStr_6750.rootWindow)
         {
            return;
         }
         var _loc2_:_SafeCls_5959 = window.findChildByTag("close");
         if(_loc2_ != null)
         {
            _loc2_.addEventListener("WME_CLICK",onClose);
         }
         var _loc1_:IItemGridWindow = window.findChildByName("itemgrid_products") as IItemGridWindow;
         _SafeStr_7789 = _loc1_.getGridItemAt(0) as _SafeCls_5986;
         _loc1_.removeGridItem(_SafeStr_7789);
         window.procedure = onInput;
         window.center();
      }
      
      public function populateInventoryItems(param1:Vector.<CraftingFurnitureItem>) : void
      {
         _SafeStr_7602.populateInventoryItems(param1);
      }
      
      public function populateRecipeItems(param1:Vector.<CraftingFurnitureItem>) : void
      {
         _SafeStr_7510.populateRecipeItems(param1);
      }
      
      public function setInfoState(param1:int, ... rest) : void
      {
         if(_SafeStr_7378)
         {
            _SafeStr_7378.setState(param1,rest);
         }
      }
      
      private function onInput(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_DOWN")
         {
            return;
         }
         var _loc3_:* = param2.name;
         if("header_button_close" === _loc3_)
         {
            hide();
         }
      }
      
      private function onClose(param1:WindowMouseEvent) : void
      {
         hide();
      }
      
      public function setInfoText(param1:String) : void
      {
         var _loc2_:ITextWindow = window ? window.findChildByName("header_mixer") as ITextWindow : null;
         if(_loc2_)
         {
            _loc2_.text = param1;
         }
      }
      
      public function showWidget() : void
      {
         if(window)
         {
            return;
         }
         createMainWindow();
         setInfoText("");
         setInfoState(0);
      }
      
      public function showCraftingCategories(param1:Vector.<_SafeCls_1968>, param2:Vector.<String>, param3:IRoomEngine, param4:ISessionDataManager) : void
      {
         var _loc9_:* = undefined;
         var _loc6_:* = null;
         var _loc10_:_SafeCls_5982 = null;
         var _loc12_:_SafeCls_5982 = null;
         var _loc8_:Boolean = false;
         var _loc11_:CraftingFurnitureItem = null;
         var _loc5_:Array = null;
         _loc9_ = new Vector.<CraftingFurnitureItem>(0);
         for each(_loc6_ in param2)
         {
            _loc8_ = false;
            _loc10_ = param4.getFloorItemDataByName(_loc6_);
            if(!_loc10_)
            {
               _loc10_ = param4.getWallItemDataByName(_loc6_);
               _loc8_ = true;
               if(!_loc10_)
               {
                  continue;
               }
            }
            _loc11_ = new CraftingFurnitureItem(null,null,_loc10_);
            _loc5_ = handler.container.inventory.getNonRentedInventoryIds("furni",_loc11_.typeId,_loc8_);
            if(_loc5_ && _loc5_.length > 0)
            {
               _loc11_.inventoryIds = Vector.<int>(_loc5_);
            }
            _loc9_.push(_loc11_);
         }
         populateInventoryItems(_loc9_);
         _loc9_ = new Vector.<CraftingFurnitureItem>(0);
         for each(var _loc7_ in param1)
         {
            _loc10_ = param4.getFloorItemDataByName(_loc7_.furnitureClassName);
            _loc12_ = param4.getWallItemDataByName(_loc7_.furnitureClassName);
            if(_loc10_)
            {
               _loc9_.push(new CraftingFurnitureItem(_loc7_.recipeCode,_loc7_.productCode,_loc10_));
            }
            else if(_loc12_)
            {
               _loc9_.push(new CraftingFurnitureItem(_loc7_.recipeCode,_loc7_.productCode,_loc12_));
            }
         }
         populateRecipeItems(_loc9_);
      }
      
      public function showCraftableProduct(param1:CraftingFurnitureItem) : void
      {
         _SafeStr_7982 = param1;
         if(!_SafeStr_7982)
         {
            return;
         }
         setInfoText(_SafeStr_7982.furnitureData ? _SafeStr_7982.furnitureData.localizedName : "");
         handler.getCraftingRecipe(_SafeStr_7982.recipeCode,_SafeStr_7982.productCode);
      }
      
      public function showCraftingRecipe(param1:Vector.<_SafeCls_1959>) : void
      {
         showCraftableProductView();
         _SafeStr_7510.showRecipe(_SafeStr_7982,param1);
      }
      
      public function clearMixerItems() : void
      {
         if(_SafeStr_7244)
         {
            _SafeStr_7244.clearItems();
         }
      }
      
      public function mixerContentChanged(param1:Vector.<int>) : void
      {
         if(param1.length > 0)
         {
            setInfoState(1000);
            handler.getCraftingRecipesAvailable(param1);
         }
         else
         {
            setInfoState(1);
         }
      }
      
      public function showSecretRecipeView() : void
      {
         if(_SafeStr_7377 != 1)
         {
            clearMixerItems();
         }
         _SafeStr_7377 = 1;
         setInfoText("");
         setInfoState(1);
      }
      
      public function showCraftableProductView() : void
      {
         if(_SafeStr_7377 != 2)
         {
            clearMixerItems();
         }
         _SafeStr_7377 = 2;
         setInfoState(6);
      }
      
      public function doCrafting() : void
      {
         switch(_SafeStr_7377 - 1)
         {
            case 0:
               handler.doCraftingWithMixer();
               break;
            case 1:
               handler.doCraftingWithRecipe();
         }
      }
      
      public function getSelectedIngredients() : Vector.<int>
      {
         return _SafeStr_7244.collectSelectedFurnitureIds();
      }
      
      public function get inSecretRecipeMode() : Boolean
      {
         return _SafeStr_7377 == 1;
      }
      
      public function get craftingInProgress() : Boolean
      {
         return handler.craftingInProgress;
      }
      
      public function get inventoryDirty() : Boolean
      {
         return handler.inventoryDirty;
      }
      
      public function get itemTemplate() : _SafeCls_5986
      {
         return _SafeStr_7789;
      }
      
      public function get handler() : CraftingWidgetHandler
      {
         return _SafeStr_6562 as CraftingWidgetHandler;
      }
      
      public function get sessionDataManager() : ISessionDataManager
      {
         return handler.container.sessionDataManager;
      }
      
      public function get inventoryCtrl() : CraftingInventoryListController
      {
         return _SafeStr_7602;
      }
      
      public function get recipeCtrl() : CraftingRecipeListController
      {
         return _SafeStr_7510;
      }
      
      public function get mixerCtrl() : CraftingMixerController
      {
         return _SafeStr_7244;
      }
      
      public function get infoCtrl() : CraftingInfoController
      {
         return _SafeStr_7378;
      }
      
      public function get window() : _SafeCls_5986
      {
         return _SafeStr_6750 ? _SafeStr_6750.rootWindow as _SafeCls_5986 : null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1959 = "_-e1r"
 * @identifier _SafeCls_1968 = "_-kk"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5982 = "_-111"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafePkg_1401 = "_-12J"
 * @identifier _SafeStr_6562 = "_-61m"
 * @identifier _SafeStr_6750 = "_-ew"
 * @identifier _SafeStr_7244 = "_-12T"
 * @identifier _SafeStr_7377 = "_-C2C"
 * @identifier _SafeStr_7378 = "_-fj"
 * @identifier _SafeStr_7510 = "_-P1p"
 * @identifier _SafeStr_7602 = "_-FA"
 * @identifier _SafeStr_7789 = "_-KA"
 * @identifier _SafeStr_7982 = "_-BN"
 */
