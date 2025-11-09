package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog.viewer.widgets.bundlepurchaseinfodisplay.ExtraInfoItemData;
   import com.sulake.habbo.catalog.viewer.widgets.bundlepurchaseinfodisplay.ExtraInfoViewManager;
   import com.sulake.habbo.catalog.viewer.widgets.bundlepurchaseinfodisplay.UpdateableExtraInfoListItem;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetBundleDisplayExtraInfoEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetSpinnerEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class BundlePurchaseExtraInfoWidget extends CatalogWidget implements _SafeCls_6184
   {
      
      private static const PROMO_ITEM_DROP_DELAY_MS:uint = 4000;
      
      private var _catalog:HabboCatalog;
      
      private var _SafeStr_7027:ExtraInfoViewManager;
      
      private var _SafeStr_8654:int = 1;
      
      private var _SafeStr_8939:int;
      
      private var _SafeStr_8606:int;
      
      private var _SafeStr_9602:int;
      
      private var _SafeStr_10109:String;
      
      private var _SafeStr_7336:int = -1;
      
      private var _SafeStr_7279:int = -1;
      
      private var _SafeStr_7971:int = -1;
      
      private var _SafeStr_8861:Boolean = false;
      
      private var _SafeStr_7969:Timer;
      
      public function BundlePurchaseExtraInfoWidget(param1:_SafeCls_5986, param2:HabboCatalog)
      {
         super(param1);
         _catalog = param2;
      }
      
      override public function dispose() : void
      {
         if(!disposed)
         {
            _SafeStr_7027.dispose();
            _SafeStr_7027 = null;
            _catalog = null;
            _SafeStr_7969.stop();
            _SafeStr_7969.removeEventListener("timerComplete",onPromoItemDropDownTimerEvent);
            _SafeStr_7969 = null;
            events.removeEventListener("CWPPEIE_RESET",onResetEvent);
            events.removeEventListener("CWPPEIE_HIDE",onHideEvent);
            events.removeEventListener("CWSE_VALUE_CHANGED",onSpinnerEvent);
            events.removeEventListener("CWPPEIE_ITEM_CLICKED",onExtraInfoItemClickedEvent);
            super.dispose();
         }
      }
      
      override public function init() : Boolean
      {
         if(!_catalog.multiplePurchaseEnabled)
         {
            return true;
         }
         _SafeStr_7027 = new ExtraInfoViewManager(this,_catalog);
         events.addEventListener("CWPPEIE_RESET",onResetEvent);
         events.addEventListener("CWPPEIE_HIDE",onHideEvent);
         events.addEventListener("CWSE_VALUE_CHANGED",onSpinnerEvent);
         events.addEventListener("CWPPEIE_ITEM_CLICKED",onExtraInfoItemClickedEvent);
         _SafeStr_7969 = new Timer(4000,1);
         _SafeStr_7969.addEventListener("timerComplete",onPromoItemDropDownTimerEvent);
         return true;
      }
      
      private function createPromoItem() : void
      {
         var _loc1_:ExtraInfoItemData = new ExtraInfoItemData(0);
         _loc1_.quantity = _SafeStr_8654;
         _SafeStr_7336 = _SafeStr_7027.addItem(_loc1_);
      }
      
      private function updatePromoItem(param1:int) : void
      {
         var _loc3_:UpdateableExtraInfoListItem = null;
         var _loc2_:ExtraInfoItemData = null;
         if(_SafeStr_7336 != -1)
         {
            _loc3_ = UpdateableExtraInfoListItem(_SafeStr_7027.getItem(_SafeStr_7336));
            _loc2_ = _loc3_.data;
            _loc2_.quantity = param1;
            _loc3_.update(_loc2_);
         }
      }
      
      private function removePromoItem() : void
      {
         if(_SafeStr_7336 != -1)
         {
            _SafeStr_7027.removeItem(_SafeStr_7336);
            _SafeStr_7336 = -1;
         }
      }
      
      private function createDiscountValueItem() : void
      {
         var _loc1_:ExtraInfoItemData = new ExtraInfoItemData(2);
         _loc1_.quantity = _SafeStr_8654;
         _loc1_.priceActivityPoints = _SafeStr_8606;
         _loc1_.activityPointType = _SafeStr_9602;
         _loc1_.priceCredits = _SafeStr_8939;
         _SafeStr_7279 = _SafeStr_7027.addItem(_loc1_);
         _catalog.utils.discountShownEventTrack();
      }
      
      private function updateDiscountValueItem(param1:int) : void
      {
         var _loc2_:UpdateableExtraInfoListItem = null;
         var _loc3_:ExtraInfoItemData = null;
         if(_SafeStr_7279 != -1)
         {
            _loc2_ = UpdateableExtraInfoListItem(_SafeStr_7027.getItem(_SafeStr_7279));
            _loc3_ = _loc2_.data;
            _loc3_.quantity = param1;
            _loc3_.discountPriceCredits = _catalog.utils.calculateBundlePrice(true,_SafeStr_8939,param1);
            _loc3_.discountPriceActivityPoints = _catalog.utils.calculateBundlePrice(true,_SafeStr_8606,param1);
            _loc2_.update(_loc3_);
         }
      }
      
      private function removeDiscountValueItem() : void
      {
         if(_SafeStr_7279 != -1)
         {
            _SafeStr_7027.removeItem(_SafeStr_7279);
            _SafeStr_7279 = -1;
         }
      }
      
      private function createBundleInfoItem() : void
      {
         var _loc1_:ExtraInfoItemData = new ExtraInfoItemData(1);
         _SafeStr_7971 = _SafeStr_7027.addItem(_loc1_);
         _catalog.utils.bundlesInfoShownEventTrack();
      }
      
      private function removeBundleInfoItem() : void
      {
         if(_SafeStr_7971 != -1)
         {
            _SafeStr_7027.removeItem(_SafeStr_7971);
            _SafeStr_7971 = -1;
         }
      }
      
      private function onResetEvent(param1:CatalogWidgetBundleDisplayExtraInfoEvent) : void
      {
         if(disposed)
         {
            return;
         }
         window.visible = true;
         _SafeStr_8939 = param1.data.priceCredits;
         _SafeStr_8606 = param1.data.priceActivityPoints;
         _SafeStr_9602 = param1.data.activityPointType;
         _SafeStr_10109 = param1.data.badgeCode;
         _SafeStr_7027.clear();
         _SafeStr_7279 = -1;
         _SafeStr_7336 = -1;
         _SafeStr_7969.start();
      }
      
      private function onSpinnerEvent(param1:CatalogWidgetSpinnerEvent) : void
      {
         if(disposed)
         {
            return;
         }
         if(!_catalog.bundleDiscountEnabled)
         {
            return;
         }
         if(param1.type == "CWSE_VALUE_CHANGED")
         {
            if(param1.value != _SafeStr_8654)
            {
               if(param1.value >= _catalog.bundleDiscountRuleset.bundleSize && _SafeStr_7279 == -1)
               {
                  createDiscountValueItem();
               }
               else if(param1.value < _catalog.bundleDiscountRuleset.bundleSize)
               {
                  removeDiscountValueItem();
               }
               updatePromoItem(param1.value);
               updateDiscountValueItem(param1.value);
               _SafeStr_8654 = param1.value;
               removeBundleInfoItem();
               if(_SafeStr_8654 >= _catalog.utils.bundleDiscountHighestFlatPriceStep)
               {
                  removePromoItem();
                  _SafeStr_8861 = true;
               }
               else if(_SafeStr_8861)
               {
                  createPromoItem();
                  _SafeStr_8861 = false;
               }
               _catalog.utils.spinnerValueChangedEventTrack();
            }
         }
      }
      
      private function onHideEvent(param1:CatalogWidgetBundleDisplayExtraInfoEvent) : void
      {
         window.visible = false;
      }
      
      private function onExtraInfoItemClickedEvent(param1:CatalogWidgetBundleDisplayExtraInfoEvent) : void
      {
         switch(param1.id)
         {
            case _SafeStr_7336:
               if(_SafeStr_7971 == -1)
               {
                  createBundleInfoItem();
               }
               break;
            case _SafeStr_7971:
               removeBundleInfoItem();
         }
      }
      
      private function onPromoItemDropDownTimerEvent(param1:TimerEvent) : void
      {
         createPromoItem();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6184 = "_-HU"
 * @identifier _SafeStr_7027 = "_-d1x"
 * @identifier _SafeStr_7279 = "_-c19"
 * @identifier _SafeStr_7336 = "_-mo"
 * @identifier _SafeStr_7969 = "_-X1z"
 * @identifier _SafeStr_7971 = "_-M1N"
 * @identifier _SafeStr_8606 = "_-zK"
 * @identifier _SafeStr_8654 = "_-H2d"
 * @identifier _SafeStr_8861 = "_-B2V"
 * @identifier _SafeStr_8939 = "_-F1p"
 * @identifier _SafeStr_9602 = "_-H2b"
 * @identifier _SafeStr_10109 = "_-gR"
 */
