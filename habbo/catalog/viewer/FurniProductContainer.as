package com.sulake.habbo.catalog.viewer
{
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_5979;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.habbo.room._SafeCls_6123;
   import com.sulake.habbo.session.furniture._SafeCls_5982;
   
   public class FurniProductContainer extends ProductContainer
   {
      
      private var _SafeStr_6987:_SafeCls_5982;
      
      public function FurniProductContainer(param1:_SafeCls_5979, param2:Vector.<_SafeCls_6006>, param3:HabboCatalog, param4:_SafeCls_5982)
      {
         super(param1,param2,param3);
         _SafeStr_6987 = param4;
      }
      
      override public function initProductIcon(param1:IRoomEngine, param2:IStuffData = null) : void
      {
         var _loc3_:_SafeCls_6123 = null;
         switch(_SafeStr_6987.type)
         {
            case "s":
               _loc3_ = catalog.roomEngine.getFurnitureIcon(_SafeStr_6987.id,this);
               break;
            case "i":
               _loc3_ = catalog.roomEngine.getWallItemIcon(_SafeStr_6987.id,this);
         }
         if(_loc3_)
         {
            setIconImage(_loc3_.data,true);
         }
      }
      
      override public function activate() : void
      {
         super.activate();
         if(_SafeStr_6987.rentOfferId > -1 && catalog.catalogType != "BUILDERS_CLUB")
         {
            catalog.sendGetProductOffer(_SafeStr_6987.rentOfferId);
         }
         else
         {
            catalog.sendGetProductOffer(_SafeStr_6987.purchaseOfferId);
         }
      }
      
      override public function get isLazy() : Boolean
      {
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5979 = "_-s1F"
 * @identifier _SafeCls_5982 = "_-111"
 * @identifier _SafeCls_6006 = "_-Gs"
 * @identifier _SafeCls_6123 = "_-d1X"
 * @identifier _SafeStr_6987 = "_-v1w"
 */
