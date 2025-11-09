package com.sulake.habbo.catalog.marketplace
{
   import com.sulake.habbo.room.IStuffData;
   import flash.display.BitmapData;
   
   public class MarketPlaceOfferData implements IMarketPlaceOfferData
   {
      
      public static const _SafeStr_10180:int = 1;
      
      public static const _SafeStr_10241:int = 2;
      
      private var _offerId:int;
      
      private var _SafeStr_2624:int;
      
      private var _SafeStr_3084:int;
      
      private var _SafeStr_3444:String;
      
      private var _SafeStr_3054:IStuffData;
      
      private var _SafeStr_3250:int;
      
      private var _SafeStr_3126:int;
      
      private var _imageCallback:int;
      
      private var _status:int;
      
      private var _SafeStr_3432:int = -1;
      
      private var _offerCount:int;
      
      private var _SafeStr_2940:BitmapData;
      
      public function MarketPlaceOfferData(param1:int, param2:int, param3:int, param4:String, param5:IStuffData, param6:int, param7:int, param8:int, param9:int = -1)
      {
         super();
         _offerId = param1;
         _SafeStr_2624 = param2;
         _SafeStr_3084 = param3;
         _SafeStr_3444 = param4;
         _SafeStr_3054 = param5;
         _SafeStr_3250 = param6;
         _status = param7;
         _SafeStr_3126 = param8;
         _offerCount = param9;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_2940)
         {
            _SafeStr_2940.dispose();
            _SafeStr_2940 = null;
         }
         if(_SafeStr_3054)
         {
            _SafeStr_3054 = null;
         }
      }
      
      public function get offerId() : int
      {
         return _offerId;
      }
      
      public function get furniId() : int
      {
         return _SafeStr_2624;
      }
      
      public function get furniType() : int
      {
         return _SafeStr_3084;
      }
      
      public function get extraData() : String
      {
         return _SafeStr_3444;
      }
      
      public function get stuffData() : IStuffData
      {
         return _SafeStr_3054;
      }
      
      public function get price() : int
      {
         return _SafeStr_3250;
      }
      
      public function get averagePrice() : int
      {
         return _SafeStr_3126;
      }
      
      public function get image() : BitmapData
      {
         return _SafeStr_2940;
      }
      
      public function set image(param1:BitmapData) : void
      {
         if(_SafeStr_2940 != null)
         {
            _SafeStr_2940.dispose();
         }
         _SafeStr_2940 = param1;
      }
      
      public function set imageCallback(param1:int) : void
      {
         _imageCallback = param1;
      }
      
      public function get imageCallback() : int
      {
         return _imageCallback;
      }
      
      public function get status() : int
      {
         return _status;
      }
      
      public function get timeLeftMinutes() : int
      {
         return _SafeStr_3432;
      }
      
      public function set timeLeftMinutes(param1:int) : void
      {
         _SafeStr_3432 = param1;
      }
      
      public function set price(param1:int) : void
      {
         _SafeStr_3250 = param1;
      }
      
      public function set offerId(param1:int) : void
      {
         _offerId = param1;
      }
      
      public function get offerCount() : int
      {
         return _offerCount;
      }
      
      public function set offerCount(param1:int) : void
      {
         _offerCount = param1;
      }
      
      public function get isUniqueLimitedItem() : Boolean
      {
         return stuffData != null && stuffData.uniqueSerialNumber > 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2624 = "_-iO"
 * @identifier _SafeStr_2940 = "_-41T"
 * @identifier _SafeStr_3054 = "_-l1z"
 * @identifier _SafeStr_3084 = "_-ZS"
 * @identifier _SafeStr_3126 = "_-C2p"
 * @identifier _SafeStr_3250 = "_-Y1M"
 * @identifier _SafeStr_3432 = "_-B2N"
 * @identifier _SafeStr_3444 = "_-A20"
 * @identifier _SafeStr_10180 = "_-O2F"
 * @identifier _SafeStr_10241 = "_-zL"
 */
