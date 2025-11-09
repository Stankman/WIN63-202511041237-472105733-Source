package com.sulake.habbo.catalog.viewer
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.runtime.events.EventDispatcherWrapper;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_5979;
   import com.sulake.habbo.catalog.viewer.widgets.ActivityPointDisplayCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.AddOnBadgeViewCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.BuilderAddonsCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.BuilderCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.BuilderLoyaltyCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.BuilderSubscriptionCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.BundleGridViewCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.BundlePurchaseExtraInfoWidget;
   import com.sulake.habbo.catalog.viewer.widgets.BuyGuildWidget;
   import com.sulake.habbo.catalog.viewer.widgets.ClubBuyCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.ClubGiftWidget;
   import com.sulake.habbo.catalog.viewer.widgets.ColourGridCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.FeaturedItemsCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.FirstProductSelectorCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.GuildBadgeViewCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.GuildForumSelectorCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.GuildSelectorCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.ItemGridCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.LocalizationCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.LoyaltyVipBuyCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.MadMoneyCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.MarketPlaceCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.MarketPlaceOwnItemsCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.NewPetsCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.PetPreviewCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.PetsCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.ProductViewCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.PurchaseCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.RecyclerCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.RecyclerPrizesCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.RedeemItemCodeCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.RoomAdsCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.RoomPreviewCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.SimplePriceCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.SingleViewCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.SoldLtdItemsCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.SongDiskProductViewCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.SpacesNewCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.SpecialInfoWidget;
   import com.sulake.habbo.catalog.viewer.widgets.SpinnerCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.TextInputCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.TotalPriceWidget;
   import com.sulake.habbo.catalog.viewer.widgets.TraxPreviewCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.TrophyCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.UniqueLimitedItemWidget;
   import com.sulake.habbo.catalog.viewer.widgets.UserBadgeSelectorCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.VipBuyCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.WarningCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets._SafeCls_6184;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.ProductOfferUpdatedEvent;
   import flash.events.Event;
   
   public class CatalogPage implements _SafeCls_6075
   {
      
      protected static const LAYOUT_MAGIC_PREFIX:String = "layout_";
      
      public static const MODE_NORMAL:int = 0;
      
      public static const MODE_SEARCH:int = 1;
      
      protected var _layout:XML;
      
      protected var _window:_SafeCls_5986;
      
      private var _SafeStr_8439:_SafeCls_6097;
      
      private var _SafeStr_2521:int;
      
      private var _SafeStr_2547:String;
      
      private var _offers:Vector.<_SafeCls_5979>;
      
      private var _localization:_SafeCls_6060;
      
      private var _SafeStr_6557:Array = [];
      
      private var _widgetEvents:EventDispatcherWrapper;
      
      private var _catalog:HabboCatalog;
      
      private var _SafeStr_10125:int;
      
      private var _SafeStr_8630:ItemGridCatalogWidget;
      
      private var _SafeStr_2717:Boolean;
      
      private var _SafeStr_3705:int;
      
      public function CatalogPage(param1:_SafeCls_6097, param2:int, param3:String, param4:_SafeCls_6060, param5:Vector.<_SafeCls_5979>, param6:HabboCatalog, param7:Boolean, param8:int = -1)
      {
         super();
         _SafeStr_8439 = param1;
         _SafeStr_2521 = param2;
         _SafeStr_2547 = param3;
         _localization = param4;
         _offers = param5;
         _catalog = param6;
         for each(var _loc9_ in param5)
         {
            _loc9_.page = this;
         }
         _widgetEvents = new EventDispatcherWrapper();
         _SafeStr_6557 = [];
         _SafeStr_2717 = param7;
         if(param8 == -1)
         {
            _SafeStr_3705 = 0;
         }
         else
         {
            _SafeStr_3705 = param8;
         }
         init();
      }
      
      public function get window() : _SafeCls_5986
      {
         return _window;
      }
      
      public function get viewer() : _SafeCls_6097
      {
         return _SafeStr_8439;
      }
      
      public function get pageId() : int
      {
         return _SafeStr_3705 == 1 ? -12345678 : _SafeStr_2521;
      }
      
      public function get layoutCode() : String
      {
         return _SafeStr_2547;
      }
      
      public function get offers() : Vector.<_SafeCls_5979>
      {
         return _offers;
      }
      
      public function get localization() : _SafeCls_6060
      {
         return _localization;
      }
      
      public function get links() : Array
      {
         return _localization.getLinks(_SafeStr_2547);
      }
      
      public function get hasLinks() : Boolean
      {
         return _localization.hasLinks(_SafeStr_2547);
      }
      
      public function get acceptSeasonCurrencyAsCredits() : Boolean
      {
         return _SafeStr_2717;
      }
      
      public function get allowDragging() : Boolean
      {
         return _SafeStr_2547 != "sold_ltd_items";
      }
      
      public function set searchPageId(param1:int) : void
      {
         _SafeStr_10125 = param1;
      }
      
      public function get mode() : int
      {
         return _SafeStr_3705;
      }
      
      public function get isBuilderPage() : Boolean
      {
         return _catalog.catalogType == "BUILDERS_CLUB";
      }
      
      public function selectOffer(param1:int) : void
      {
         var _loc3_:_SafeCls_6141 = null;
         var _loc4_:ITextFieldWindow = null;
         if(_SafeStr_8630 != null && param1 > -1)
         {
            _SafeCls_48.log("selecting offer " + param1);
            for each(var _loc2_ in _offers)
            {
               if(_loc2_.offerId == param1)
               {
                  _loc3_ = _loc2_.gridItem;
                  _SafeStr_8630.select(_loc3_,true);
               }
            }
         }
         if(_window && _window.findChildByName("trophyWidget") != null)
         {
            _loc4_ = _window.findChildByName("input_text") as ITextFieldWindow;
            _loc4_.focus();
            _loc4_.activate();
         }
      }
      
      public function dispose() : void
      {
         for each(var _loc2_ in _SafeStr_6557)
         {
            _loc2_.dispose();
         }
         _SafeStr_6557 = null;
         _localization.dispose();
         for each(var _loc1_ in _offers)
         {
            _loc1_.dispose();
         }
         _offers = new Vector.<_SafeCls_5979>(0);
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
         if(_widgetEvents != null)
         {
            _widgetEvents.dispose();
            _widgetEvents = null;
         }
         _SafeStr_8439 = null;
         _layout = null;
         _SafeStr_2521 = 0;
         _SafeStr_2547 = "";
         _SafeStr_2717 = false;
      }
      
      public function init() : void
      {
         if(createWindow(layoutCode))
         {
            createWidgets();
         }
      }
      
      public function closed() : void
      {
         if(_SafeStr_6557 != null)
         {
            for each(var _loc1_ in _SafeStr_6557)
            {
               _loc1_.closed();
            }
         }
      }
      
      protected function createWindow(param1:String) : Boolean
      {
         if(param1 == "frontpage4")
         {
            param1 = "frontpage_featured";
         }
         var _loc2_:String = "layout_" + param1;
         if(_SafeStr_8439.viewerTags.indexOf("UBUNTU") > -1)
         {
            if(!viewer.catalog.assets.hasAsset(_loc2_))
            {
               _loc2_ = "old_" + _loc2_;
            }
         }
         else
         {
            _loc2_ = "old_" + _loc2_;
         }
         var _loc3_:XmlAsset = viewer.catalog.assets.getAssetByName(_loc2_) as XmlAsset;
         if(_loc3_ == null)
         {
            _SafeCls_48.log("Could not find asset for layout " + _loc2_);
            return false;
         }
         _layout = _loc3_.content as XML;
         _window = viewer.catalog.windowManager.buildFromXML(_layout) as _SafeCls_5986;
         if(_window == null)
         {
            _SafeCls_48.log("Could not create layout " + param1);
            return false;
         }
         return true;
      }
      
      private function localize() : void
      {
      }
      
      private function createWidgets() : void
      {
         createWidgetsRecursion(_window);
         initializeWidgets();
      }
      
      private function createWidgetsRecursion(param1:_SafeCls_5986) : void
      {
         var _loc2_:int = 0;
         var _loc3_:_SafeCls_5986 = null;
         if(param1 != null)
         {
            _loc2_ = 0;
            while(_loc2_ < param1.numChildren)
            {
               _loc3_ = param1.getChildAt(_loc2_) as _SafeCls_5986;
               if(_loc3_ != null)
               {
                  createWidget(_loc3_);
                  createWidgetsRecursion(_loc3_);
               }
               _loc2_++;
            }
         }
      }
      
      private function createWidget(param1:_SafeCls_5986) : void
      {
         if(param1 == null)
         {
            return;
         }
         switch(param1.name)
         {
            case "itemGridWidget":
               if(_SafeStr_8630 == null)
               {
                  _SafeStr_8630 = new ItemGridCatalogWidget(param1,_catalog.sessionDataManager,_catalog.catalogType);
                  _SafeStr_6557.push(_SafeStr_8630);
               }
               break;
            case "productViewWidget":
               _SafeStr_6557.push(new ProductViewCatalogWidget(param1,_catalog));
               break;
            case "songDiskProductViewWidget":
               _SafeStr_6557.push(new SongDiskProductViewCatalogWidget(param1,_catalog));
               break;
            case "singleViewWidget":
               _SafeStr_6557.push(new SingleViewCatalogWidget(param1,_catalog));
               break;
            case "purchaseWidget":
               _SafeStr_6557.push(new PurchaseCatalogWidget(param1,_catalog));
               break;
            case "colourGridWidget":
               _SafeStr_6557.push(new ColourGridCatalogWidget(param1));
               break;
            case "traxPreviewWidget":
               _SafeStr_6557.push(new TraxPreviewCatalogWidget(param1,_catalog.soundManager));
               break;
            case "redeemItemCodeWidget":
               _SafeStr_6557.push(new RedeemItemCodeCatalogWidget(param1));
               break;
            case "spacesNewWidget":
               _SafeStr_6557.push(new SpacesNewCatalogWidget(param1,_catalog.sessionDataManager,_catalog.catalogType));
               break;
            case "roomPreviewWidget":
               _SafeStr_6557.push(new RoomPreviewCatalogWidget(param1));
               break;
            case "trophyWidget":
               _SafeStr_6557.push(new TrophyCatalogWidget(param1,_catalog));
               break;
            case "addOnBadgeViewWidget":
               _SafeStr_6557.push(new AddOnBadgeViewCatalogWidget(param1));
               break;
            case "petsWidget":
               _SafeStr_6557.push(new PetsCatalogWidget(param1,_catalog));
               break;
            case "newPetsWidget":
               _SafeStr_6557.push(new NewPetsCatalogWidget(param1,_catalog));
               break;
            case "roomAdsCatalogWidget":
               _SafeStr_6557.push(new RoomAdsCatalogWidget(param1,_catalog));
               break;
            case "textInputWidget":
               _SafeStr_6557.push(new TextInputCatalogWidget(param1));
               break;
            case "specialInfoWidget":
               _SafeStr_6557.push(new SpecialInfoWidget(param1));
               break;
            case "recyclerWidget":
               _SafeStr_6557.push(new RecyclerCatalogWidget(param1));
               break;
            case "recyclerPrizesWidget":
               _SafeStr_6557.push(new RecyclerPrizesCatalogWidget(param1));
               break;
            case "marketPlaceWidget":
               _SafeStr_6557.push(new MarketPlaceCatalogWidget(param1));
               break;
            case "marketPlaceOwnItemsWidget":
               _SafeStr_6557.push(new MarketPlaceOwnItemsCatalogWidget(param1));
               break;
            case "clubGiftWidget":
               _SafeStr_6557.push(new ClubGiftWidget(param1,_catalog.getClubGiftController(),_catalog));
               break;
            case "clubBuyWidget":
               _SafeStr_6557.push(new ClubBuyCatalogWidget(param1));
               break;
            case "vipBuyWidget":
               _SafeStr_6557.push(new VipBuyCatalogWidget(param1,_catalog));
               break;
            case "loyaltyVipBuyWidget":
               _SafeStr_6557.push(new LoyaltyVipBuyCatalogWidget(param1,_catalog));
               break;
            case "vipGiftWidget":
               _SafeStr_6557.push(new VipBuyCatalogWidget(param1,_catalog,true));
               break;
            case "activityPointDisplayWidget":
               _SafeStr_6557.push(new ActivityPointDisplayCatalogWidget(param1));
               break;
            case "madMoneyWidget":
               _SafeStr_6557.push(new MadMoneyCatalogWidget(param1));
               break;
            case "buyGuildWidget":
               _SafeStr_6557.push(new BuyGuildWidget(param1));
               break;
            case "guildBadgeViewWidget":
               _SafeStr_6557.push(new GuildBadgeViewCatalogWidget(param1,_catalog.getGroupMembershipsController()));
               break;
            case "guildSelectorWidget":
               _SafeStr_6557.push(new GuildSelectorCatalogWidget(param1,_catalog.getGroupMembershipsController()));
               break;
            case "guildForumSelectorWidget":
               _SafeStr_6557.push(new GuildForumSelectorCatalogWidget(param1,_catalog.getGroupMembershipsController()));
               break;
            case "petPreviewWidget":
               _SafeStr_6557.push(new PetPreviewCatalogWidget(param1,_catalog));
               break;
            case "spinnerWidget":
               _SafeStr_6557.push(new SpinnerCatalogWidget(param1,_catalog));
               break;
            case "bundlePurchaseExtraInfoWidget":
               _SafeStr_6557.push(new BundlePurchaseExtraInfoWidget(param1,_catalog));
               break;
            case "totalPriceWidget":
               _SafeStr_6557.push(new TotalPriceWidget(param1,_catalog));
               break;
            case "limitedItemWidget":
               _SafeStr_6557.push(new UniqueLimitedItemWidget(param1,_catalog));
               break;
            case "soldLtdItemsWidget":
               _SafeStr_6557.push(new SoldLtdItemsCatalogWidget(param1,_catalog));
               break;
            case "userBadgeSelectorWidget":
               _SafeStr_6557.push(new UserBadgeSelectorCatalogWidget(param1,_catalog));
               break;
            case "bundleGridScrollWidget":
               _SafeStr_6557.push(new BundleGridViewCatalogWidget(param1));
               break;
            case "simplePriceWidget":
               _SafeStr_6557.push(new SimplePriceCatalogWidget(param1,_catalog));
               break;
            case "builderWidget":
               _SafeStr_6557.push(new BuilderCatalogWidget(param1,_catalog));
               break;
            case "builderSubscriptionWidget":
               _SafeStr_6557.push(new BuilderSubscriptionCatalogWidget(param1,_catalog));
               break;
            case "builderAddonsWidget":
               _SafeStr_6557.push(new BuilderAddonsCatalogWidget(param1,_catalog));
               break;
            case "builderLoyaltyWidget":
               _SafeStr_6557.push(new BuilderLoyaltyCatalogWidget(param1,_catalog));
               break;
            case "warningWidget":
               _SafeStr_6557.push(new WarningCatalogWidget(param1));
               break;
            case "firstProductAutoSelectorWidget":
               _SafeStr_6557.push(new FirstProductSelectorCatalogWidget(param1));
               break;
            case "featuredItemsWidget":
               _SafeStr_6557.push(new FeaturedItemsCatalogWidget(param1,_catalog));
         }
      }
      
      private function initializeWidgets() : void
      {
         var _loc3_:* = null;
         var _loc6_:ColourGridCatalogWidget = null;
         var _loc7_:ItemGridCatalogWidget = null;
         var _loc1_:_SafeCls_5986 = null;
         var _loc4_:int = 0;
         var _loc5_:_SafeCls_5986 = null;
         var _loc2_:Array = [];
         if(_SafeStr_2547 == "default_3x3_color_grouping")
         {
            _loc1_ = _window.findChildByName("itemGridWidget") as _SafeCls_5986;
            _loc4_ = 3;
            _loc1_.height = 64 - _loc4_;
            _loc5_ = _window.findChildByName("colourGridWidget") as _SafeCls_5986;
            _loc5_.visible = true;
            _loc5_.width = 360;
            _loc5_.x = _loc1_.x;
            _loc5_.y = _loc1_.y + _loc1_.height + _loc4_;
            _loc5_.height = 91;
            _loc6_ = new ColourGridCatalogWidget(_loc5_);
            _SafeStr_6557.push(_loc6_);
         }
         for each(_loc3_ in _SafeStr_6557)
         {
            _loc3_.page = this;
            if(_loc3_ is ItemGridCatalogWidget)
            {
               _loc7_ = _loc3_ as ItemGridCatalogWidget;
            }
            _loc3_.events = _widgetEvents;
            if(!_loc3_.init())
            {
               _loc2_.push(_loc3_);
            }
         }
         removeWidgets(_loc2_);
         initializeLocalizations();
         _widgetEvents.dispatchEvent(new CatalogWidgetEvent("WIDGETS_INITIALIZED"));
      }
      
      private function initializeLocalizations() : void
      {
         var _loc1_:_SafeCls_6184 = new LocalizationCatalogWidget(_window,_catalog);
         _SafeStr_6557.push(_loc1_);
         _loc1_.page = this;
         _loc1_.events = _widgetEvents;
         _loc1_.init();
      }
      
      private function removeWidgets(param1:Array) : void
      {
         var _loc3_:* = null;
         var _loc2_:* = null;
         var _loc4_:int = 0;
         if(param1 == null || param1.length == 0)
         {
            return;
         }
         for each(_loc3_ in _SafeStr_6557)
         {
            if(_loc3_.window != null)
            {
               for each(_loc2_ in param1)
               {
                  if(_loc2_.window != null)
                  {
                     if(_loc2_.window.getChildIndex(_loc3_.window) >= 0)
                     {
                        if(param1.indexOf(_loc3_) < 0)
                        {
                           param1.push(_loc3_);
                        }
                        break;
                     }
                  }
               }
            }
         }
         for each(_loc2_ in param1)
         {
            if(_loc2_.window != null)
            {
               _window.removeChild(_loc2_.window);
               _loc2_.window.dispose();
            }
            _loc4_ = int(_SafeStr_6557.indexOf(_loc2_));
            if(_loc4_ >= 0)
            {
               _SafeStr_6557.splice(_loc4_,1);
            }
            _loc2_.dispose();
         }
      }
      
      public function dispatchWidgetEvent(param1:Event) : Boolean
      {
         if(_widgetEvents != null)
         {
            return _widgetEvents.dispatchEvent(param1);
         }
         return false;
      }
      
      public function replaceOffers(param1:Vector.<_SafeCls_5979>, param2:Boolean = false) : void
      {
         if(param2)
         {
            for each(var _loc3_ in _offers)
            {
               _loc3_.dispose();
            }
         }
         _offers = param1;
      }
      
      public function updateLimitedItemsLeft(param1:int, param2:int) : void
      {
         for each(var _loc3_ in _offers)
         {
            if(_loc3_.offerId == param1)
            {
               _loc3_.product.uniqueLimitedItemsLeft = param2;
               _widgetEvents.dispatchEvent(new ProductOfferUpdatedEvent(_loc3_));
               return;
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_5979 = "_-s1F"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6060 = "_-m0"
 * @identifier _SafeCls_6075 = "_-K1x"
 * @identifier _SafeCls_6097 = "_-as"
 * @identifier _SafeCls_6141 = "_-z1f"
 * @identifier _SafeCls_6184 = "_-HU"
 * @identifier _SafeStr_2521 = "_-72p"
 * @identifier _SafeStr_2547 = "_-46"
 * @identifier _SafeStr_2717 = "_-11e"
 * @identifier _SafeStr_3705 = "_-T2"
 * @identifier _SafeStr_6557 = "_-hV"
 * @identifier _SafeStr_8439 = "_-k19"
 * @identifier _SafeStr_8630 = "_-JA"
 * @identifier _SafeStr_10125 = "_-T1Q"
 */
