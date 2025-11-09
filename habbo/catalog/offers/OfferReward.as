package com.sulake.habbo.catalog.offers
{
   public class OfferReward
   {
      
      private var _name:String;
      
      private var _SafeStr_2707:String;
      
      private var _SafeStr_2592:int;
      
      public function OfferReward(param1:String, param2:String, param3:int)
      {
         super();
         _name = param1;
         _SafeStr_2707 = param2;
         _SafeStr_2592 = param3;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get contentType() : String
      {
         return _SafeStr_2707;
      }
      
      public function get classId() : int
      {
         return _SafeStr_2592;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2592 = "_-P5"
 * @identifier _SafeStr_2707 = "_-U1K"
 */
