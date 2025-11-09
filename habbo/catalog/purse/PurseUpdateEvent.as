package com.sulake.habbo.catalog.purse
{
   import flash.events.Event;
   
   public class PurseUpdateEvent extends Event
   {
      
      public static const _SafeStr_10449:String = "catalog_purse_update";
      
      public function PurseUpdateEvent(param1:Boolean = false, param2:Boolean = false)
      {
         super("catalog_purse_update",param1,param2);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_10449 = "_-Cz"
 */
