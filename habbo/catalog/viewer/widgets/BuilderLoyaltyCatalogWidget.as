package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_5979;
   
   public class BuilderLoyaltyCatalogWidget extends CatalogWidget implements _SafeCls_6184, _SafeCls_47
   {
      
      private var _catalog:HabboCatalog;
      
      public function BuilderLoyaltyCatalogWidget(param1:_SafeCls_5986, param2:HabboCatalog)
      {
         super(param1);
         _catalog = param2;
      }
      
      override public function init() : Boolean
      {
         var _loc3_:_SafeCls_5986 = null;
         if(!super.init())
         {
            return false;
         }
         _window.procedure = windowProcedure;
         var _loc4_:IItemListWindow = _window.findChildByName("loyalty_list") as IItemListWindow;
         var _loc2_:_SafeCls_5959 = _loc4_.removeListItemAt(0);
         var _loc5_:int = 0;
         for each(var _loc1_ in page.offers)
         {
            _loc3_ = _loc2_.clone() as _SafeCls_5986;
            _loc3_.findChildByName("item_header").caption = _loc1_.localizationName;
            _catalog.utils.showPriceInContainer(_loc3_.findChildByName("item_cost_box") as _SafeCls_5986,_loc1_);
            _loc3_.findChildByName("item_buy").id = _loc5_;
            (++_loc4_).addListItem(_loc3_);
         }
         return true;
      }
      
      private function windowProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         if(param2.name == "item_buy")
         {
            _catalog.showPurchaseConfirmation(page.offers[param2.id],page.pageId);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5979 = "_-s1F"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6184 = "_-HU"
 */
