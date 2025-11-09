package com.sulake.habbo.catalog.recycler
{
   import _SafePkg_573.PrizeMessageSubProduct;
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.session.furniture._SafeCls_5982;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class DealPrizeContainer extends PrizeContainer
   {
      
      private var _SafeStr_2833:Array;
      
      private var _SafeStr_9380:Array = [];
      
      private var _catalog:HabboCatalog;
      
      private var _gridItemLayout:XML;
      
      private var _SafeStr_8218:BitmapData;
      
      public function DealPrizeContainer(param1:Array, param2:int, param3:HabboCatalog)
      {
         _catalog = param3;
         _SafeStr_2833 = param1;
         while(0 < param1.length)
         {
            var _loc4_:PrizeMessageSubProduct = param1[0];
            var _loc7_:_SafeCls_5982 = param3.getFurnitureData(null.productItemTypeId,null.productItemType);
            _SafeStr_9380.push(null);
            _loc6_++;
         }
         var _loc8_:XmlAsset = param3.assets.getAssetByName("gridItem") as XmlAsset;
         _gridItemLayout = _loc8_.content as XML;
         var _loc5_:BitmapDataAsset = param3.assets.getAssetByName("ctlg_pic_deal_icon_narrow") as BitmapDataAsset;
         _SafeStr_8218 = BitmapData(_loc5_.content);
         super("deal",-1,null,param2,param3);
      }
      
      override public function setIcon(param1:IRoomEngine) : void
      {
         var _loc2_:_SafeCls_6139 = _SafeCls_6139(view.findChildByName("image"));
         _loc2_.bitmap = new BitmapData(_loc2_.width,_loc2_.height,true,0);
         _loc2_.bitmap.copyPixels(_SafeStr_8218,_SafeStr_8218.rect,new Point((_loc2_.width - _SafeStr_8218.width) / 2,(_loc2_.height - _SafeStr_8218.height) / 2));
         ITextWindow(view.findChildByName("bundleCounter")).text = _SafeStr_2833.length.toString();
      }
      
      override public function get title() : String
      {
         return "";
      }
      
      public function get subProducts() : Array
      {
         return _SafeStr_2833;
      }
      
      public function get furnitureDatas() : Array
      {
         return _SafeStr_9380;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5982 = "_-111"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafePkg_573 = "_-c1J"
 * @identifier _SafeStr_2833 = "_-V3"
 * @identifier _SafeStr_8218 = "_-11v"
 * @identifier _SafeStr_9380 = "_-x2"
 */
