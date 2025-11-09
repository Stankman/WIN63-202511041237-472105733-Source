package com.sulake.habbo.catalog.collectibles.tabs
{
   import _SafePkg_222._SafeCls_449;
   import _SafePkg_222._SafeCls_1024;
   import _SafePkg_222._SafeCls_248;
   import _SafePkg_222._SafeCls_763;
   import _SafePkg_222._SafeCls_221;
   import _SafePkg_309._SafeCls_729;
   import _SafePkg_309._SafeCls_800;
   import _SafePkg_309._SafeCls_577;
   import _SafePkg_309._SafeCls_1009;
   import _SafePkg_309._SafeCls_913;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6022;
   import com.sulake.core.window.components._SafeCls_6057;
   import com.sulake.core.window.components._SafeCls_6144;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_6061;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog.collectibles.CollectiblesController;
   import com.sulake.habbo.catalog.collectibles.CollectiblesView;
   import com.sulake.habbo.catalog.collectibles.IRenderableCollectibleItem;
   import com.sulake.habbo.catalog.collectibles.renderer.MintInventoryItemRenderer;
   import com.sulake.habbo.catalog.collectibles.renderer.model.MintableItemWrapper;
   import com.sulake.habbo.catalog.collectibles.tabs.subviews.CollectibleProductPreviewer;
   import com.sulake.habbo.catalog.event.CatalogEvent;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_2007;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_1980;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_1430;
   import com.sulake.habbo.inventory._SafeCls_4308;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.utils.FriendlyTime;
   import com.sulake.habbo.utils.HabboWebTools;
   
   public class MintInventoryListTab implements _SafeCls_75
   {
      
      private static var PROGRESS_BAR_UPDATE_THRESHOLD:int = 1000;
      
      private var _disposed:Boolean;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_8306:IItemGridWindow;
      
      private var _SafeStr_7274:CollectiblesView;
      
      private var _SafeStr_6628:_SafeCls_5986;
      
      private var _SafeStr_6677:CollectiblesController;
      
      private var _SafeStr_9360:_SafeCls_5986;
      
      private var _SafeStr_9071:Boolean;
      
      private var _SafeStr_8764:Boolean;
      
      private var _SafeStr_8940:Boolean;
      
      private var _SafeStr_8796:Boolean;
      
      private var _SafeStr_8816:Boolean;
      
      private var _SafeStr_2221:Boolean;
      
      private var _SafeStr_9151:int;
      
      private var _productItems:Vector.<_SafeCls_1980>;
      
      private var _SafeStr_9947:Boolean;
      
      private var _tokenOffers:Vector.<_SafeCls_2007>;
      
      private var _SafeStr_8744:Boolean;
      
      private var _SafeStr_6660:MintInventoryItemRenderer;
      
      private var _SafeStr_8230:CollectibleProductPreviewer;
      
      private var _SafeStr_8210:IStaticBitmapWrapperWindow;
      
      private var _loadingIcon:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_8484:Number;
      
      private var _items:Vector.<MintInventoryItemRenderer>;
      
      private var _SafeStr_9032:Boolean;
      
      public function MintInventoryListTab(param1:CollectiblesView, param2:CollectiblesController)
      {
         super();
         _SafeStr_7274 = param1;
         _SafeStr_6677 = param2;
         _items = new Vector.<MintInventoryItemRenderer>(0);
         _SafeStr_6628 = _SafeStr_7274.window.findChildByName("mintingContainer") as _SafeCls_5986;
         _SafeStr_8306 = _SafeStr_6628.findChildByName("itemgrid_inventory") as IItemGridWindow;
         _SafeStr_9360 = _SafeStr_8306.getGridItemAt(0) as _SafeCls_5986;
         _SafeStr_8306.removeGridItem(_SafeStr_9360);
         _SafeStr_8210 = IStaticBitmapWrapperWindow(_SafeStr_6628.findChildByName("bg_star"));
         _loadingIcon = IStaticBitmapWrapperWindow(_SafeStr_6628.findChildByName("loading_icon"));
         _SafeStr_8230 = new CollectibleProductPreviewer(productPreviewBitmap,null,null,null,avatarImageWidget,placeholderImage);
         _SafeStr_8230.setPlaceholder();
         addMessageEvents();
         initializeData();
         updateReadyState(false);
         param2.registerUpdateReceiver(this,1);
         createWalletButton.addEventListener("WME_CLICK",onClickCreateWallet);
         moreInfoButton.addEventListener("WME_CLICK",onClickMoreInfo);
         stampsPurchaseDropdown.addEventListener("WE_SELECTED",onSelectTokenOffer);
         stampBuyButton.addEventListener("WME_CLICK",onBuyStampsClicked);
         collectButton.addEventListener("WME_CLICK",onCollectClicked);
      }
      
      private function addMessageEvents() : void
      {
         if(!_SafeStr_6677)
         {
            return;
         }
         _messageEvents = new Vector.<IMessageEvent>(0);
         _messageEvents.push(new _SafeCls_763(onCollectibleMintTokensMessage));
         _messageEvents.push(new _SafeCls_449(onCollectibleMintingEnabledMessage));
         _messageEvents.push(new _SafeCls_1024(onCollectableMintableItemTypesMessage));
         _messageEvents.push(new _SafeCls_221(onMintTokenOffersMessage));
         _messageEvents.push(new _SafeCls_248(onMintItemResult));
         for each(var _loc1_ in _messageEvents)
         {
            _SafeStr_6677.addMessageEvent(_loc1_);
         }
      }
      
      private function updateReadyState(param1:Boolean) : void
      {
         var _loc2_:Boolean = !_SafeStr_8796 && !_SafeStr_8816 && !_SafeStr_8764 && !_SafeStr_8940 && !_SafeStr_9071;
         if(_loc2_)
         {
            if(!_SafeStr_2221 && !_SafeStr_9032)
            {
               populateItems(_productItems);
            }
            else if(param1)
            {
               reloadPreview();
            }
         }
         _SafeStr_2221 = _loc2_;
         loadedContainer.visible = _SafeStr_2221;
         loadingContainer.visible = !_SafeStr_2221;
      }
      
      private function onCollectibleMintTokensMessage(param1:_SafeCls_763) : void
      {
         _SafeStr_9071 = false;
         _SafeStr_9151 = param1.getParser().totalTokens;
         mintTokenBalanceText.caption = String(_SafeStr_9151);
         updateReadyState(true);
      }
      
      private function onCollectibleMintingEnabledMessage(param1:_SafeCls_449) : void
      {
         _SafeStr_8940 = false;
         _SafeStr_9947 = param1.getParser().enabled;
         updateReadyState(true);
      }
      
      public function set activeWallet(param1:String) : void
      {
         _SafeStr_8796 = false;
         if(param1 != null)
         {
            _SafeStr_9071 = true;
            _SafeStr_6677.send(new _SafeCls_729(param1));
         }
         updateReadyState(true);
         stampPurchasingContainer.visible = param1 != null;
         noWalletContainer.visible = param1 == null;
      }
      
      private function onCollectableMintableItemTypesMessage(param1:_SafeCls_1024) : void
      {
         _SafeStr_8764 = false;
         _productItems = param1.getParser().collectibleProductItems;
         updateReadyState(true);
      }
      
      private function onMintTokenOffersMessage(param1:_SafeCls_221) : void
      {
         _tokenOffers = param1.getParser().tokenOffers;
         var _loc3_:Vector.<String> = new Vector.<String>();
         for each(var _loc2_ in _tokenOffers)
         {
            _loc3_.push(_loc2_.amountTokens);
         }
         stampsPurchaseDropdown.populateWithVector(_loc3_);
         if(_loc3_.length > 0)
         {
            stampsPurchaseDropdown.selection = 0;
            onSelectTokenOffer(null);
         }
      }
      
      private function onSelectTokenOffer(param1:_SafeCls_5966) : void
      {
         var _loc2_:_SafeCls_2007 = selectedTokenOffer;
         silverCost.caption = String(_loc2_.silverPrice);
         if(_loc2_.silverPrice <= _SafeStr_6677.catalog.getPurse().silverBalance)
         {
            stampBuyButton.enable();
         }
         else
         {
            stampBuyButton.disable();
         }
      }
      
      private function get selectedTokenOffer() : _SafeCls_2007
      {
         var _loc1_:int = stampsPurchaseDropdown.selection;
         if(_loc1_ < 0 || _loc1_ >= _tokenOffers.length)
         {
            return null;
         }
         return _tokenOffers[_loc1_];
      }
      
      private function onBuyStampsClicked(param1:WindowMouseEvent) : void
      {
         var _loc2_:_SafeCls_2007 = selectedTokenOffer;
         var _loc3_:String = _SafeStr_7274.activeWallet;
         if(_loc2_ == null || _loc3_ == null)
         {
            return;
         }
         var _loc4_:MintTokenPurchaseOffer = new MintTokenPurchaseOffer(_loc2_);
         HabboCatalog(_SafeStr_6677.catalog).showPurchaseConfirmation(_loc4_,-1,_loc3_);
      }
      
      public function onInventoryInitialize(param1:String) : void
      {
         if(param1 != "furni")
         {
            return;
         }
         _SafeStr_8816 = false;
         updateReadyState(true);
      }
      
      public function amountChangedForItem(param1:String, param2:int, param3:Boolean) : void
      {
         var _loc5_:_SafeCls_1980 = null;
         var _loc6_:Boolean = false;
         var _loc7_:Array = null;
         if(param1 != "furni")
         {
            return;
         }
         if(_SafeStr_2221 && _items != null && _items.length > 0)
         {
            for each(var _loc4_ in _items)
            {
               _loc5_ = _loc4_.item;
               _loc6_ = _loc5_.itemType == "i" && param3 || _loc5_.itemType == "s" && !param3;
               if(_loc6_ && _loc5_.itemTypeId == param2)
               {
                  _loc7_ = getIdsInInventory(_loc5_);
                  (_loc4_.renderableItem as MintableItemWrapper).amount = _loc7_.length;
                  _loc4_.updateVisuals();
                  if(_loc4_ == _SafeStr_6660)
                  {
                     reloadPreview();
                  }
                  return;
               }
            }
         }
      }
      
      private function initializeData() : void
      {
         _SafeStr_8764 = true;
         _SafeStr_6677.send(new _SafeCls_577());
         _SafeStr_8940 = true;
         _SafeStr_6677.send(new _SafeCls_913());
         if(!_SafeStr_6677.inventory.checkCategoryInitilization("furni"))
         {
            _SafeStr_8816 = true;
         }
         _SafeStr_8796 = true;
         if(_SafeStr_7274.walletsLoaded())
         {
            activeWallet = _SafeStr_7274.activeWallet;
         }
         stampBuyButton.disable();
         _SafeStr_6677.send(new _SafeCls_1009());
      }
      
      public function populateItems(param1:Vector.<_SafeCls_1980>) : void
      {
         var _loc4_:_SafeCls_5986 = null;
         var _loc3_:MintInventoryItemRenderer = null;
         for each(var _loc2_ in param1)
         {
            _loc4_ = _SafeStr_9360.clone() as _SafeCls_5986;
            _loc3_ = new MintInventoryItemRenderer(_SafeStr_6677,_loc2_,_loc4_,this,getIdsInInventory(_loc2_).length);
            _SafeStr_8306.addGridItem(_loc4_);
            _items.push(_loc3_);
         }
         _SafeStr_9032 = true;
         if(_items.length > 0)
         {
            _SafeStr_6660 = _items[0];
            _SafeStr_6660.activate();
            initMintItemPreview();
         }
         previewWindow.visible = _items.length > 0;
      }
      
      private function getIdsInInventory(param1:_SafeCls_1980) : Array
      {
         var _loc4_:String = param1.itemType;
         var _loc2_:Boolean = false;
         if(_loc4_ == "i")
         {
            _loc2_ = true;
         }
         else if(_loc4_ != "s")
         {
            return [];
         }
         var _loc5_:_SafeCls_4308 = _SafeStr_6677.inventory;
         var _loc3_:Array = _loc5_.getNonRentedInventoryIds("furni",param1.itemTypeId,_loc2_);
         return _loc3_ == null ? [] : _loc3_;
      }
      
      public function selectItem(param1:MintInventoryItemRenderer) : void
      {
         if(_SafeStr_6660 != null)
         {
            _SafeStr_6660.deactivate();
            _SafeStr_6660 = null;
         }
         if(param1 != null)
         {
            _SafeStr_6660 = param1;
            _SafeStr_6660.activate();
            initMintItemPreview();
         }
         else
         {
            _SafeStr_6660 = null;
         }
      }
      
      private function reloadPreview() : void
      {
         initMintItemPreview();
      }
      
      private function initMintItemPreview() : void
      {
         if(_SafeStr_6660 == null)
         {
            return;
         }
         var _loc3_:MintInventoryItemRenderer = _SafeStr_6660;
         _SafeStr_8230.clearPreviewer();
         _SafeStr_6677.previewImage(_loc3_.renderableItem,_SafeStr_8230);
         productNameText.caption = _SafeStr_6677.getProductName(_loc3_.renderableItem);
         var _loc5_:IRenderableCollectibleItem = _loc3_.renderableItem;
         var _loc1_:_SafeCls_1980 = _loc3_.item;
         var _loc2_:* = _SafeStr_7274.activeWallet == null;
         var _loc4_:* = _loc5_.amount == 0;
         var _loc6_:* = _SafeStr_9151 < _loc1_.price;
         var _loc7_:Boolean = isMintPeriodExpired();
         stampPricingText.caption = String(_loc1_.price);
         noFurniNotification.visible = _loc4_;
         if(_loc1_.regionLocked)
         {
            mintLockedText.caption = localization.getLocalization("shop.minting.region_locked");
            mintLockClosedImage.visible = true;
            mintLockOpenImage.visible = false;
         }
         else
         {
            mintLockedText.caption = localization.getLocalization("shop.minting.region_unlocked");
            mintLockClosedImage.visible = false;
            mintLockOpenImage.visible = true;
         }
         updateProgressBar(true);
         if(_loc2_ || _loc4_ || _loc6_ || _loc7_ || !_SafeStr_9947 || _SafeStr_8744)
         {
            collectButton.disable();
         }
         else
         {
            collectButton.enable();
         }
      }
      
      private function onCollectClicked(param1:WindowMouseEvent) : void
      {
         collectButton.disable();
         var _loc2_:_SafeCls_6061 = _SafeStr_6677.windowManager.confirm("${shop.minting.confirm.title}","${shop.minting.confirm.description}",0,onCollectConfirmDialogConfirm);
         _loc2_.titleBarColor = 2763306;
      }
      
      private function onCollectConfirmDialogConfirm(param1:_SafeCls_6061, param2:_SafeCls_5966) : void
      {
         var _loc3_:String = null;
         var _loc4_:Array = null;
         param1.dispose();
         if(param2.type == "WE_OK")
         {
            _loc3_ = _SafeStr_7274.activeWallet;
            if(_SafeStr_6660 == null || _loc3_ == null)
            {
               return;
            }
            _loc4_ = getIdsInInventory(_SafeStr_6660.item);
            if(_loc4_.length == 0)
            {
               return;
            }
            _SafeStr_8744 = true;
            _SafeStr_6677.send(new _SafeCls_800(_loc4_[0],_loc3_));
         }
         reloadPreview();
      }
      
      private function onMintItemResult(param1:_SafeCls_248) : void
      {
         var _loc2_:* = param1.getParser().mintResult == _SafeCls_1430._SafeStr_3771;
         _SafeStr_6677.catalog.events.dispatchEvent(new CatalogEvent(_loc2_ ? "COLLECTIBLES_MINT_SUCCESS" : "COLLECTIBLES_MINT_FAIL"));
         _SafeStr_8744 = false;
         reloadPreview();
      }
      
      public function updateProgressBar(param1:Boolean = true, param2:uint = 0) : void
      {
         var _loc6_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc7_:Number = NaN;
         _SafeStr_8484 += param2;
         var _loc9_:Boolean = param1 || _SafeStr_8484 >= PROGRESS_BAR_UPDATE_THRESHOLD;
         if(!_loc9_ || !_SafeStr_6660)
         {
            return;
         }
         _SafeStr_8484 = 0;
         var _loc5_:Number = _SafeStr_6660.item.startTime * 1000;
         var _loc8_:Number = _SafeStr_6660.item.endTime * 1000;
         if(_loc5_ > 0 && _loc8_ > 0)
         {
            _loc6_ = new Date().time;
            _loc10_ = Math.max(0,_loc8_ - _loc6_);
            _loc3_ = _loc8_ - _loc5_;
            _loc7_ = Math.min(1,_loc10_ / _loc3_);
            var _loc4_:* = _loc7_ <= 0;
            _loc7_ = Math.max(0,_loc7_);
            var _loc11_:int = int(completionProgressBarPadded.width);
            var _loc12_:int = _loc11_ * _loc7_;
            completionProgressBarTop.width = 0;
            completionProgressBarBottom.width = 0;
            var _loc13_:String = FriendlyTime.getFriendlyTime(localization,_loc10_ / 1000);
            completionProgressBarText.caption = localization.getLocalizationWithParams("shop.minting.time_left") + ": " + null;
         }
      }
      
      private function isMintPeriodExpired() : Boolean
      {
         if(_SafeStr_6660 == null)
         {
            return true;
         }
         return _SafeStr_6660.item.endTime * 1000 < new Date().time;
      }
      
      private function get localization() : _SafeCls_52
      {
         return _SafeStr_6677.localizationManager;
      }
      
      private function onClickCreateWallet(param1:WindowMouseEvent) : void
      {
         HabboWebTools.openWebPageAndMinimizeClient(_SafeStr_6677.getProperty("nft.wallet.create.url"));
      }
      
      private function onClickMoreInfo(param1:WindowMouseEvent) : void
      {
         HabboWebTools.openWebPageAndMinimizeClient(_SafeStr_6677.getProperty("web.settings.wallet.relativeUrl"));
      }
      
      private function removeMessageEvents() : void
      {
         if(!_SafeStr_6677 || !_messageEvents)
         {
            return;
         }
         for each(var _loc1_ in _messageEvents)
         {
            _SafeStr_6677.removeMessageEvent(_loc1_);
            _loc1_.dispose();
         }
         _messageEvents = null;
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
         if(_SafeStr_8306)
         {
            _SafeStr_8306.destroyGridItems();
         }
         _SafeStr_9032 = false;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         clearItems();
         removeMessageEvents();
         _SafeStr_6677.removeUpdateReceiver(this);
         super.dispose();
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function update(param1:uint) : void
      {
         var _loc2_:Number = NaN;
         _loc2_ = NaN;
         if(_SafeStr_2221)
         {
            _loc2_ = CollectionsTab.BG_STAR_ROTATE_SPEED * (param1 / 1000);
            _SafeStr_8210.rotation += _loc2_;
            _SafeStr_8210.rotation %= 360;
            _SafeStr_8210.invalidate();
            updateProgressBar(false,param1);
         }
         else
         {
            _loc2_ = CollectionsTab._SafeStr_8528 * (param1 / 1000);
            _loadingIcon.rotation += _loc2_;
            _loadingIcon.rotation %= 360;
            _loadingIcon.invalidate();
         }
      }
      
      private function get loadingContainer() : _SafeCls_5986
      {
         return _SafeStr_6628.findChildByName("loading_contents") as _SafeCls_5986;
      }
      
      private function get loadedContainer() : _SafeCls_5986
      {
         return _SafeStr_6628.findChildByName("loaded_content") as _SafeCls_5986;
      }
      
      private function get previewWindow() : _SafeCls_5986
      {
         return _SafeStr_6628.findChildByName("preview_container") as _SafeCls_5986;
      }
      
      private function get productPreviewBitmap() : _SafeCls_6139
      {
         return _SafeStr_6628.findChildByName("product_preview") as _SafeCls_6139;
      }
      
      private function get avatarImageWidget() : _SafeCls_6062
      {
         return _SafeStr_6628.findChildByName("avatar_image_widget") as _SafeCls_6062;
      }
      
      private function get productNameText() : ITextWindow
      {
         return _SafeStr_6628.findChildByName("preview_furni_name") as ITextWindow;
      }
      
      private function get placeholderImage() : IStaticBitmapWrapperWindow
      {
         return _SafeStr_6628.findChildByName("placeholder_image") as IStaticBitmapWrapperWindow;
      }
      
      private function get stampPricingText() : ITextWindow
      {
         return _SafeStr_6628.findChildByName("stamp_pricing") as ITextWindow;
      }
      
      private function get collectButton() : _SafeCls_5973
      {
         return _SafeStr_6628.findChildByName("collect_button") as _SafeCls_5973;
      }
      
      private function get noFurniNotification() : _SafeCls_6057
      {
         return _SafeStr_6628.findChildByName("no_furni_notify") as _SafeCls_6057;
      }
      
      private function get mintLockedText() : _SafeCls_6022
      {
         return _SafeStr_6628.findChildByName("mint_lock_text") as _SafeCls_6022;
      }
      
      private function get mintLockOpenImage() : IStaticBitmapWrapperWindow
      {
         return _SafeStr_6628.findChildByName("mint_lock_open_icon") as IStaticBitmapWrapperWindow;
      }
      
      private function get mintLockClosedImage() : IStaticBitmapWrapperWindow
      {
         return _SafeStr_6628.findChildByName("mint_lock_closed_icon") as IStaticBitmapWrapperWindow;
      }
      
      private function get completionProgressBar() : _SafeCls_5986
      {
         return _SafeStr_6628.findChildByName("progress_bar") as _SafeCls_5986;
      }
      
      private function get completionProgressBarPadded() : _SafeCls_5986
      {
         return _SafeStr_6628.findChildByName("progress_padded_bar") as _SafeCls_5986;
      }
      
      private function get completionProgressBarTop() : _SafeCls_5986
      {
         return _SafeStr_6628.findChildByName("progress_bar_top") as _SafeCls_5986;
      }
      
      private function get completionProgressBarBottom() : _SafeCls_5986
      {
         return _SafeStr_6628.findChildByName("progress_bar_bottom") as _SafeCls_5986;
      }
      
      private function get completionProgressBarText() : ITextWindow
      {
         return _SafeStr_6628.findChildByName("progress_bar_text") as ITextWindow;
      }
      
      private function get stampPurchasingContainer() : _SafeCls_5986
      {
         return _SafeStr_6628.findChildByName("stamp_purchasing_container") as _SafeCls_5986;
      }
      
      private function get noWalletContainer() : _SafeCls_5986
      {
         return _SafeStr_6628.findChildByName("no_wallet_container") as _SafeCls_5986;
      }
      
      private function get createWalletButton() : _SafeCls_5973
      {
         return _SafeStr_6628.findChildByName("create_wallet_button") as _SafeCls_5973;
      }
      
      private function get moreInfoButton() : _SafeCls_5973
      {
         return _SafeStr_6628.findChildByName("more_info_button") as _SafeCls_5973;
      }
      
      private function get mintTokenBalanceText() : ITextWindow
      {
         return _SafeStr_6628.findChildByName("mint_token_balance") as ITextWindow;
      }
      
      private function get silverCost() : ITextWindow
      {
         return _SafeStr_6628.findChildByName("silver_cost_text") as ITextWindow;
      }
      
      private function get stampBuyButton() : _SafeCls_5973
      {
         return _SafeStr_6628.findChildByName("silver_buy_button") as _SafeCls_5973;
      }
      
      private function get stampsPurchaseDropdown() : _SafeCls_6144
      {
         return _SafeStr_6628.findChildByName("stamps_purchase_dropdown") as _SafeCls_6144;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_221 = "_-xG"
 * @identifier _SafeCls_248 = "_-r1x"
 * @identifier _SafeCls_449 = "_-HW"
 * @identifier _SafeCls_577 = "_-M1M"
 * @identifier _SafeCls_729 = "_-81i"
 * @identifier _SafeCls_763 = "_-uh"
 * @identifier _SafeCls_800 = "_-HD"
 * @identifier _SafeCls_913 = "_-u1D"
 * @identifier _SafeCls_1009 = "_-Qb"
 * @identifier _SafeCls_1024 = "_-Z1R"
 * @identifier _SafeCls_1430 = "_-QT"
 * @identifier _SafeCls_1980 = "_-D1a"
 * @identifier _SafeCls_2007 = "_-020"
 * @identifier _SafeCls_4308 = "_-l1r"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6022 = "_-K2"
 * @identifier _SafeCls_6057 = "_-P1v"
 * @identifier _SafeCls_6061 = "_-82X"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6144 = "_-Qo"
 * @identifier _SafePkg_222 = "_-IA"
 * @identifier _SafePkg_309 = "_-N1Y"
 * @identifier _SafeStr_2221 = "_-II"
 * @identifier _SafeStr_3771 = "_-02C"
 * @identifier _SafeStr_6628 = "_-51p"
 * @identifier _SafeStr_6660 = "_-jt"
 * @identifier _SafeStr_6677 = "_-7v"
 * @identifier _SafeStr_7274 = "_-PV"
 * @identifier _SafeStr_8210 = "_-l1o"
 * @identifier _SafeStr_8230 = "_-n1P"
 * @identifier _SafeStr_8306 = "_-P1o"
 * @identifier _SafeStr_8484 = "_-N28"
 * @identifier _SafeStr_8528 = "_-O2G"
 * @identifier _SafeStr_8744 = "_-zC"
 * @identifier _SafeStr_8764 = "_-bX"
 * @identifier _SafeStr_8796 = "_-N6"
 * @identifier _SafeStr_8816 = "_-SW"
 * @identifier _SafeStr_8940 = "_-CK"
 * @identifier _SafeStr_9032 = "_-21I"
 * @identifier _SafeStr_9071 = "_-xZ"
 * @identifier _SafeStr_9151 = "_-Q1L"
 * @identifier _SafeStr_9360 = "_-Vf"
 * @identifier _SafeStr_9947 = "_-B2l"
 */
