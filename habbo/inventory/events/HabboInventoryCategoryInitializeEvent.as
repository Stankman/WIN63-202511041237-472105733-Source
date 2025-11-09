package com.sulake.habbo.inventory.events
{
   import flash.events.Event;
   
   public class HabboInventoryCategoryInitializeEvent extends Event
   {
      
      public static const HABBO_INVENTORY_CATEGORY_INITIALIZED:String = "HABBO_INVENTORY_CATEGORY_INITIALIZED";
      
      private var _SafeStr_2537:String;
      
      public function HabboInventoryCategoryInitializeEvent(param1:String, param2:Boolean = false, param3:Boolean = false)
      {
         super("HABBO_INVENTORY_CATEGORY_INITIALIZED",param2,param3);
         _SafeStr_2537 = param1;
      }
      
      public function get category() : String
      {
         return _SafeStr_2537;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2537 = "_-mx"
 */
