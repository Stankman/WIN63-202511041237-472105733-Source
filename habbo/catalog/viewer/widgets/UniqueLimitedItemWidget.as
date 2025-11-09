package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_5979;
   import com.sulake.habbo.catalog.viewer._SafeCls_6006;
   import com.sulake.habbo.catalog.viewer.widgets.events.ProductOfferUpdatedEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.SelectProductEvent;
   import com.sulake.habbo.window.utils.ILimitedItemOverlay;
   import com.sulake.habbo.window.widgets.ILimitedItemSupplyLeftOverlayWidget;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class UniqueLimitedItemWidget extends CatalogWidget implements _SafeCls_6184
   {
      
      private static const SUPPLY_REFRESH_PERIOD_MS:int = 20000;
      
      private var _catalog:HabboCatalog;
      
      private var _overlay:ILimitedItemOverlay;
      
      private var _SafeStr_7964:_SafeCls_5979;
      
      private var _SafeStr_7529:Timer;
      
      private var _overlayWidget:ILimitedItemSupplyLeftOverlayWidget;
      
      public function UniqueLimitedItemWidget(param1:_SafeCls_5986, param2:HabboCatalog)
      {
         super(param1);
         _catalog = param2;
      }
      
      override public function dispose() : void
      {
         if(!disposed)
         {
            if(_SafeStr_7529 != null)
            {
               _SafeStr_7529.stop();
               _SafeStr_7529.removeEventListener("timer",onSupplyLeftTimer);
               _SafeStr_7529 = null;
            }
            window.visible = false;
            _catalog = null;
            _SafeStr_7964 = null;
            if(_overlay)
            {
               _overlay.dispose();
               _overlay = null;
            }
            events.removeEventListener("SELECT_PRODUCT",onSelectProduct);
            events.removeEventListener("CWE_PRODUCT_OFFER_UPDATED",onOfferUpdated);
            super.dispose();
         }
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         var _loc1_:_SafeCls_6062 = _SafeCls_6062(_window.findChildByName("unique_item_overlay_container"));
         _overlayWidget = ILimitedItemSupplyLeftOverlayWidget(_loc1_.widget);
         window.visible = false;
         events.addEventListener("SELECT_PRODUCT",onSelectProduct);
         events.addEventListener("CWE_PRODUCT_OFFER_UPDATED",onOfferUpdated);
         _SafeStr_7529 = new Timer(20000);
         _SafeStr_7529.addEventListener("timer",onSupplyLeftTimer);
         return true;
      }
      
      private function onSelectProduct(param1:SelectProductEvent) : void
      {
         if(param1 == null)
         {
            return;
         }
         _SafeStr_7964 = param1.offer;
         update(param1.offer,true);
      }
      
      private function onOfferUpdated(param1:ProductOfferUpdatedEvent) : void
      {
         _SafeStr_7964 = param1.offer;
         update(param1.offer);
      }
      
      private function update(param1:_SafeCls_5979, param2:Boolean = false) : void
      {
         var _loc3_:_SafeCls_6006 = null;
         if(param1.pricingModel == "pricing_model_single" && param1.product.isUniqueLimitedItem)
         {
            _loc3_ = param1.product;
            _overlayWidget.supplyLeft = _loc3_.uniqueLimitedItemsLeft;
            _overlayWidget.seriesSize = _loc3_.uniqueLimitedItemSeriesSize;
            window.visible = true;
            if(param2)
            {
               _catalog.sendGetProductOffer(param1.offerId);
            }
            _SafeStr_7529.start();
         }
         else
         {
            window.visible = false;
            _SafeStr_7529.stop();
         }
      }
      
      private function onSupplyLeftTimer(param1:TimerEvent) : void
      {
         if(_window.visible && _SafeStr_7964 != null)
         {
            update(_SafeStr_7964,true);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5979 = "_-s1F"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6006 = "_-Gs"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6184 = "_-HU"
 * @identifier _SafeStr_7529 = "_-VA"
 * @identifier _SafeStr_7964 = "_-kU"
 */
