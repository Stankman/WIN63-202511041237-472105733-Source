package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_5979;
   
   public class BuilderAddonsCatalogWidget extends CatalogWidget implements _SafeCls_6184, _SafeCls_47
   {
      
      private var _catalog:HabboCatalog;
      
      public function BuilderAddonsCatalogWidget(param1:_SafeCls_5986, param2:HabboCatalog)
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
         var _loc5_:IItemListWindow = _window.findChildByName("addons_list") as IItemListWindow;
         var _loc2_:_SafeCls_5959 = _loc5_.removeListItemAt(0);
         var _loc6_:int = 0;
         var _loc4_:* = _catalog.builderSecondsLeft > 0;
         _window.findChildByName("trial_warning").visible = !_loc4_;
         for each(var _loc1_ in page.offers)
         {
            _loc3_ = _loc2_.clone() as _SafeCls_5986;
            _loc3_.findChildByName("item_header").caption = _loc1_.localizationName;
            _loc3_.findChildByName("item_price").caption = _loc1_.priceInCredits.toString();
            _loc3_.findChildByName("item_buy").id = _loc6_;
            if(_loc1_.priceInActivityPoints > 0)
            {
               _loc3_.findChildByName("diamonds_icon").visible = true;
               _loc3_.findChildByName("diamonds_price").visible = true;
               _loc3_.findChildByName("diamonds_price").caption = _loc1_.priceInActivityPoints.toString();
            }
            if(!_loc4_)
            {
               _SafeCls_5973(_loc3_.findChildByName("item_buy")).disable();
            }
            (++_loc5_).addListItem(_loc3_);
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
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5979 = "_-s1F"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6184 = "_-HU"
 */
