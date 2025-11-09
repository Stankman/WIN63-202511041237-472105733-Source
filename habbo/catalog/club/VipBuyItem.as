package com.sulake.habbo.catalog.club
{
   import com.sulake.core.localization.ILocalization;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.localization._SafeCls_52;
   
   public class VipBuyItem implements _SafeCls_47
   {
      
      private var _offer:ClubBuyOfferData;
      
      private var _window:_SafeCls_5986;
      
      private var _catalog:HabboCatalog;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_10098:String;
      
      public function VipBuyItem(param1:ClubBuyOfferData, param2:HabboCatalog, param3:String)
      {
         super();
         _offer = param1;
         _catalog = param2;
         _SafeStr_10098 = param3;
         _window = _catalog.utils.createWindow("vip_buy_item") as _SafeCls_5986;
         var _loc5_:_SafeCls_52 = _catalog.localization;
         if(param1.months > 0)
         {
            _loc5_.registerParameter("catalog.vip.item.header.months","num_months",String(param1.months));
            var _loc4_:ILocalization = _loc5_.getLocalizationRaw("catalog.vip.item.header.months");
         }
         else
         {
            _loc5_.registerParameter("catalog.vip.item.header.days","num_days",String(param1.extraDays));
            _loc4_ = _loc5_.getLocalizationRaw("catalog.vip.item.header.days");
         }
         _window.findChildByName("item_header").caption = "-";
         _catalog.utils.showPriceInContainer(_window.findChildByName("item_price") as _SafeCls_5986,_offer);
         _window.findChildByName("item_buy").addEventListener("WME_CLICK",onBuy);
         if(param1.giftable)
         {
            _window.findChildByName("item_gift").addEventListener("WME_CLICK",onGift);
         }
         else
         {
            _window.findChildByName("item_gift").visible = false;
         }
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            _window.dispose();
            _window = null;
            _disposed = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function onBuy(param1:WindowMouseEvent) : void
      {
         _catalog.purchaseWillBeGift(false);
         _catalog.showPurchaseConfirmation(_offer,_offer.page?.pageId);
      }
      
      private function onGift(param1:WindowMouseEvent) : void
      {
         _catalog.purchaseWillBeGift(true);
         _catalog.showPurchaseConfirmation(_offer,_offer.page?.pageId);
      }
      
      public function get window() : _SafeCls_5959
      {
         return _window;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_10098 = "_-cF"
 */
