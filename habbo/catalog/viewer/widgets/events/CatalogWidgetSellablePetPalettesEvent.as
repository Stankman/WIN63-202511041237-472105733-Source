package com.sulake.habbo.catalog.viewer.widgets.events
{
   import flash.events.Event;
   
   public class CatalogWidgetSellablePetPalettesEvent extends Event
   {
      
      private var _SafeStr_2574:String;
      
      private var _SafeStr_2462:Array;
      
      public function CatalogWidgetSellablePetPalettesEvent(param1:String, param2:Array, param3:Boolean = false, param4:Boolean = false)
      {
         super("SELLABLE_PET_PALETTES",param3,param4);
         _SafeStr_2574 = param1;
         _SafeStr_2462 = param2;
      }
      
      public function get productCode() : String
      {
         return _SafeStr_2574;
      }
      
      public function get sellablePalettes() : Array
      {
         if(_SafeStr_2462 != null)
         {
            return _SafeStr_2462.slice();
         }
         return [];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2462 = "_-s1E"
 * @identifier _SafeStr_2574 = "_-32J"
 */
