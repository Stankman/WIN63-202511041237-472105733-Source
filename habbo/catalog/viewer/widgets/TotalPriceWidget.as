package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog.purse._SafeCls_6093;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetSpinnerEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.SelectProductEvent;
   import flash.events.Event;
   
   public class TotalPriceWidget extends CatalogWidget implements _SafeCls_6184
   {
      
      private static const ELEMENT_TOTAL_PRICE_CONTAINER:String = "totalprice_container";
      
      private static const ELEMENT_PLUS:String = "plus";
      
      private static const _SafeStr_10771:String = "amount_text_left";
      
      private static const ELEMENT_AMOUNT_TEXT_RIGHT:String = "amount_text_right";
      
      private static const _SafeStr_10418:String = "total_left";
      
      private static const ELEMENT_TOTAL_RIGHT:String = "total_right";
      
      private static const _SafeStr_10742:String = "currency_indicator_bitmap_left";
      
      private static const ELEMENT_CURRENCY_INDICATOR_BITMAP_RIGHT:String = "currency_indicator_bitmap_right";
      
      private var _catalog:HabboCatalog;
      
      private var _SafeStr_8939:int;
      
      private var _SafeStr_8606:int;
      
      private var _SafeStr_7866:int;
      
      private var _SafeStr_9602:int;
      
      private var _SafeStr_7758:_SafeCls_5959;
      
      private var _SafeStr_7747:_SafeCls_5959;
      
      private var _SafeStr_6926:_SafeCls_5986;
      
      private var _SafeStr_6763:_SafeCls_5986;
      
      private var _SafeStr_7483:int = 1;
      
      public function TotalPriceWidget(param1:_SafeCls_5986, param2:HabboCatalog)
      {
         super(param1);
         _catalog = param2;
      }
      
      override public function dispose() : void
      {
         if(!disposed)
         {
            _catalog = null;
            events.removeEventListener("CWSE_VALUE_CHANGED",onSpinnerValueChangedEvent);
            events.removeEventListener("SELECT_PRODUCT",onSelectProductEvent);
            clear();
         }
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         attachWidgetView("totalPriceWidget");
         window.visible = false;
         if(!_catalog.multiplePurchaseEnabled)
         {
            return true;
         }
         events.addEventListener("CWSE_VALUE_CHANGED",onSpinnerValueChangedEvent);
         events.addEventListener("SELECT_PRODUCT",onSelectProductEvent);
         events.dispatchEvent(new Event("TOTAL_PRICE_WIDGET_INITIALIZED"));
         return true;
      }
      
      private function onSpinnerValueChangedEvent(param1:CatalogWidgetSpinnerEvent) : void
      {
         _SafeStr_7483 = param1.value;
         updateCurrencyIndicators();
      }
      
      private function onSelectProductEvent(param1:SelectProductEvent) : void
      {
         window.visible = param1.offer.bundlePurchaseAllowed;
         _SafeStr_8939 = param1.offer.priceInCredits;
         _SafeStr_8606 = param1.offer.priceInActivityPoints;
         _SafeStr_7866 = param1.offer.priceInSilver;
         _SafeStr_9602 = param1.offer.activityPointType;
         _SafeStr_7483 = 1;
         clear();
         createCurrencyIndicators();
         updateCurrencyIndicators();
      }
      
      private function clear() : void
      {
         _SafeStr_7758 = null;
         _SafeStr_7747 = null;
         _SafeStr_6926 = null;
         _SafeStr_6763 = null;
         _window.findChildByName("plus").visible = false;
         _window.findChildByName("amount_text_left").visible = false;
         if(_window.findChildByName("total_left"))
         {
            _window.findChildByName("total_left").visible = false;
         }
         if(_window.findChildByName("total_right"))
         {
            _window.findChildByName("total_right").visible = false;
         }
         _window.findChildByName("currency_indicator_bitmap_left").visible = false;
      }
      
      private function updateCurrencyIndicators() : void
      {
         var _loc4_:_SafeCls_5959 = null;
         var _loc8_:_SafeCls_5959 = null;
         _loc8_ = null;
         var _loc3_:int = _SafeStr_7483 * _SafeStr_8939;
         var _loc7_:int = _SafeStr_7483 * _SafeStr_8606;
         var _loc6_:int = _SafeStr_7483 * _SafeStr_7866;
         var _loc1_:* = _loc3_;
         var _loc2_:* = _loc7_;
         var _loc5_:* = _loc6_;
         if(_catalog.bundleDiscountEnabled)
         {
            _loc1_ = _catalog.utils.calculateBundlePrice(true,_SafeStr_8939,_SafeStr_7483);
            _loc2_ = _catalog.utils.calculateBundlePrice(true,_SafeStr_8606,_SafeStr_7483);
            _loc5_ = _catalog.utils.calculateBundlePrice(true,_SafeStr_7866,_SafeStr_7483);
         }
         if(_SafeStr_7758 != null)
         {
            _SafeStr_7758.caption = _catalog.bundleDiscountEnabled ? _loc1_.toString() : _loc3_.toString();
         }
         if(_SafeStr_7747 != null)
         {
            if(_SafeStr_7866 > 0)
            {
               _SafeStr_7747.caption = _catalog.bundleDiscountEnabled ? _loc5_.toString() : _loc6_.toString();
            }
            else
            {
               _SafeStr_7747.caption = _catalog.bundleDiscountEnabled ? _loc2_.toString() : _loc7_.toString();
            }
         }
         if(_SafeStr_6926)
         {
            _SafeStr_6926.visible = _loc3_ != _loc1_;
            _loc4_ = _SafeStr_6926.findChildByName("text");
            _loc4_.caption = _SafeStr_6926.visible ? _loc3_.toString() : "0";
            _SafeStr_6926.findChildByName("strike").width = _loc4_.width;
         }
         if(_SafeStr_6763)
         {
            if(_SafeStr_7866 > 0)
            {
               _SafeStr_6763.visible = _loc6_ != _loc5_;
               _loc8_ = _SafeStr_6763.findChildByName("text");
               _loc8_.caption = _SafeStr_6763.visible ? _loc6_.toString() : "0";
               _SafeStr_6763.findChildByName("strike").width = _loc8_.width;
            }
            else
            {
               _SafeStr_6763.visible = _loc7_ != _loc2_;
               _loc8_ = _SafeStr_6763.findChildByName("text");
               _loc8_.caption = _SafeStr_6763.visible ? _loc7_.toString() : "0";
               _SafeStr_6763.findChildByName("strike").width = _loc8_.width;
            }
         }
      }
      
      private function createCurrencyIndicators() : void
      {
         if(_SafeStr_8939 > 0)
         {
            if(_SafeStr_8606 > 0 || _SafeStr_7866 > 0)
            {
               _SafeStr_7758 = _window.findChildByName("amount_text_left");
               _SafeStr_7758.visible = true;
               _SafeStr_6926 = _window.findChildByName("total_left") as _SafeCls_5986;
               if(_SafeStr_6926)
               {
                  _SafeStr_6926.visible = false;
               }
               var _loc2_:_SafeCls_5959 = _window.findChildByName("currency_indicator_bitmap_left");
               null.visible = true;
               _window.findChildByName("plus").visible = true;
            }
            else
            {
               _SafeStr_7758 = _window.findChildByName("amount_text_right");
               _SafeStr_6926 = _window.findChildByName("total_right") as _SafeCls_5986;
               if(_SafeStr_6926)
               {
                  _SafeStr_6926.visible = false;
               }
               _loc2_ = _window.findChildByName("currency_indicator_bitmap_right");
            }
            if(page.acceptSeasonCurrencyAsCredits)
            {
               null.style = _SafeCls_6093.getIconStyleFor(_catalog.getSeasonalCurrencyActivityPointType(),_catalog,true,true);
               null.width = 53;
            }
            else
            {
               null.style = _SafeCls_6093.getIconStyleFor(-1,_catalog,true);
               null.width = 22;
            }
         }
         if(_SafeStr_8606 > 0)
         {
            _SafeStr_7747 = ITextWindow(_window.findChildByName("amount_text_right"));
            _SafeStr_6763 = _window.findChildByName("total_left") as _SafeCls_5986;
            if(_SafeStr_6763)
            {
               _SafeStr_6763.visible = false;
            }
            var _loc3_:_SafeCls_5959 = _window.findChildByName("currency_indicator_bitmap_right");
            null.style = _SafeCls_6093.getIconStyleFor(_SafeStr_9602,_catalog,true);
         }
         else if(_SafeStr_7866 > 0)
         {
            _SafeStr_7747 = ITextWindow(_window.findChildByName("amount_text_right"));
            _SafeStr_6763 = _window.findChildByName("total_left") as _SafeCls_5986;
            if(_SafeStr_6763)
            {
               _SafeStr_6763.visible = false;
            }
            var _loc1_:_SafeCls_5959 = _window.findChildByName("currency_indicator_bitmap_right");
            null.style = _SafeCls_6093.getIconStyleFor(1000,_catalog,true);
         }
         IItemListWindow(_window.findChildByName("totalprice_container")).arrangeListItems();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6093 = "_-z11"
 * @identifier _SafeCls_6184 = "_-HU"
 * @identifier _SafeStr_6763 = "_-Dz"
 * @identifier _SafeStr_6926 = "_-m1"
 * @identifier _SafeStr_7483 = "_-A17"
 * @identifier _SafeStr_7747 = "_-Vd"
 * @identifier _SafeStr_7758 = "_-k16"
 * @identifier _SafeStr_7866 = "_-E2e"
 * @identifier _SafeStr_8606 = "_-zK"
 * @identifier _SafeStr_8939 = "_-F1p"
 * @identifier _SafeStr_9602 = "_-H2b"
 * @identifier _SafeStr_10418 = "_-ls"
 * @identifier _SafeStr_10742 = "_-G1q"
 * @identifier _SafeStr_10771 = "_-p0"
 */
