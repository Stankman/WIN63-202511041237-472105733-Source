package com.sulake.habbo.catalog.purchase
{
   import _SafePkg_168._SafeCls_418;
   import _SafePkg_1351._SafeCls_1442;
   
   public class GiftWrappingConfiguration
   {
      
      private var _SafeStr_3535:Boolean = false;
      
      private var _SafeStr_3250:int;
      
      private var _SafeStr_2867:Array;
      
      private var _SafeStr_2857:Array;
      
      private var _SafeStr_2901:Array;
      
      private var _SafeStr_2872:Array;
      
      public function GiftWrappingConfiguration(param1:_SafeCls_418)
      {
         super();
         if(param1 == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1442 = param1.getParser();
         if(_loc2_ == null)
         {
            return;
         }
         _SafeStr_3535 = _loc2_.isWrappingEnabled;
         _SafeStr_3250 = _loc2_.wrappingPrice;
         _SafeStr_2867 = _loc2_.stuffTypes;
         _SafeStr_2857 = _loc2_.boxTypes;
         _SafeStr_2901 = _loc2_.ribbonTypes;
         _SafeStr_2872 = _loc2_.defaultStuffTypes;
      }
      
      public function get isEnabled() : Boolean
      {
         return _SafeStr_3535;
      }
      
      public function get price() : int
      {
         return _SafeStr_3250;
      }
      
      public function get stuffTypes() : Array
      {
         return _SafeStr_2867;
      }
      
      public function get boxTypes() : Array
      {
         return _SafeStr_2857;
      }
      
      public function get ribbonTypes() : Array
      {
         return _SafeStr_2901;
      }
      
      public function get defaultStuffTypes() : Array
      {
         return _SafeStr_2872;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_418 = "_-f1U"
 * @identifier _SafeCls_1442 = "_-CE"
 * @identifier _SafePkg_168 = "_-41m"
 * @identifier _SafePkg_1351 = "_-VT"
 * @identifier _SafeStr_2857 = "_-M13"
 * @identifier _SafeStr_2867 = "_-DB"
 * @identifier _SafeStr_2872 = "_-KW"
 * @identifier _SafeStr_2901 = "_-ed"
 * @identifier _SafeStr_3250 = "_-Y1M"
 * @identifier _SafeStr_3535 = "_-X1s"
 */
