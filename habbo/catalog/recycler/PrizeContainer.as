package com.sulake.habbo.catalog.recycler
{
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.session.furniture._SafeCls_5982;
   import com.sulake.habbo.session.product._SafeCls_6043;
   
   public class PrizeContainer extends PrizeGridItem
   {
      
      private var _SafeStr_3067:String;
      
      private var _SafeStr_3018:int;
      
      private var _SafeStr_9473:int;
      
      private var _SafeStr_6987:_SafeCls_5982;
      
      private var _SafeStr_10230:PrizeGridItem;
      
      public function PrizeContainer(param1:String, param2:int, param3:_SafeCls_5982, param4:int, param5:HabboCatalog)
      {
         super(param5);
         _SafeStr_3067 = param1;
         _SafeStr_3018 = param2;
         _SafeStr_6987 = param3;
         _SafeStr_9473 = param4;
      }
      
      public function setIcon(param1:IRoomEngine) : void
      {
         if(param1 == null)
         {
            return;
         }
         initProductIcon(param1,_SafeStr_3067,_SafeStr_3018);
      }
      
      public function get productItemType() : String
      {
         return _SafeStr_3067;
      }
      
      public function get productItemTypeId() : int
      {
         return _SafeStr_3018;
      }
      
      public function get gridItem() : PrizeGridItem
      {
         return _SafeStr_10230;
      }
      
      public function get oddsLevelId() : int
      {
         return _SafeStr_9473;
      }
      
      public function get title() : String
      {
         var _loc1_:_SafeCls_6043 = null;
         if(_SafeStr_6987 == null)
         {
            _loc1_ = null;
            if(_SafeStr_3067 == "chat_style")
            {
               _loc1_ = catalog.getProductData("chat_bubble_" + productItemTypeId);
            }
            return _loc1_ != null ? _loc1_.name : "";
         }
         return _SafeStr_6987.localizedName;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5982 = "_-111"
 * @identifier _SafeCls_6043 = "_-iC"
 * @identifier _SafeStr_3018 = "_-xj"
 * @identifier _SafeStr_3067 = "_-M1k"
 * @identifier _SafeStr_6987 = "_-v1w"
 * @identifier _SafeStr_9473 = "_-JE"
 * @identifier _SafeStr_10230 = "_-U1t"
 */
