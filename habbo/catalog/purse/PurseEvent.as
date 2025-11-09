package com.sulake.habbo.catalog.purse
{
   import flash.events.Event;
   
   public class PurseEvent extends Event
   {
      
      public static const CREDIT_BALANCE:String = "catalog_purse_credit_balance";
      
      public static const ACTIVITY_POINT_BALANCE:String = "catalog_purse_activity_point_balance";
      
      public static const _SafeStr_10614:String = "catalog_purse_emerald_balance";
      
      public static const SILVER_BALANCE:String = "catalog_purse_silver_balance";
      
      private var _SafeStr_3589:int;
      
      private var _SafeStr_2645:int;
      
      public function PurseEvent(param1:String, param2:int, param3:int, param4:Boolean = false, param5:Boolean = false)
      {
         super(param1,param4,param5);
         _SafeStr_3589 = param2;
         _SafeStr_2645 = param3;
      }
      
      public function get balance() : int
      {
         return _SafeStr_3589;
      }
      
      public function get activityPointType() : int
      {
         return _SafeStr_2645;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2645 = "_-K1s"
 * @identifier _SafeStr_3589 = "_-Wv"
 * @identifier _SafeStr_10614 = "_-9I"
 */
