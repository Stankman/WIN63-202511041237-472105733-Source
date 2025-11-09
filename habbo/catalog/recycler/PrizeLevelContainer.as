package com.sulake.habbo.catalog.recycler
{
   import _SafePkg_573.PrizeLevelMessageData;
   import _SafePkg_573.PrizeMessageData;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.session.furniture._SafeCls_5982;
   
   public class PrizeLevelContainer
   {
      
      private var _SafeStr_3545:int;
      
      private var _SafeStr_2668:Array;
      
      private var _SafeStr_3668:int;
      
      public function PrizeLevelContainer(param1:PrizeLevelMessageData, param2:HabboCatalog)
      {
         super();
         _SafeStr_3545 = param1.prizeLevelId;
         _SafeStr_3668 = param1.probabilityDenominator;
         _SafeStr_2668 = [];
         var _loc4_:int = 0;
         while(0 < param1.prizes.length)
         {
            var _loc3_:PrizeMessageData = param1.prizes[0];
            if(null.isDeal)
            {
               var _loc6_:PrizeContainer = new DealPrizeContainer(null.subProducts,_SafeStr_3545,param2);
            }
            else
            {
               var _loc5_:_SafeCls_5982 = param2.getFurnitureData(null.productItemTypeId,null.productItemType);
               _loc6_ = new PrizeContainer(null.productItemType,null.productItemTypeId,null,_SafeStr_3545,param2);
            }
            _SafeStr_2668.push(null);
            _loc4_++;
         }
      }
      
      public function get prizeLevelId() : int
      {
         return _SafeStr_3545;
      }
      
      public function get prizes() : Array
      {
         return _SafeStr_2668;
      }
      
      public function get probabilityDenominator() : int
      {
         return _SafeStr_3668;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5982 = "_-111"
 * @identifier _SafePkg_573 = "_-c1J"
 * @identifier _SafeStr_2668 = "_-Mm"
 * @identifier _SafeStr_3545 = "_-W1T"
 * @identifier _SafeStr_3668 = "_-i1r"
 */
