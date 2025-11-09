package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog.navigation._SafeCls_6031;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetToggleEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.SelectProductEvent;
   
   public class SoldLtdItemsCatalogWidget extends CatalogWidget implements _SafeCls_6184
   {
      
      private var _catalog:HabboCatalog;
      
      public function SoldLtdItemsCatalogWidget(param1:_SafeCls_5986, param2:HabboCatalog)
      {
         super(param1);
         _catalog = param2;
      }
      
      override public function dispose() : void
      {
         if(!disposed)
         {
            events.removeEventListener("SELECT_PRODUCT",onPreviewProduct);
            super.dispose();
         }
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         attachWidgetView("soldLtdItemsWidget");
         window.visible = false;
         events.addEventListener("SELECT_PRODUCT",onPreviewProduct);
         return true;
      }
      
      private function onPreviewProduct(param1:SelectProductEvent) : void
      {
         if(param1 == null || param1.offer == null || param1.offer.product == null)
         {
            return;
         }
         if(page.mode == 1)
         {
            var _loc3_:Vector.<_SafeCls_6031> = _catalog.currentCatalogNavigator.getNodesByOfferId(param1.offer.offerId);
            _loc3_ = new Vector.<_SafeCls_6031>(0);
            for each(var _loc2_ in undefined)
            {
               if(_loc2_.pageName.indexOf("limited_sold") > -1)
               {
                  window.visible = true;
                  events.dispatchEvent(new CatalogWidgetToggleEvent("purchaseWidget",false));
                  return;
               }
            }
         }
         if(page.layoutCode == "sold_ltd_items")
         {
            window.visible = true;
            events.dispatchEvent(new CatalogWidgetToggleEvent("purchaseWidget",false));
            return;
         }
         if(param1.offer.product.isUniqueLimitedItem && param1.offer.product.uniqueLimitedItemsLeft == 0)
         {
            window.visible = true;
            events.dispatchEvent(new CatalogWidgetToggleEvent("purchaseWidget",false));
         }
         else
         {
            window.visible = false;
            events.dispatchEvent(new CatalogWidgetToggleEvent("purchaseWidget",true));
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6031 = "_-Cr"
 * @identifier _SafeCls_6184 = "_-HU"
 */
