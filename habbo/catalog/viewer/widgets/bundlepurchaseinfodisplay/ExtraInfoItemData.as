package com.sulake.habbo.catalog.viewer.widgets.bundlepurchaseinfodisplay
{
   public class ExtraInfoItemData
   {
      
      public static const TYPE_PROMO:int = 0;
      
      public static const TYPE_BUNDLES_INFO_SCREEN:int = 1;
      
      public static const _SafeStr_10283:int = 2;
      
      public static const TYPE_BONUS_BADGE:int = 3;
      
      public static const _SafeStr_10262:int = 4;
      
      public static const TYPE_RESET_MESSAGE:int = 5;
      
      private var _SafeStr_2391:int;
      
      private var _text:String;
      
      private var _SafeStr_7483:int;
      
      private var _SafeStr_2645:int;
      
      private var _SafeStr_9486:int;
      
      private var _SafeStr_9842:int;
      
      private var _SafeStr_3414:int;
      
      private var _SafeStr_3684:int;
      
      private var _SafeStr_9789:int;
      
      private var _SafeStr_2786:String;
      
      private var _SafeStr_9791:String;
      
      public function ExtraInfoItemData(param1:int, param2:String = "")
      {
         super();
         _SafeStr_2391 = param1;
         _text = param2;
      }
      
      public function set text(param1:String) : void
      {
         _text = param1;
      }
      
      public function set quantity(param1:int) : void
      {
         _SafeStr_7483 = param1;
      }
      
      public function set activityPointType(param1:int) : void
      {
         _SafeStr_2645 = param1;
      }
      
      public function set discountPriceCredits(param1:int) : void
      {
         _SafeStr_9486 = param1;
      }
      
      public function set discountPriceActivityPoints(param1:int) : void
      {
         _SafeStr_9842 = param1;
      }
      
      public function set priceCredits(param1:int) : void
      {
         _SafeStr_3414 = param1;
      }
      
      public function set priceActivityPoints(param1:int) : void
      {
         _SafeStr_3684 = param1;
      }
      
      public function set priceSilver(param1:int) : void
      {
         _SafeStr_9789 = param1;
      }
      
      public function set badgeCode(param1:String) : void
      {
         _SafeStr_2786 = param1;
      }
      
      public function set achievementCode(param1:String) : void
      {
         _SafeStr_9791 = param1;
      }
      
      public function get type() : int
      {
         return _SafeStr_2391;
      }
      
      public function get text() : String
      {
         return _text;
      }
      
      public function get quantity() : int
      {
         return _SafeStr_7483;
      }
      
      public function get priceCredits() : int
      {
         return _SafeStr_3414;
      }
      
      public function get priceActivityPoints() : int
      {
         return _SafeStr_3684;
      }
      
      public function get activityPointType() : int
      {
         return _SafeStr_2645;
      }
      
      public function get priceSilver() : int
      {
         return _SafeStr_9789;
      }
      
      public function get badgeCode() : String
      {
         return _SafeStr_2786;
      }
      
      public function get achievementCode() : String
      {
         return _SafeStr_9791;
      }
      
      public function get discountPriceCredits() : int
      {
         return _SafeStr_9486;
      }
      
      public function get discountPriceActivityPoints() : int
      {
         return _SafeStr_9842;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_2645 = "_-K1s"
 * @identifier _SafeStr_2786 = "_-t1d"
 * @identifier _SafeStr_3414 = "_-r1I"
 * @identifier _SafeStr_3684 = "_-x1j"
 * @identifier _SafeStr_7483 = "_-A17"
 * @identifier _SafeStr_9486 = "_-V12"
 * @identifier _SafeStr_9789 = "_-g1s"
 * @identifier _SafeStr_9791 = "_-H1J"
 * @identifier _SafeStr_9842 = "_-So"
 * @identifier _SafeStr_10262 = "_-61A"
 * @identifier _SafeStr_10283 = "_-YK"
 */
