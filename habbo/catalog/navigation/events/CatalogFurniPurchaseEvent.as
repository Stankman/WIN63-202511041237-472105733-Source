package com.sulake.habbo.catalog.navigation.events
{
   import flash.events.Event;
   
   public class CatalogFurniPurchaseEvent extends Event
   {
      
      public static const CATALOG_FURNI_PURCHASE:String = "CATALOG_FURNI_PURCHASE";
      
      private var _SafeStr_2950:String;
      
      public function CatalogFurniPurchaseEvent(param1:String, param2:Boolean = false, param3:Boolean = false)
      {
         super("CATALOG_FURNI_PURCHASE",param2,param3);
         _SafeStr_2950 = param1;
      }
      
      public function get localizationId() : String
      {
         return _SafeStr_2950;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2950 = "_-D1R"
 */
