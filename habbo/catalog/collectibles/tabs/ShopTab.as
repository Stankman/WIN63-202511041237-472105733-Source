package com.sulake.habbo.catalog.collectibles.tabs
{
   import _SafePkg_222._SafeCls_490;
   import _SafePkg_309._SafeCls_947;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog.collectibles.CollectiblesController;
   import com.sulake.habbo.catalog.collectibles.CollectiblesView;
   import com.sulake.habbo.catalog.collectibles.renderer.ShopCollectibleItemRenderer;
   import com.sulake.habbo.catalog.collectibles.renderer.collections.CollectionsNavigationNodeRenderer;
   import com.sulake.habbo.catalog.collectibles.renderer.collections.ShopNavigationNodeRenderer;
   import com.sulake.habbo.catalog.collectibles.tabs.subviews.CollectibleProductPreviewer;
   import com.sulake.habbo.catalog.collectibles.tabs.subviews.CollectionView;
   import com.sulake.habbo.catalog.purse._SafeCls_5994;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_2088;
   
   public class ShopTab implements _SafeCls_75
   {
      
      public static var BG_STAR_ROTATE_SPEED:Number = 20;
      
      public static var _SafeStr_8528:Number = 90;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_7274:CollectiblesView;
      
      private var _SafeStr_6677:CollectiblesController;
      
      private var _SafeStr_6628:_SafeCls_5986;
      
      private var _navigationList:IItemListWindow;
      
      private var _renderableItems:Vector.<ShopNavigationNodeRenderer>;
      
      private var _SafeStr_9830:_SafeCls_5959;
      
      private var _waitingForOffers:Boolean;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_6985:ShopNavigationNodeRenderer;
      
      private var _SafeStr_7166:CollectionView;
      
      private var _SafeStr_8210:IStaticBitmapWrapperWindow;
      
      private var _loadingIcon:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_2221:Boolean;
      
      private var _SafeStr_9505:_SafeCls_5986;
      
      private var _SafeStr_9584:IItemGridWindow;
      
      private var _gridItems:Vector.<ShopCollectibleItemRenderer>;
      
      private var _SafeStr_6660:ShopCollectibleItemRenderer;
      
      private var _SafeStr_8230:CollectibleProductPreviewer;
      
      private var _currentOffers:Array = [];
      
      private var _offersByCategory:Object = {};
      
      public function ShopTab(param1:CollectiblesView, param2:CollectiblesController)
      {
         super();
         _SafeStr_7274 = param1;
         _SafeStr_6677 = param2;
         _SafeStr_6628 = _SafeCls_5986(_SafeStr_7274.window.findChildByName("shopContainer"));
         _navigationList = IItemListWindow(_SafeStr_6628.findChildByName("navigationList"));
         _SafeStr_9830 = _navigationList.removeListItem(_navigationList.getListItemByName("item_template"));
         _renderableItems = new Vector.<ShopNavigationNodeRenderer>();
         var _loc3_:IItemGridWindow = _SafeStr_6628.findChildByName("itemgrid_shop") as IItemGridWindow;
         _SafeStr_9584 = _loc3_;
         _SafeStr_9505 = _loc3_.getGridItemAt(0) as _SafeCls_5986;
         _loc3_.removeGridItems();
         _gridItems = new Vector.<ShopCollectibleItemRenderer>();
         _SafeStr_8230 = new CollectibleProductPreviewer(productPreviewBitmap,badgeImageWidget,petImageWidget,unknownImageWindow,avatarImageWidget,placeholderImage,effectImageWidget,controller.avatarRenderManager);
         _SafeStr_8230.setPlaceholder();
         setReady(false);
         addMessageEvents();
         requestNftStoreOffers();
         buyButton.addEventListener("WME_CLICK",onClickBuy);
         _SafeStr_8210 = IStaticBitmapWrapperWindow(_SafeStr_6628.findChildByName("bg_star"));
         _loadingIcon = IStaticBitmapWrapperWindow(_SafeStr_6628.findChildByName("loading_icon"));
         controller.registerUpdateReceiver(this,1);
      }
      
      private function addMessageEvents() : void
      {
         _messageEvents = new Vector.<IMessageEvent>(0);
         _messageEvents.push(new _SafeCls_490(onNftStoreOffers));
         for each(var _loc1_ in _messageEvents)
         {
            _SafeStr_6677.addMessageEvent(_loc1_);
         }
      }
      
      private function onNftStoreOffers(param1:_SafeCls_490) : void
      {
         if(!_waitingForOffers || _navigationList.numListItems != 0)
         {
            return;
         }
         _waitingForOffers = false;
         var _loc2_:Array = param1.getParser().nftStoreOffers;
         _currentOffers = _loc2_;
         createNavigationNodes();
         if(_renderableItems.length > 0)
         {
            activateCategory(_renderableItems[0]);
         }
         setReady(true);
         collectionContainer.visible = _renderableItems.length > 0;
      }
      
      private function createNavigationNodes() : void
      {
         for each(var _loc1_ in _currentOffers)
         {
            if(_loc1_ != null)
            {
               var _loc3_:String = _SafeStr_6677.localizationManager.getLocalization(getNavigationCategory(_loc1_.productInfo.productTypeId));
               if(!_offersByCategory.hasOwnProperty(null))
               {
                  _offersByCategory[null] = [];
                  var _loc2_:ShopNavigationNodeRenderer = new ShopNavigationNodeRenderer(this,null);
                  _navigationList.addListItem(null.window);
                  _renderableItems.push(null);
               }
               _offersByCategory[null].push(_loc1_);
            }
         }
      }
      
      private function getNavigationCategory(param1:int) : String
      {
         switch(param1)
         {
            case 0:
            case 1:
               return "shop.furni.title";
            case 10:
               return "shop.pets.title";
            case 11:
               return "shop.clothes.title";
            default:
               return "product.type.other";
         }
      }
      
      private function setReady(param1:Boolean) : void
      {
         loadedContainer.visible = param1;
         loadingContainer.visible = !param1;
         _SafeStr_2221 = param1;
      }
      
      private function requestNftStoreOffers() : void
      {
         clearNavigationList();
         _waitingForOffers = true;
         _SafeStr_6677.send(new _SafeCls_947());
      }
      
      public function activateCategory(param1:ShopNavigationNodeRenderer) : void
      {
         if(_SafeStr_6985 == param1)
         {
            return;
         }
         if(_SafeStr_6985 != null)
         {
            _SafeStr_6985.deactivate();
         }
         _SafeStr_6985 = param1;
         _SafeStr_6985.activate();
         populateGridItems();
      }
      
      public function populateGridItems() : void
      {
         var _loc4_:_SafeCls_5986 = null;
         var _loc3_:ShopCollectibleItemRenderer = null;
         clearGridItems();
         if(_offersByCategory[_SafeStr_6985.category].length <= 0)
         {
            return;
         }
         var _loc1_:_SafeCls_5986 = gridItemTemplate;
         for each(var _loc2_ in _offersByCategory[_SafeStr_6985.category])
         {
            _loc4_ = _loc1_.clone() as _SafeCls_5986;
            _loc3_ = new ShopCollectibleItemRenderer(controller,_loc2_,_loc4_,this);
            itemGrid.addGridItem(_loc4_);
            _gridItems.push(_loc3_);
         }
         selectItem(_gridItems[0]);
      }
      
      public function clearGridItems() : void
      {
         _SafeStr_6660 = null;
         if(_gridItems)
         {
            for each(var _loc1_ in _gridItems)
            {
               _loc1_.dispose();
            }
            _gridItems.length = 0;
         }
         if(itemGrid)
         {
            itemGrid.destroyGridItems();
         }
      }
      
      public function selectItem(param1:ShopCollectibleItemRenderer) : void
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
            initItemPreview();
         }
         else
         {
            _SafeStr_6660 = null;
         }
      }
      
      private function initItemPreview() : void
      {
         if(_SafeStr_6660 == null)
         {
            return;
         }
         var _loc2_:ShopCollectibleItemRenderer = _SafeStr_6660;
         var _loc1_:_SafeCls_2088 = _loc2_.offer;
         _SafeStr_8230.clearPreviewer();
         _SafeStr_6677.previewImage(_loc2_.renderableItem,_SafeStr_8230);
         productNameText.caption = _SafeStr_6677.getProductName(_loc2_.renderableItem);
         emeraldPriceText.caption = _loc1_.emeraldPrice.toString();
         var _loc3_:* = _loc1_.mintLimit > 0;
         mintLimitContainer.visible = _loc3_;
         if(_loc3_)
         {
            mintLimitText.caption = _loc1_.mintedCount + "/" + _loc1_.mintLimit;
         }
         if(_loc1_.mintedCount < _loc1_.mintLimit || _loc1_.mintLimit == -1)
         {
            buyButton.enable();
         }
         else
         {
            buyButton.disable();
         }
      }
      
      private function onClickBuy(param1:WindowMouseEvent) : void
      {
         var _loc2_:NftStorePurchaseOffer = new NftStorePurchaseOffer(_SafeStr_6660.offer);
         var _loc3_:_SafeCls_5994 = controller.catalog.getPurse();
         if(_loc3_.emeraldBalance < _loc2_.priceInEmerald)
         {
            HabboCatalog(_SafeStr_6677.catalog).showNotEnoughActivityPointsAlert(1001);
            return;
         }
         HabboCatalog(_SafeStr_6677.catalog).showPurchaseConfirmation(_loc2_,-1,activeWallet);
      }
      
      public function get navigationItemTemplate() : _SafeCls_5959
      {
         return _SafeStr_9830;
      }
      
      private function get collectionContainer() : _SafeCls_5986
      {
         return _SafeStr_6628.findChildByName("collection_content") as _SafeCls_5986;
      }
      
      private function get loadingContainer() : _SafeCls_5986
      {
         return _SafeStr_6628.findChildByName("loading_contents") as _SafeCls_5986;
      }
      
      private function get loadedContainer() : _SafeCls_5986
      {
         return _SafeStr_6628.findChildByName("loaded_content") as _SafeCls_5986;
      }
      
      private function clearNavigationList() : void
      {
         _SafeStr_6985 = null;
         _navigationList.removeListItems();
         for each(var _loc1_ in _renderableItems)
         {
            _loc1_.dispose();
         }
         _renderableItems.length = 0;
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
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         controller.removeUpdateReceiver(this);
         _SafeStr_8230.clearPreviewer();
         clearNavigationList();
         clearGridItems();
         removeMessageEvents();
         buyButton.removeEventListener("WME_CLICK",onClickBuy);
         if(_SafeStr_6985 != null)
         {
            _SafeStr_6985.dispose();
            _SafeStr_6985 = null;
         }
         super.dispose();
      }
      
      public function get controller() : CollectiblesController
      {
         return _SafeStr_6677;
      }
      
      public function get activeWallet() : String
      {
         return _SafeStr_7274.activeWallet;
      }
      
      public function get gridItemTemplate() : _SafeCls_5986
      {
         return _SafeStr_9505;
      }
      
      public function get itemGrid() : IItemGridWindow
      {
         return _SafeStr_9584;
      }
      
      private function get avatarImageWidget() : _SafeCls_6062
      {
         return _SafeStr_6628.findChildByName("avatar_image_widget") as _SafeCls_6062;
      }
      
      private function get badgeImageWidget() : _SafeCls_6062
      {
         return _SafeStr_6628.findChildByName("badge_image_widget") as _SafeCls_6062;
      }
      
      private function get petImageWidget() : _SafeCls_6062
      {
         return _SafeStr_6628.findChildByName("pet_image_widget") as _SafeCls_6062;
      }
      
      private function get effectImageWidget() : _SafeCls_6062
      {
         return _SafeStr_6628.findChildByName("effect_image_widget") as _SafeCls_6062;
      }
      
      private function get unknownImageWindow() : IStaticBitmapWrapperWindow
      {
         return _SafeStr_6628.findChildByName("unknown_image") as IStaticBitmapWrapperWindow;
      }
      
      private function get placeholderImage() : IStaticBitmapWrapperWindow
      {
         return _SafeStr_6628.findChildByName("placeholder_image") as IStaticBitmapWrapperWindow;
      }
      
      private function get productPreviewBitmap() : _SafeCls_6139
      {
         return _SafeStr_6628.findChildByName("product_preview") as _SafeCls_6139;
      }
      
      private function get productNameText() : ITextWindow
      {
         return _SafeStr_6628.findChildByName("preview_furni_name") as ITextWindow;
      }
      
      private function get buyButton() : _SafeCls_5973
      {
         return _SafeStr_6628.findChildByName("buy_button") as _SafeCls_5973;
      }
      
      private function get emeraldPriceText() : ITextWindow
      {
         return _SafeStr_6628.findChildByName("price_text") as ITextWindow;
      }
      
      private function get mintLimitText() : ITextWindow
      {
         return _SafeStr_6628.findChildByName("mintlimit_text") as ITextWindow;
      }
      
      private function get mintLimitContainer() : _SafeCls_5959
      {
         return _SafeStr_6628.findChildByName("mintlimit_container") as _SafeCls_5959;
      }
      
      public function update(param1:uint) : void
      {
         var _loc2_:Number = NaN;
         _loc2_ = NaN;
         if(_SafeStr_2221)
         {
            _loc2_ = BG_STAR_ROTATE_SPEED * (param1 / 1000);
            _SafeStr_8210.rotation += _loc2_;
            _SafeStr_8210.rotation %= 360;
            _SafeStr_8210.invalidate();
            if(_SafeStr_7166 != null)
            {
               _SafeStr_7166.updateBonusProgressBar(false,param1);
            }
         }
         else
         {
            _loc2_ = _SafeStr_8528 * (param1 / 1000);
            _loadingIcon.rotation += _loc2_;
            _loadingIcon.rotation %= 360;
            _loadingIcon.invalidate();
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_490 = "_-Lw"
 * @identifier _SafeCls_947 = "_-jA"
 * @identifier _SafeCls_2088 = "_-N1t"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5994 = "_-pO"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafePkg_222 = "_-IA"
 * @identifier _SafePkg_309 = "_-N1Y"
 * @identifier _SafeStr_2221 = "_-II"
 * @identifier _SafeStr_6628 = "_-51p"
 * @identifier _SafeStr_6660 = "_-jt"
 * @identifier _SafeStr_6677 = "_-7v"
 * @identifier _SafeStr_6985 = "_-i1I"
 * @identifier _SafeStr_7166 = "_-K0"
 * @identifier _SafeStr_7274 = "_-PV"
 * @identifier _SafeStr_8210 = "_-l1o"
 * @identifier _SafeStr_8230 = "_-n1P"
 * @identifier _SafeStr_8528 = "_-O2G"
 * @identifier _SafeStr_9505 = "_-Ao"
 * @identifier _SafeStr_9584 = "_-Jp"
 * @identifier _SafeStr_9830 = "_-Z1j"
 */
