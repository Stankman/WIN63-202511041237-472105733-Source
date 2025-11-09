package com.sulake.habbo.catalog.marketplace
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.window._SafeCls_4295;
   
   public interface IMarketPlace
   {
      
      function get windowManager() : _SafeCls_4295;
      
      function get localization() : _SafeCls_52;
      
      function registerVisualization(param1:IMarketPlaceVisualization = null) : void;
      
      function onOffers(param1:IMessageEvent) : void;
      
      function onOwnOffers(param1:IMessageEvent) : void;
      
      function onBuyResult(param1:IMessageEvent) : void;
      
      function onCancelResult(param1:IMessageEvent) : void;
      
      function requestOffersByName(param1:String) : void;
      
      function requestOffersByPrice(param1:int) : void;
      
      function requestOffers(param1:int, param2:int, param3:String, param4:int) : void;
      
      function refreshOffers() : void;
      
      function requestOwnItems() : void;
      
      function requestItemStats(param1:int, param2:int) : void;
      
      function buyOffer(param1:int) : void;
      
      function redeemExpiredOffer(param1:int) : void;
      
      function latestOffers() : _SafeCls_58;
      
      function latestOwnOffers() : _SafeCls_58;
      
      function totalItemsFound() : int;
      
      function set itemStats(param1:_SafeCls_6073) : void;
      
      function get itemStats() : _SafeCls_6073;
      
      function get creditsWaiting() : int;
      
      function get averagePricePeriod() : int;
      
      function set averagePricePeriod(param1:int) : void;
      
      function getNameLocalizationKey(param1:IMarketPlaceOfferData) : String;
      
      function getDescriptionLocalizationKey(param1:IMarketPlaceOfferData) : String;
      
      function isAccountSafetyLocked() : Boolean;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_6073 = "_-L2l"
 */
