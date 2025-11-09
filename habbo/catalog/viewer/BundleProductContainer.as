package com.sulake.habbo.catalog.viewer
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_5979;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.IStuffData;
   import flash.display.BitmapData;
   
   public class BundleProductContainer extends ProductContainer implements IItemGrid
   {
      
      private var _SafeStr_8218:BitmapData;
      
      public function BundleProductContainer(param1:_SafeCls_5979, param2:Vector.<_SafeCls_6006>, param3:HabboCatalog)
      {
         super(param1,param2,param3);
         var _loc4_:BitmapDataAsset = param3.assets.getAssetByName("ctlg_pic_deal_icon_narrow") as BitmapDataAsset;
         if(_loc4_ != null)
         {
            _SafeStr_8218 = _loc4_.content as BitmapData;
         }
         else
         {
            _SafeStr_8218 = new BitmapData(1,1,true,16777215);
         }
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         _SafeStr_8218 = null;
         super.dispose();
      }
      
      override public function initProductIcon(param1:IRoomEngine, param2:IStuffData = null) : void
      {
         setIconImage(_SafeStr_8218.clone(),true);
      }
      
      public function populateItemGrid(param1:IItemGridWindow, param2:XML) : void
      {
         var _loc7_:_SafeCls_5986 = null;
         var _loc3_:_SafeCls_5959 = null;
         var _loc6_:BitmapData = null;
         var _loc4_:_SafeCls_5986 = catalog.windowManager.buildFromXML(param2) as _SafeCls_5986;
         for each(var _loc5_ in offer.productContainer.products)
         {
            if(_loc5_.productType != "b")
            {
               _loc7_ = _loc4_.clone() as _SafeCls_5986;
               _loc3_ = _loc7_.findChildByName("clubLevelIcon");
               if(_loc3_ != null)
               {
                  _loc3_.visible = false;
               }
               param1.addGridItem(_loc7_);
               _loc5_.view = _loc7_;
               _loc6_ = _loc5_.initIcon(this);
               if(_loc6_ != null)
               {
                  _loc6_.dispose();
               }
               _loc5_.grid = this;
            }
         }
      }
      
      public function setBundleCounter(param1:int) : void
      {
         var _loc2_:_SafeCls_5959 = _SafeStr_6543.findChildByName("bundleCounter") as ITextWindow;
         if(_loc2_ != null)
         {
            _loc2_.caption = param1.toString();
         }
      }
      
      public function select(param1:_SafeCls_6141, param2:Boolean) : void
      {
         _SafeCls_48.log("Product Bundle, select item: " + param1);
      }
      
      public function startDragAndDrop(param1:_SafeCls_6141) : Boolean
      {
         return false;
      }
      
      override public function set view(param1:_SafeCls_5986) : void
      {
         super.view = param1;
         setBundleCounter(999);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5979 = "_-s1F"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6006 = "_-Gs"
 * @identifier _SafeCls_6141 = "_-z1f"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_8218 = "_-11v"
 */
