package com.sulake.habbo.inventory.marketplace
{
   import _SafePkg_170._SafeCls_381;
   import _SafePkg_170._SafeCls_669;
   import _SafePkg_170._SafeCls_1130;
   import _SafePkg_170._SafeCls_349;
   import _SafePkg_170._SafeCls_550;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.inventory.HabboInventory;
   import com.sulake.habbo.inventory.IInventoryModel;
   import com.sulake.habbo.inventory.furni.FurniModel;
   import com.sulake.habbo.inventory.items.FurnitureItem;
   import com.sulake.habbo.inventory.items._SafeCls_6011;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.window._SafeCls_4295;
   
   public class MarketplaceModel implements IInventoryModel
   {
      
      private var _SafeStr_2452:HabboInventory;
      
      private var _assets:_SafeCls_55;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _roomEngine:IRoomEngine;
      
      private var _communication:_SafeCls_59;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_2448:FurnitureItem;
      
      private var _SafeStr_3535:Boolean;
      
      private var _SafeStr_3580:int;
      
      private var _SafeStr_3003:int;
      
      private var _SafeStr_2870:int;
      
      private var _offerMinPrice:int;
      
      private var _offerMaxPrice:int;
      
      private var _expirationHours:int;
      
      private var _SafeStr_3160:int;
      
      private var _SafeStr_3053:int;
      
      private var _SafeStr_3693:int;
      
      private var _SafeStr_3479:int;
      
      private var _SafeStr_9485:int;
      
      private var _SafeStr_9640:int;
      
      private var _SafeStr_6543:MarketplaceView;
      
      private var _SafeStr_8328:Boolean = false;
      
      public function MarketplaceModel(param1:HabboInventory, param2:_SafeCls_4295, param3:_SafeCls_59, param4:_SafeCls_55, param5:IRoomEngine, param6:_SafeCls_52)
      {
         super();
         _SafeStr_2452 = param1;
         _communication = param3;
         _windowManager = param2;
         _assets = param4;
         _roomEngine = param5;
         _SafeStr_6543 = new MarketplaceView(this,_windowManager,_assets,param5,param6,param1);
      }
      
      public function get id() : String
      {
         return "marketplace";
      }
      
      public function set isEnabled(param1:Boolean) : void
      {
         _SafeStr_3535 = param1;
      }
      
      public function set commission(param1:int) : void
      {
         _SafeStr_3580 = param1;
      }
      
      public function set tokenBatchPrice(param1:int) : void
      {
         _SafeStr_3003 = param1;
      }
      
      public function set tokenBatchSize(param1:int) : void
      {
         _SafeStr_2870 = param1;
      }
      
      public function set offerMinPrice(param1:int) : void
      {
         _offerMinPrice = param1;
      }
      
      public function set offerMaxPrice(param1:int) : void
      {
         _offerMaxPrice = param1;
      }
      
      public function set expirationHours(param1:int) : void
      {
         _expirationHours = param1;
      }
      
      public function set averagePricePeriod(param1:int) : void
      {
         _SafeStr_3160 = param1;
      }
      
      public function set sellingFeePercentage(param1:int) : void
      {
         _SafeStr_3053 = param1;
      }
      
      public function set revenueLimit(param1:int) : void
      {
         _SafeStr_3693 = param1;
      }
      
      public function set halfTaxLimit(param1:int) : void
      {
         _SafeStr_3479 = param1;
      }
      
      public function get isEnabled() : Boolean
      {
         return _SafeStr_3535;
      }
      
      public function get commission() : int
      {
         return _SafeStr_3580;
      }
      
      public function get tokenBatchPrice() : int
      {
         return _SafeStr_3003;
      }
      
      public function get tokenBatchSize() : int
      {
         return _SafeStr_2870;
      }
      
      public function get offerMinPrice() : int
      {
         return _offerMinPrice;
      }
      
      public function get offerMaxPrice() : int
      {
         return _offerMaxPrice;
      }
      
      public function get expirationHours() : int
      {
         return _expirationHours;
      }
      
      public function get sellingFeePercentage() : int
      {
         return _SafeStr_3053;
      }
      
      public function get revenueLimit() : int
      {
         return _SafeStr_3693;
      }
      
      public function get halfTaxLimit() : int
      {
         return _SafeStr_3479;
      }
      
      public function get controller() : HabboInventory
      {
         return _SafeStr_2452;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         _SafeStr_2452 = null;
         _communication = null;
         _windowManager = null;
         _assets = null;
         _roomEngine = null;
      }
      
      public function releaseItem() : void
      {
         if(_SafeStr_2452 != null && _SafeStr_2452.furniModel != null && _SafeStr_2448 != null)
         {
            _SafeStr_2452.furniModel.removeLockFrom(_SafeStr_2448.id);
            _SafeStr_2448 = null;
         }
      }
      
      public function startOfferMaking(param1:FurnitureItem) : void
      {
         if(_SafeStr_2448 != null || param1 == null)
         {
            return;
         }
         if(_SafeStr_2452 == null)
         {
            return;
         }
         var _loc2_:FurniModel = _SafeStr_2452.furniModel;
         if(_loc2_ == null)
         {
            return;
         }
         _SafeStr_2448 = param1;
         _loc2_.addLockTo(param1.id);
         send(new _SafeCls_669());
      }
      
      public function buyMarketplaceTokens() : void
      {
         send(new _SafeCls_381());
         _SafeStr_8328 = true;
      }
      
      public function makeOffer(param1:int) : void
      {
         if(_SafeStr_2448 == null)
         {
            return;
         }
         var _loc2_:int = _SafeStr_2448.isWallItem ? 2 : 1;
         send(new _SafeCls_1130(param1,_loc2_,_SafeStr_2448.ref));
         releaseItem();
      }
      
      public function getItemStats() : void
      {
         if(_SafeStr_2448 == null)
         {
            return;
         }
         var _loc1_:int = _SafeStr_2448.isWallItem ? 2 : 1;
         _SafeStr_9485 = _loc1_;
         _SafeStr_9640 = _SafeStr_2448.type;
         send(new _SafeCls_550(_loc1_,_SafeStr_2448.type));
      }
      
      public function proceedOfferMaking(param1:int, param2:int) : void
      {
         _SafeStr_8328 = false;
         switch(param1 - 1)
         {
            case 0:
               _SafeStr_6543.showMakeOffer(_SafeStr_2448);
               break;
            case 1:
               _SafeStr_6543.showAlert("${inventory.marketplace.no_trading_privilege.title}","${inventory.marketplace.no_trading_privilege.info}");
               break;
            case 2:
               _SafeStr_6543.showAlert("${inventory.marketplace.no_trading_pass.title}","${inventory.marketplace.no_trading_pass.info}");
               break;
            case 3:
               _SafeStr_6543.showBuyTokens(_SafeStr_3003,_SafeStr_2870);
               break;
            case 5:
               _SafeStr_6543.showAlert("${inventory.marketplace.trading_lock.title}","${inventory.marketplace.trading_lock.info}");
         }
      }
      
      public function endOfferMaking(param1:int) : void
      {
         if(!_SafeStr_6543)
         {
            return;
         }
         _SafeStr_6543.showResult(param1);
      }
      
      public function setAveragePrice(param1:int, param2:int, param3:int) : void
      {
         if(param1 != _SafeStr_9485 || param2 != _SafeStr_9640)
         {
            return;
         }
         if(!_SafeStr_6543)
         {
            return;
         }
         _SafeStr_6543.updateAveragePrice(param3,_SafeStr_3160);
      }
      
      public function onNotEnoughCredits() : void
      {
         if(_SafeStr_8328)
         {
            _SafeStr_8328 = false;
            releaseItem();
         }
      }
      
      public function requestInitialization() : void
      {
         send(new _SafeCls_349());
      }
      
      public function getOfferItem() : _SafeCls_6011
      {
         return _SafeStr_2448;
      }
      
      public function getWindowContainer() : _SafeCls_5986
      {
         return null;
      }
      
      public function categorySwitch(param1:String) : void
      {
      }
      
      public function subCategorySwitch(param1:String) : void
      {
      }
      
      public function closingInventoryView() : void
      {
      }
      
      public function updateView() : void
      {
      }
      
      private function send(param1:IMessageComposer) : void
      {
         if(_communication != null && _communication.connection != null)
         {
            _communication.connection.send(param1);
         }
      }
      
      public function selectItemById(param1:String) : void
      {
         _SafeCls_48.log("NOT SUPPORTED: MARKETPLACE SELECT BY ID");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_349 = "_-wA"
 * @identifier _SafeCls_381 = "_-L1N"
 * @identifier _SafeCls_550 = "_-x1p"
 * @identifier _SafeCls_669 = "_-PK"
 * @identifier _SafeCls_1130 = "_-i1P"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6011 = "_-zr"
 * @identifier _SafePkg_170 = "_-B2u"
 * @identifier _SafeStr_2448 = "_-zf"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_2870 = "_-RP"
 * @identifier _SafeStr_3003 = "_-Yf"
 * @identifier _SafeStr_3053 = "_-12N"
 * @identifier _SafeStr_3160 = "_-31y"
 * @identifier _SafeStr_3479 = "_-f1s"
 * @identifier _SafeStr_3535 = "_-X1s"
 * @identifier _SafeStr_3580 = "_-fX"
 * @identifier _SafeStr_3693 = "_-a11"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_8328 = "_-KF"
 * @identifier _SafeStr_9485 = "_-y1d"
 * @identifier _SafeStr_9640 = "_-s11"
 */
