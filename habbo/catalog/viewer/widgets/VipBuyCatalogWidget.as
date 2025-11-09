package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.utils.ErrorReportStorage;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog.club.ClubBuyController;
   import com.sulake.habbo.catalog.club.ClubBuyOfferData;
   import com.sulake.habbo.catalog.club.VipBuyItem;
   import com.sulake.habbo.catalog.purse._SafeCls_5994;
   import com.sulake.habbo.catalog.viewer.CatalogPage;
   import com.sulake.habbo.localization._SafeCls_52;
   import flash.text.StyleSheet;
   import flash.text.TextFormat;
   
   public class VipBuyCatalogWidget extends CatalogWidget implements _SafeCls_6184, IVipBuyCatalogWidget
   {
      
      private var _SafeStr_2452:ClubBuyController;
      
      private var _offers:Array;
      
      private var _catalog:HabboCatalog;
      
      private var _SafeStr_8413:Boolean;
      
      public function VipBuyCatalogWidget(param1:_SafeCls_5986, param2:HabboCatalog, param3:Boolean = false)
      {
         super(param1);
         _catalog = param2;
         _SafeStr_8413 = param3;
      }
      
      public function get isGift() : Boolean
      {
         return _SafeStr_8413;
      }
      
      override public function dispose() : void
      {
         if(_SafeStr_2452 != null)
         {
            _SafeStr_2452.unRegisterVisualization(this);
            _SafeStr_2452 = null;
         }
         reset();
         super.dispose();
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         _offers = [];
         _SafeStr_2452 = _catalog.getClubBuyController();
         _SafeStr_2452.registerVisualization(this);
         _SafeStr_2452.requestOffers(_SafeStr_8413 ? 2 : 1);
         return true;
      }
      
      public function reset() : void
      {
         for each(var _loc1_ in _offers)
         {
            _loc1_.dispose();
         }
         _offers = [];
      }
      
      public function initClubType(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         if(disposed)
         {
            return;
         }
         var _loc2_:_SafeCls_52 = _catalog.localization;
         var _loc6_:_SafeCls_5994 = _catalog.getPurse();
         if(_loc6_ != null && _loc2_ != null)
         {
            _loc5_ = _loc6_.clubDays;
            _loc4_ = _loc6_.clubPeriods;
            _loc3_ = _loc4_ * 31 + _loc5_;
            _loc2_.registerParameter("catalog.vip.extend.info","days",String(_loc3_));
         }
         if(_window != null && param1 == 2 && !_SafeStr_8413)
         {
            _window.findChildByName("vip_title").caption = "${catalog.vip.extend.title}";
            _window.findChildByName("vip_info").caption = "${catalog.vip.extend.info}";
         }
         if(_window != null)
         {
            fixFormatting(_window.findChildByName("vip_title") as ITextWindow);
            fixFormatting(_window.findChildByName("vip_info") as ITextWindow,3);
         }
         initLinks();
      }
      
      private function fixFormatting(param1:ITextWindow, param2:Number = 0) : void
      {
         var _loc3_:TextFormat = param1.getTextFormat();
         _loc3_.align = "center";
         _loc3_.leading = param2;
         param1.setTextFormat(_loc3_);
      }
      
      private function initLinks() : void
      {
         var _loc2_:_SafeCls_5959 = null;
         var _loc1_:ITextWindow = null;
         if(_window)
         {
            _loc2_ = _window.findChildByName("vip_link");
            if(_loc2_)
            {
               _loc2_.addEventListener("WME_CLICK",onBenefits);
               _loc2_.mouseThreshold = 0;
            }
            _loc1_ = _window.findChildByName("hccenter_link") as ITextWindow;
            if(_loc1_ && _SafeStr_2452)
            {
               _loc1_.text = _SafeStr_2452.localization.getLocalization("catalog.vip.buy.hccenter","catalog.vip.buy.hccenter");
               setLinkStyle(_loc1_);
            }
         }
      }
      
      private function setLinkStyle(param1:ITextWindow) : void
      {
         if(!param1)
         {
            return;
         }
         var _loc3_:StyleSheet = new StyleSheet();
         var _loc2_:Object = {};
         _loc2_.textDecoration = "underline";
         _loc3_.setStyle("a:link",_loc2_);
         param1.styleSheet = _loc3_;
      }
      
      public function onBenefits(param1:WindowMouseEvent) : void
      {
         _catalog.utils.showVipBenefits();
      }
      
      public function showOffer(param1:ClubBuyOfferData) : void
      {
         var _loc2_:VipBuyItem = null;
         if(disposed || !param1.vip)
         {
            return;
         }
         _SafeCls_48.log("Offer: " + [param1.offerId,param1.productCode,param1.priceCredits,param1.vip,param1.months,param1.daysLeftAfterPurchase,param1.year,param1.month,param1.day,param1.upgradeHcPeriodToVip]);
         param1.page = page;
         try
         {
            _loc2_ = new VipBuyItem(param1,_catalog,_SafeStr_8413 ? "HabboCatalogGift" : "HabboCatalogBuy");
         }
         catch(e:Error)
         {
            ErrorReportStorage.addDebugData("ClubBuyCatalogWidget","showOffer - new ClubBuyItem(" + String(param1) + ", " + (String(page as CatalogPage)) + ") crashed!");
            return;
         }
         var _loc3_:IItemListWindow = _window.findChildByName("item_list_vip") as IItemListWindow;
         if(_loc3_ != null)
         {
            _loc3_.addListItem(_loc2_.window);
         }
         _offers.push(_loc2_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5994 = "_-pO"
 * @identifier _SafeCls_6184 = "_-HU"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_8413 = "_-E2M"
 */
