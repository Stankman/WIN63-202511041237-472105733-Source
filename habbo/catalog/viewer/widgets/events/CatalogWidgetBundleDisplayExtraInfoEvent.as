package com.sulake.habbo.catalog.viewer.widgets.events
{
   import com.sulake.habbo.catalog.viewer.widgets.bundlepurchaseinfodisplay.ExtraInfoItemData;
   import flash.events.Event;
   
   public class CatalogWidgetBundleDisplayExtraInfoEvent extends Event
   {
      
      public static const RESET:String = "CWPPEIE_RESET";
      
      public static const HIDE:String = "CWPPEIE_HIDE";
      
      public static const ITEM_CLICKED:String = "CWPPEIE_ITEM_CLICKED";
      
      private var _SafeStr_2485:int;
      
      private var _SafeStr_2158:ExtraInfoItemData;
      
      public function CatalogWidgetBundleDisplayExtraInfoEvent(param1:String, param2:ExtraInfoItemData = null, param3:int = -1)
      {
         super(param1);
         _SafeStr_2485 = param3;
         _SafeStr_2158 = param2;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get data() : ExtraInfoItemData
      {
         return _SafeStr_2158;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2158 = "_-G1A"
 * @identifier _SafeStr_2485 = "_-O1N"
 */
