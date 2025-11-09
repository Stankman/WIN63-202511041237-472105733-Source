package com.sulake.habbo.catalog.club
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.localization.ILocalization;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog.viewer._SafeCls_6075;
   import com.sulake.habbo.localization._SafeCls_52;
   
   public class ClubBuyItem
   {
      
      private var _offer:ClubBuyOfferData;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_2607:_SafeCls_6075;
      
      public function ClubBuyItem(param1:ClubBuyOfferData, param2:_SafeCls_6075)
      {
         super();
         _offer = param1;
         _SafeStr_2607 = param2;
         if(param1.vip)
         {
            var _loc5_:XML = getAssetXML("club_buy_vip_item");
         }
         else
         {
            _loc5_ = getAssetXML("club_buy_hc_item");
         }
         _window = _SafeStr_2607.viewer.catalog.windowManager.buildFromXML(null) as _SafeCls_5986;
         var _loc4_:_SafeCls_52 = (param2.viewer.catalog as HabboCatalog).localization;
         _loc4_.registerParameter("catalog.club.item.header","months",String(param1.months));
         var _loc3_:ILocalization = _loc4_.getLocalizationRaw("catalog.club.item.header");
         _window.findChildByName("item_header").caption = null.value;
         _loc4_.registerParameter("catalog.club.price","price",String(param1.priceCredits));
         _loc3_ = _loc4_.getLocalizationRaw("catalog.club.price");
         _window.findChildByName("item_price").caption = null.value;
         var _loc6_:_SafeCls_5973 = _window.findChildByName("item_buy") as _SafeCls_5973;
         if(_loc6_ != null)
         {
            _loc6_.addEventListener("WME_CLICK",onBuy);
         }
      }
      
      public function dispose() : void
      {
         _window.dispose();
      }
      
      private function onBuy(param1:WindowMouseEvent) : void
      {
         HabboCatalog(_SafeStr_2607.viewer.catalog).showPurchaseConfirmation(_offer,_SafeStr_2607.pageId);
      }
      
      private function getAssetXML(param1:String) : XML
      {
         if(!_SafeStr_2607 || !_SafeStr_2607.viewer || !_SafeStr_2607.viewer.catalog || !_SafeStr_2607.viewer.catalog.assets)
         {
            return null;
         }
         var _loc2_:XmlAsset = _SafeStr_2607.viewer.catalog.assets.getAssetByName(param1) as XmlAsset;
         if(_loc2_ == null)
         {
            return null;
         }
         return _loc2_.content as XML;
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
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6075 = "_-K1x"
 * @identifier _SafeStr_2607 = "_-W8"
 */
