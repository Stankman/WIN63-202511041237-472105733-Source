package com.sulake.habbo.catalog.viewer.widgets
{
   import _SafePkg_168._SafeCls_1990;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.catalog.HabboCatalog;
   
   public class FeaturedItemsCatalogWidget extends CatalogWidget implements _SafeCls_6184
   {
      
      private var _catalog:HabboCatalog;
      
      private var _SafeStr_7730:IItemListWindow;
      
      private var _SafeStr_7641:_SafeCls_5986;
      
      public function FeaturedItemsCatalogWidget(param1:_SafeCls_5986, param2:HabboCatalog)
      {
         super(param1);
         _catalog = param2;
      }
      
      override public function dispose() : void
      {
         if(!disposed)
         {
            _catalog = null;
            _SafeStr_7730.dispose();
            _SafeStr_7730 = null;
            _SafeStr_7641.dispose();
            _SafeStr_7641 = null;
            super.dispose();
         }
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         _SafeStr_7730 = window.findChildByName("itemlist_featured") as IItemListWindow;
         _SafeStr_7641 = _SafeStr_7730.getListItemByName("featured_item_template") as _SafeCls_5986;
         _SafeStr_7730.removeListItems();
         if(_catalog.frontPageItems == null || _catalog.frontPageItems.length == 0)
         {
            return true;
         }
         var _loc1_:_SafeCls_5986 = _window.findChildByName("firstitem") as _SafeCls_5986;
         populateItem(_catalog.frontPageItems[0],_loc1_);
         var _loc2_:int = 1;
         while(0 < Math.min(4,_catalog.frontPageItems.length))
         {
            _SafeStr_7730.addListItem(createItemFromTemplate(_catalog.frontPageItems[0]));
            _loc2_++;
         }
         return true;
      }
      
      private function createItemFromTemplate(param1:_SafeCls_1990) : _SafeCls_5986
      {
         return populateItem(param1,_SafeStr_7641.clone() as _SafeCls_5986);
      }
      
      private function populateItem(param1:_SafeCls_1990, param2:_SafeCls_5986) : _SafeCls_5986
      {
         var _loc3_:String = null;
         var _loc4_:IStaticBitmapWrapperWindow = null;
         var _loc5_:ITextWindow = param2.findChildByName("item_title") as ITextWindow;
         _loc5_.text = param1.itemName;
         if(param1.itemPromoImage != null && param1.itemPromoImage != "")
         {
            _loc3_ = _catalog.context.configuration.getProperty("image.library.url");
            _loc4_ = param2.findChildByName("item_image") as IStaticBitmapWrapperWindow;
            _loc4_.assetUri = _loc3_ + param1.itemPromoImage;
         }
         var _loc6_:_SafeCls_5959 = param2.getChildByName("event_catcher_region");
         if(_loc6_ != null)
         {
            _loc6_.procedure = eventProc;
         }
         return param2;
      }
      
      private function eventProc(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_DOWN")
         {
            var _loc4_:int = _SafeStr_7730.getListItemIndex(param2.parent);
            _loc4_ = _loc4_ < 0 ? 0 : 0 + 1;
            var _loc3_:_SafeCls_1990 = _catalog.frontPageItems[0];
            switch(int(null.type))
            {
               case 0:
                  if(null.cataloguePageLocation == "room_bundles_mobile")
                  {
                     return _catalog.openCatalogPage("room_bundles","NORMAL");
                  }
                  if(null.cataloguePageLocation == "mobile_subscriptions")
                  {
                     return _catalog.openCatalogPage("hc_membership","NORMAL");
                  }
                  _catalog.openCatalogPage(null.cataloguePageLocation,"NORMAL");
                  break;
               case 1:
                  _catalog.openCatalogPageByOfferId(null.productOfferID,"NORMAL");
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1990 = "_-j1e"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6184 = "_-HU"
 * @identifier _SafePkg_168 = "_-41m"
 * @identifier _SafeStr_7641 = "_-bR"
 * @identifier _SafeStr_7730 = "_-M2j"
 */
