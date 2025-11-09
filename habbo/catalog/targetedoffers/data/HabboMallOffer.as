package com.sulake.habbo.catalog.targetedoffers.data
{
   public class HabboMallOffer
   {
      
      private var _SafeStr_10084:int;
      
      private var _SafeStr_2529:String;
      
      private var _SafeStr_2752:String;
      
      private var _highlight:String;
      
      private var _SafeStr_2525:String;
      
      private var _SafeStr_2685:String;
      
      private var _smallImageUrl:String;
      
      private var _SafeStr_2767:int;
      
      public function HabboMallOffer(param1:Object)
      {
         super();
         _SafeStr_10084 = parseInt(param1.targetedOfferId);
         _SafeStr_2529 = param1.identifier;
         _SafeStr_2752 = param1.header;
         _highlight = param1.highlight;
         _SafeStr_2525 = param1.description;
         _SafeStr_2685 = param1.imageUrl;
         _smallImageUrl = param1.smallImageUrl;
         _SafeStr_2767 = parseInt(param1.trackingStateCode);
      }
      
      public function get targetedOfferId() : int
      {
         return _SafeStr_10084;
      }
      
      public function get identifier() : String
      {
         return _SafeStr_2529;
      }
      
      public function get title() : String
      {
         return _SafeStr_2752;
      }
      
      public function get highlight() : String
      {
         return _highlight;
      }
      
      public function get description() : String
      {
         return _SafeStr_2525;
      }
      
      public function get imageUrl() : String
      {
         return _SafeStr_2685;
      }
      
      public function get smallImageUrl() : String
      {
         return _smallImageUrl;
      }
      
      public function get trackingState() : int
      {
         return _SafeStr_2767;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2525 = "_-61b"
 * @identifier _SafeStr_2529 = "_-Db"
 * @identifier _SafeStr_2685 = "_-lD"
 * @identifier _SafeStr_2752 = "_-H1b"
 * @identifier _SafeStr_2767 = "_-JD"
 * @identifier _SafeStr_10084 = "_-fW"
 */
