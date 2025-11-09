package com.sulake.habbo.catalog.marketplace
{
   import _SafePkg_1348._SafeCls_1605;
   import _SafePkg_1348._SafeCls_1833;
   import _SafePkg_1348._SafeCls_1641;
   import _SafePkg_1348._SafeCls_1788;
   import _SafePkg_170._SafeCls_349;
   import _SafePkg_355._SafeCls_1128;
   import _SafePkg_355._SafeCls_716;
   import _SafePkg_355._SafeCls_1292;
   import _SafePkg_355._SafeCls_2022;
   import _SafePkg_355._SafeCls_809;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_5964;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.session.furniture._SafeCls_5982;
   import com.sulake.habbo.window._SafeCls_4295;
   
   public class MarketPlaceLogic implements IMarketPlace
   {
      
      private static const TYPE_POSTER:String = "poster";
      
      public const PURCHASE_CONFIRM_TYPE_NORMAL:int = 1;
      
      public const PURCHASE_CONFIRM_TYPE_HIGHER:int = 2;
      
      public const _SafeStr_10645:int = 3;
      
      private var _catalog:HabboCatalog;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _roomEngine:IRoomEngine;
      
      private var _visualization:IMarketPlaceVisualization;
      
      private var _SafeStr_6584:MarketplaceConfirmationDialog;
      
      private var _latestOffers:_SafeCls_58;
      
      private var _latestOwnOffers:_SafeCls_58;
      
      private var _SafeStr_3125:int;
      
      private var _SafeStr_3160:int = -1;
      
      private var _SafeStr_9567:_SafeCls_6073;
      
      private var _SafeStr_9485:int;
      
      private var _SafeStr_9640:int;
      
      private var _SafeStr_3287:int;
      
      private var _minPrice:int = 0;
      
      private var _maxPrice:int = 0;
      
      private var _searchString:String = "";
      
      private var _SafeStr_3634:int = -1;
      
      private var _disposed:Boolean = false;
      
      public function MarketPlaceLogic(param1:HabboCatalog, param2:_SafeCls_4295, param3:IRoomEngine)
      {
         super();
         _catalog = param1;
         _windowManager = param2;
         _roomEngine = param3;
         getConfiguration();
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         _catalog = null;
         _windowManager = null;
         if(_latestOffers != null)
         {
            disposeOffers(_latestOffers);
            _latestOffers = null;
         }
         if(_latestOwnOffers != null)
         {
            disposeOffers(_latestOwnOffers);
            _latestOwnOffers = null;
         }
         _disposed = true;
      }
      
      public function get windowManager() : _SafeCls_4295
      {
         return _windowManager;
      }
      
      public function get localization() : _SafeCls_52
      {
         return _catalog.localization;
      }
      
      public function registerVisualization(param1:IMarketPlaceVisualization = null) : void
      {
         if(param1 == null)
         {
            return;
         }
         _visualization = param1;
      }
      
      private function getConfiguration() : void
      {
         if(!_catalog || !_catalog.connection)
         {
            return;
         }
         _catalog.connection.send(new _SafeCls_349());
      }
      
      private function showConfirmation(param1:int, param2:MarketPlaceOfferData) : void
      {
         if(!_SafeStr_6584)
         {
            _SafeStr_6584 = new MarketplaceConfirmationDialog(this,_catalog,_roomEngine);
         }
         _SafeStr_6584.showConfirmation(param1,param2);
      }
      
      public function requestOffersByName(param1:String) : void
      {
         if(_catalog)
         {
            _catalog.getPublicMarketPlaceOffers(-1,-1,param1,-1);
         }
      }
      
      public function requestOffersByPrice(param1:int) : void
      {
         if(_catalog)
         {
            _catalog.getPublicMarketPlaceOffers(param1,-1,"",-1);
         }
      }
      
      public function requestOffers(param1:int, param2:int, param3:String, param4:int) : void
      {
         _minPrice = param1;
         _maxPrice = param2;
         _searchString = param3;
         _SafeStr_3634 = param4;
         if(_catalog)
         {
            _catalog.getPublicMarketPlaceOffers(param1,param2,param3,param4);
         }
      }
      
      public function refreshOffers() : void
      {
         requestOffers(_minPrice,_maxPrice,_searchString,_SafeStr_3634);
      }
      
      public function requestOwnItems() : void
      {
         if(_catalog)
         {
            _catalog.getOwnMarketPlaceOffers();
         }
      }
      
      public function requestItemStats(param1:int, param2:int) : void
      {
         if(_catalog)
         {
            _SafeStr_9640 = param2;
            _SafeStr_9485 = param1;
            _catalog.getMarketplaceItemStats(param1,param2);
         }
      }
      
      public function buyOffer(param1:int) : void
      {
         if(!_latestOffers || !_catalog || !_catalog.getPurse())
         {
            return;
         }
         var _loc2_:MarketPlaceOfferData = _latestOffers.getValue(param1) as MarketPlaceOfferData;
         if(!_loc2_)
         {
            return;
         }
         if(_catalog.getPurse().credits < _loc2_.price)
         {
            _catalog.showNotEnoughCreditsAlert();
            return;
         }
         showConfirmation(1,_loc2_);
      }
      
      public function redeemExpiredOffer(param1:int) : void
      {
         if(_catalog)
         {
            _catalog.redeemExpiredMarketPlaceOffer(param1);
         }
      }
      
      private function disposeOffers(param1:_SafeCls_58) : void
      {
         if(param1 != null)
         {
            for each(var _loc2_ in param1)
            {
               if(_loc2_ != null)
               {
                  _loc2_.dispose();
               }
            }
            param1.dispose();
         }
      }
      
      public function onOffers(param1:IMessageEvent) : void
      {
         var _loc4_:_SafeCls_809 = param1 as _SafeCls_809;
         if(_loc4_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1641 = _loc4_.getParser() as _SafeCls_1641;
         if(_loc2_ == null)
         {
            return;
         }
         disposeOffers(_latestOffers);
         _latestOffers = new _SafeCls_58();
         for each(var _loc5_ in _loc2_.offers)
         {
            var _loc3_:MarketPlaceOfferData = new MarketPlaceOfferData(_loc5_.offerId,_loc5_.furniId,_loc5_.furniType,_loc5_.extraData,_loc5_.stuffData,_loc5_.price,_loc5_.status,_loc5_.averagePrice,_loc5_.offerCount);
            null.timeLeftMinutes = _loc5_.timeLeftMinutes;
            _latestOffers.add(_loc5_.offerId,null);
         }
         _SafeStr_3287 = _loc2_.totalItemsFound;
         if(_visualization != null)
         {
            _visualization.listUpdatedNotify();
         }
      }
      
      public function onOwnOffers(param1:IMessageEvent) : void
      {
         var _loc4_:_SafeCls_716 = param1 as _SafeCls_716;
         if(_loc4_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1605 = _loc4_.getParser() as _SafeCls_1605;
         if(_loc2_ == null)
         {
            return;
         }
         disposeOffers(_latestOwnOffers);
         _latestOwnOffers = new _SafeCls_58();
         _SafeStr_3125 = _loc2_.creditsWaiting;
         for each(var _loc5_ in _loc2_.offers)
         {
            var _loc3_:MarketPlaceOfferData = new MarketPlaceOfferData(_loc5_.offerId,_loc5_.furniId,_loc5_.furniType,_loc5_.extraData,_loc5_.stuffData,_loc5_.price,_loc5_.status,_loc5_.averagePrice);
            null.timeLeftMinutes = _loc5_.timeLeftMinutes;
            _latestOwnOffers.add(_loc5_.offerId,null);
         }
         if(_visualization != null)
         {
            _visualization.listUpdatedNotify();
         }
      }
      
      public function onBuyResult(param1:IMessageEvent) : void
      {
         var parser:_SafeCls_1788;
         var item:MarketPlaceOfferData;
         var updateItem:MarketPlaceOfferData;
         var event:IMessageEvent = param1;
         var buyEvent:_SafeCls_1292 = event as _SafeCls_1292;
         if(event == null)
         {
            return;
         }
         parser = buyEvent.getParser() as _SafeCls_1788;
         if(parser == null)
         {
            return;
         }
         if(parser.result == 1)
         {
            refreshOffers();
         }
         else if(parser.result == 2)
         {
            item = _latestOffers.remove(parser.requestedOfferId);
            if(item != null)
            {
               item.dispose();
            }
            if(_visualization != null)
            {
               _visualization.listUpdatedNotify();
            }
            if(_windowManager != null)
            {
               _windowManager.alert("${catalog.marketplace.not_available_title}","${catalog.marketplace.not_available_header}",0,function(param1:_SafeCls_5964, param2:_SafeCls_5966):void
               {
                  param1.dispose();
               });
            }
         }
         else if(parser.result == 3)
         {
            updateItem = _latestOffers.getValue(parser.requestedOfferId) as MarketPlaceOfferData;
            if(updateItem)
            {
               updateItem.offerId = parser.offerId;
               updateItem.price = parser.newPrice;
               updateItem.offerCount--;
               _latestOffers.add(parser.offerId,updateItem);
            }
            _latestOffers.remove(parser.requestedOfferId);
            showConfirmation(2,updateItem);
            if(_visualization != null)
            {
               _visualization.listUpdatedNotify();
            }
         }
         else if(parser.result == 4)
         {
            if(_windowManager != null)
            {
               _windowManager.alert("${catalog.alert.notenough.title}","${catalog.alert.notenough.credits.description}",0,function(param1:_SafeCls_5964, param2:_SafeCls_5966):void
               {
                  param1.dispose();
               });
            }
         }
      }
      
      public function onCancelResult(param1:IMessageEvent) : void
      {
         var parser:_SafeCls_1833;
         var item:MarketPlaceOfferData;
         var event:IMessageEvent = param1;
         var cancelEvent:_SafeCls_1128 = event as _SafeCls_1128;
         if(event == null)
         {
            return;
         }
         parser = cancelEvent.getParser() as _SafeCls_1833;
         if(parser == null)
         {
            return;
         }
         if(parser.success)
         {
            item = _latestOwnOffers.remove(parser.offerId);
            if(item != null)
            {
               item.dispose();
            }
            if(_visualization != null)
            {
               _visualization.listUpdatedNotify();
            }
         }
         else if(_windowManager != null)
         {
            _windowManager.alert("${catalog.marketplace.operation_failed.topic}","${catalog.marketplace.cancel_failed}",0,function(param1:_SafeCls_5964, param2:_SafeCls_5966):void
            {
               param1.dispose();
            });
         }
      }
      
      public function latestOffers() : _SafeCls_58
      {
         return _latestOffers;
      }
      
      public function latestOwnOffers() : _SafeCls_58
      {
         return _latestOwnOffers;
      }
      
      public function totalItemsFound() : int
      {
         return _SafeStr_3287;
      }
      
      public function set itemStats(param1:_SafeCls_6073) : void
      {
         if(param1.furniCategoryId != _SafeStr_9485 || param1.furniTypeId != _SafeStr_9640)
         {
            return;
         }
         _SafeStr_9567 = param1;
         if(_visualization != null)
         {
            _visualization.updateStats();
         }
      }
      
      public function get itemStats() : _SafeCls_6073
      {
         return _SafeStr_9567;
      }
      
      public function get creditsWaiting() : int
      {
         return _SafeStr_3125;
      }
      
      public function get averagePricePeriod() : int
      {
         return _SafeStr_3160;
      }
      
      public function set averagePricePeriod(param1:int) : void
      {
         _SafeStr_3160 = param1;
      }
      
      private function isPosterItem(param1:IMarketPlaceOfferData) : Boolean
      {
         var _loc2_:_SafeCls_5982 = null;
         var _loc3_:String = null;
         var _loc4_:Boolean = false;
         if(param1.furniType == 2 && param1.extraData != null)
         {
            _loc2_ = _catalog.getFurnitureData(param1.furniId,"i");
            if(_loc2_)
            {
               _loc3_ = _loc2_.className;
               if(_loc3_ != null && _loc3_ == "poster")
               {
                  _loc4_ = true;
               }
            }
         }
         return _loc4_;
      }
      
      public function getNameLocalizationKey(param1:IMarketPlaceOfferData) : String
      {
         if(param1 != null)
         {
            if(isPosterItem(param1))
            {
               var _loc2_:String = "poster_" + param1.extraData + "_name";
            }
            else if(param1.furniType == 1)
            {
               _loc2_ = "roomItem.name." + param1.furniId;
            }
            else if(param1.furniType == 2)
            {
               _loc2_ = "wallItem.name." + param1.furniId;
            }
         }
         return "";
      }
      
      public function getDescriptionLocalizationKey(param1:IMarketPlaceOfferData) : String
      {
         if(param1 != null)
         {
            if(isPosterItem(param1))
            {
               var _loc2_:String = "poster_" + param1.extraData + "_desc";
            }
            else if(param1.furniType == 1)
            {
               _loc2_ = "roomItem.desc." + param1.furniId;
            }
            else if(param1.furniType == 2)
            {
               _loc2_ = "wallItem.desc." + param1.furniId;
            }
         }
         return "";
      }
      
      public function isAccountSafetyLocked() : Boolean
      {
         if(_catalog)
         {
            return _catalog.sessionDataManager.isAccountSafetyLocked();
         }
         return false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_349 = "_-wA"
 * @identifier _SafeCls_716 = "_-F0"
 * @identifier _SafeCls_809 = "_-o1j"
 * @identifier _SafeCls_1128 = "_-D"
 * @identifier _SafeCls_1292 = "_-JS"
 * @identifier _SafeCls_1605 = "_-E2D"
 * @identifier _SafeCls_1641 = "_-l1C"
 * @identifier _SafeCls_1788 = "_-z1l"
 * @identifier _SafeCls_1833 = "_-PP"
 * @identifier _SafeCls_2022 = "_-Y1A"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5964 = "_-H1p"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5982 = "_-111"
 * @identifier _SafeCls_6073 = "_-L2l"
 * @identifier _SafePkg_170 = "_-B2u"
 * @identifier _SafePkg_355 = "_-fM"
 * @identifier _SafePkg_1348 = "_-A16"
 * @identifier _SafeStr_3125 = "_-E2t"
 * @identifier _SafeStr_3160 = "_-31y"
 * @identifier _SafeStr_3287 = "_-n1o"
 * @identifier _SafeStr_3634 = "_-E1q"
 * @identifier _SafeStr_6584 = "_-lo"
 * @identifier _SafeStr_9485 = "_-y1d"
 * @identifier _SafeStr_9567 = "_-P1J"
 * @identifier _SafeStr_9640 = "_-s11"
 * @identifier _SafeStr_10645 = "_-61l"
 */
