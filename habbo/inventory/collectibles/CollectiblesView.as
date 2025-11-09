package com.sulake.habbo.inventory.collectibles
{
   import _SafePkg_1413._SafeCls_2029;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6144;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.avatar._SafeCls_4502;
   import com.sulake.habbo.catalog.collectibles._SafeCls_6099;
   import com.sulake.habbo.inventory.IInventoryView;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.habbo.window.widgets._SafeCls_6025;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class CollectiblesView implements IInventoryView, _SafeCls_4502
   {
      
      private static const IMAGE_UPDATE_DELAY_MS:int = 30;
      
      private static const FILTER_OPTIONS:Array = [1,0,11,9,4,2,10];
      
      private const STATE_NULL:int = 0;
      
      private const STATE_INITIALIZING:int = 1;
      
      private const STATE_EMPTY:int = 2;
      
      private const STATE_CONTENT:int = 3;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _SafeStr_6543:_SafeCls_5986;
      
      private var _SafeStr_6558:CollectiblesModel;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_4000:Boolean = false;
      
      private var _SafeStr_7020:CollectiblesGridView;
      
      private var _groupedItems:_SafeCls_58 = new _SafeCls_58();
      
      private var _SafeStr_8156:int = 0;
      
      private var _SafeStr_7419:Timer;
      
      public function CollectiblesView(param1:CollectiblesModel, param2:_SafeCls_4295, param3:_SafeCls_55)
      {
         super();
         _SafeStr_6558 = param1;
         _windowManager = param2;
         _SafeStr_7419 = new Timer(30);
         _SafeStr_7419.addEventListener("timer",onImageUpdateTimerEvent);
         _SafeStr_7419.start();
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get isVisible() : Boolean
      {
         return _SafeStr_6543 && _SafeStr_6543.parent != null && _SafeStr_6543.visible;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         _windowManager = null;
         _SafeStr_6558 = null;
         if(_SafeStr_7020 != null)
         {
            _SafeStr_7020.dispose();
            _SafeStr_7020 = null;
         }
         if(_SafeStr_6543)
         {
            _SafeStr_6543.dispose();
            _SafeStr_6543 = null;
         }
         if(_SafeStr_7419 != null)
         {
            _SafeStr_7419.removeEventListener("timer",onImageUpdateTimerEvent);
            _SafeStr_7419.stop();
            _SafeStr_7419 = null;
         }
      }
      
      public function getWindowContainer() : _SafeCls_5986
      {
         if(!_SafeStr_4000)
         {
            init();
         }
         if(_SafeStr_6543 == null || Boolean(_SafeStr_6543.disposed))
         {
            return null;
         }
         return _SafeStr_6543;
      }
      
      public function initCollectibles(param1:Vector.<_SafeCls_2029>, param2:Vector.<_SafeCls_2029>) : void
      {
         var _loc5_:CollectibleGroupedItem = null;
         var _loc8_:String = null;
         var _loc6_:* = undefined;
         for each(var _loc3_ in param1)
         {
            _loc8_ = groupKey(_loc3_);
            if(_groupedItems.hasKey(_loc8_))
            {
               _loc5_ = _groupedItems.getValue(_loc8_);
               _loc5_.addAssetId(_loc3_.assetId);
            }
            else
            {
               _loc6_ = new Vector.<Number>();
               _loc6_.push(_loc3_.assetId);
               _loc5_ = new CollectibleGroupedItem(_loc3_,_loc6_,_SafeStr_6558);
               _groupedItems.add(_loc8_,_loc5_);
            }
         }
         for each(var _loc9_ in param2)
         {
            _loc8_ = groupKey(_loc9_);
            if(_groupedItems.hasKey(_loc8_))
            {
               _loc5_ = _groupedItems.getValue(_loc8_);
               if(_loc5_.removeAssetId(_loc9_.assetId))
               {
                  if(_loc5_.amount == 0)
                  {
                     _loc5_.dispose();
                     _groupedItems.remove(_loc8_);
                  }
               }
            }
         }
         var _loc7_:Vector.<CollectibleGroupedItem> = new Vector.<CollectibleGroupedItem>();
         for each(var _loc4_ in _groupedItems.getValues())
         {
            _loc7_.push(_loc4_);
         }
         _SafeStr_7020.setItems(_loc7_);
         updateState();
         updatePreview();
      }
      
      private function maybeSelectFirst() : void
      {
         if(_SafeStr_6558.selected == null && _SafeStr_7020.currentPageItems != null && _SafeStr_7020.currentPageItems.length > 0)
         {
            _SafeStr_6558.setSelected(_SafeStr_7020.currentPageItems[0]);
         }
      }
      
      public function unlockAll() : void
      {
         var _loc1_:Array = _groupedItems.getValues();
         for each(var _loc2_ in _loc1_)
         {
            _loc2_.unlockAll();
         }
      }
      
      public function findGroupedItem(param1:_SafeCls_2029, param2:Boolean = true) : CollectibleGroupedItem
      {
         var _loc4_:String = groupKey(param1);
         var _loc3_:CollectibleGroupedItem = _groupedItems.getValue(_loc4_);
         if(_loc3_ == null)
         {
            return null;
         }
         if(!param2 || _loc3_.hasAsset(param1.assetId))
         {
            return _loc3_;
         }
         return null;
      }
      
      public function updateFilters() : void
      {
         if(!_SafeStr_4000)
         {
            return;
         }
         if(_SafeStr_6543 == null || Boolean(_SafeStr_6543.disposed))
         {
            return;
         }
         var _loc2_:int = filterOptions.selection;
         var _loc1_:int = int(_loc2_ <= 0 ? -1 : FILTER_OPTIONS[_loc2_ - 1]);
         _SafeStr_7020.setFilter(_loc1_,filterText.caption);
      }
      
      private function groupKey(param1:_SafeCls_2029) : String
      {
         return param1.productCode;
      }
      
      public function updatePreview() : void
      {
         if(!_SafeStr_4000)
         {
            return;
         }
         maybeSelectFirst();
         if(_SafeStr_6543 == null || Boolean(_SafeStr_6543.disposed))
         {
            return;
         }
         var _loc4_:CollectibleGroupedItem = _SafeStr_6558.selected;
         if(_loc4_ == null)
         {
            return;
         }
         var _loc1_:_SafeCls_6099 = _SafeStr_6558.controller.catalog.collectorHub;
         var _loc2_:String = _loc1_.getProductName(_loc4_.renderableItem);
         var _loc3_:String = _loc1_.getProductType(_loc4_.renderableItem);
         (nftImageWidget.widget as _SafeCls_6025).productInfo = _loc4_.renderableItem;
         nftNameText.text = _loc2_;
         nftTypeText.text = _SafeStr_6558.controller.localization.getLocalization("collectibles.item.type") + ": " + _loc3_;
         if(_loc4_ == null || _loc4_.unlockedAssetCount == 0)
         {
            offerButton.disable();
         }
         else
         {
            offerButton.enable();
         }
      }
      
      private function init() : void
      {
         _SafeStr_6543 = _SafeStr_6558.controller.view.getView("collectibles");
         _SafeStr_6543.procedure = windowEventProc;
         _SafeStr_6543.visible = false;
         var _loc1_:IItemGridWindow = _SafeStr_6543.findChildByName("item_grid") as IItemGridWindow;
         var _loc2_:IItemListWindow = _SafeStr_6543.findChildByName("item_grid_pages") as IItemListWindow;
         _loc2_.enableScrollByDragging = true;
         _SafeStr_7020 = new CollectiblesGridView(this,_loc1_,_loc2_);
         _SafeStr_6543.findChildByName("filter").caption = "";
         populateFilterOptions();
         _SafeStr_4000 = true;
         updateState();
      }
      
      private function onImageUpdateTimerEvent(param1:TimerEvent) : void
      {
         initListImages();
      }
      
      private function initListImages() : void
      {
         if(_SafeStr_7020 && _SafeStr_7020.currentPageItems)
         {
            for each(var _loc1_ in _SafeStr_7020.currentPageItems)
            {
               if(!_loc1_.isInitialized)
               {
                  _loc1_.initializeImage();
                  break;
               }
            }
         }
      }
      
      private function populateFilterOptions() : void
      {
         var _loc3_:Array = [];
         var _loc2_:_SafeCls_52 = _SafeStr_6558.controller.localization;
         _loc3_.push(_loc2_.getLocalization("inventory.filter.option.everything","Everything"));
         for each(var _loc1_ in FILTER_OPTIONS)
         {
            switch(_loc1_)
            {
               case 0:
                  _loc3_.push(_loc2_.getLocalization("product.type.wall"));
                  break;
               case 1:
                  _loc3_.push(_loc2_.getLocalization("product.type.room"));
                  break;
               case 2:
                  _loc3_.push(_loc2_.getLocalization("product.type.effect"));
                  break;
               case 4:
                  _loc3_.push(_loc2_.getLocalization("product.type.badge"));
                  break;
               case 9:
                  _loc3_.push(_loc2_.getLocalization("product.type.chatstyle"));
                  break;
               case 10:
                  _loc3_.push(_loc2_.getLocalization("product.type.pets"));
                  break;
               case 11:
                  _loc3_.push(_loc2_.getLocalization("product.type.clothing"));
            }
         }
         filterOptions.populate(_loc3_);
         filterOptions.selection = 0;
      }
      
      public function updateState() : void
      {
         var _loc1_:int = 0;
         if(!_SafeStr_4000)
         {
            return;
         }
         var _loc2_:_SafeCls_58 = _SafeStr_6558.items;
         if(!_SafeStr_6558.isListInitialized())
         {
            _loc1_ = 1;
         }
         else if(!_loc2_ || _loc2_.length == 0)
         {
            _loc1_ = 2;
         }
         else
         {
            _loc1_ = 3;
         }
         if(_SafeStr_8156 == _loc1_)
         {
            return;
         }
         _SafeStr_8156 = _loc1_;
         updateContainerVisibility();
      }
      
      public function updateContainerVisibility() : void
      {
         if(_SafeStr_6558.controller.currentCategoryId != "collectibles")
         {
            return;
         }
         var _loc1_:_SafeCls_5986 = _SafeStr_6558.controller.view.loadingContainer;
         var _loc4_:_SafeCls_5986 = _SafeStr_6558.controller.view.emptyContainer;
         var _loc5_:_SafeCls_5959 = _SafeStr_6543.findChildByName("grid_container");
         var _loc3_:_SafeCls_5959 = _SafeStr_6543.findChildByName("options_container");
         var _loc2_:_SafeCls_5959 = _SafeStr_6543.findChildByName("preview_container");
         switch(_SafeStr_8156 - 1)
         {
            case 0:
               if(_loc1_)
               {
                  _loc1_.visible = true;
               }
               if(_loc4_)
               {
                  _loc4_.visible = false;
               }
               _loc5_.visible = false;
               _loc3_.visible = false;
               _loc2_.visible = false;
               break;
            case 1:
               if(_loc1_)
               {
                  _loc1_.visible = false;
               }
               if(_loc4_)
               {
                  _loc4_.visible = true;
               }
               _loc5_.visible = false;
               _loc3_.visible = false;
               _loc2_.visible = false;
               break;
            case 2:
               if(_loc1_)
               {
                  _loc1_.visible = false;
               }
               if(_loc4_)
               {
                  _loc4_.visible = false;
               }
               _loc5_.visible = true;
               _loc3_.visible = true;
               _loc2_.visible = true;
         }
      }
      
      private function windowEventProc(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc4_:int = 0;
         var _loc3_:WindowKeyboardEvent = null;
         if(param1.type == "WME_CLICK")
         {
            switch(param2.name)
            {
               case "clear_filter_button":
                  _SafeStr_6543.findChildByName("filter").caption = "";
                  param2.visible = false;
                  updateFilters();
                  break;
               case "offertotrade_btn":
                  _loc4_ = Math.min(Math.max(1,int(offerAmountInput.caption)),_SafeStr_6558.selected.unlockedAssetCount);
                  if(_loc4_ != int(offerAmountInput.caption))
                  {
                     offerAmountInput.caption = String(_loc4_);
                  }
                  _SafeStr_6558.requestAddTrading(_SafeStr_6558.selected,_loc4_);
            }
         }
         else if(param1.type == "WKE_KEY_UP")
         {
            _loc3_ = param1 as WindowKeyboardEvent;
            var _loc5_:* = param2.name;
            if("filter" === _loc5_)
            {
               _SafeStr_6543.findChildByName("clear_filter_button").visible = param2.caption.length > 0;
               if(_loc3_.keyCode == 13)
               {
                  updateFilters();
               }
            }
         }
         if(param1.type == "WE_SELECTED")
         {
            _loc5_ = param2.name;
            if("filter.options" === _loc5_)
            {
               updateFilters();
            }
         }
      }
      
      public function avatarImageReady(param1:String) : void
      {
      }
      
      private function get nftImageWidget() : _SafeCls_6062
      {
         return _SafeStr_6543.findChildByName("nft_image") as _SafeCls_6062;
      }
      
      private function get nftNameText() : ITextWindow
      {
         return _SafeStr_6543.findChildByName("nft_name") as ITextWindow;
      }
      
      private function get nftTypeText() : ITextWindow
      {
         return _SafeStr_6543.findChildByName("nft_type") as ITextWindow;
      }
      
      private function get offerAmountInput() : ITextFieldWindow
      {
         return _SafeStr_6543.findChildByName("offertotrade_cnt") as ITextFieldWindow;
      }
      
      private function get offerButton() : _SafeCls_5973
      {
         return _SafeStr_6543.findChildByName("offertotrade_btn") as _SafeCls_5973;
      }
      
      private function get filterOptions() : _SafeCls_6144
      {
         return _SafeStr_6543.findChildByName("filter.options") as _SafeCls_6144;
      }
      
      private function get filterText() : ITextFieldWindow
      {
         return _SafeStr_6543.findChildByName("filter") as ITextFieldWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_2029 = "_-3m"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4502 = "_-MO"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6025 = "_-32z"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6099 = "_-ue"
 * @identifier _SafeCls_6144 = "_-Qo"
 * @identifier _SafePkg_1413 = "_-so"
 * @identifier _SafeStr_4000 = "_-31B"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_6558 = "_-b1t"
 * @identifier _SafeStr_7020 = "_-R1i"
 * @identifier _SafeStr_7419 = "_-12C"
 * @identifier _SafeStr_8156 = "_-42h"
 */
