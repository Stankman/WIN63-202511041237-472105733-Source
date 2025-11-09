package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.habbo.catalog.recycler.DealPrizeContainer;
   import com.sulake.habbo.catalog.recycler.IRecycler;
   import com.sulake.habbo.catalog.recycler.PrizeContainer;
   import com.sulake.habbo.catalog.recycler.PrizeLevelContainer;
   import com.sulake.habbo.catalog.recycler.RecycleRewardDisplayWrapper;
   import com.sulake.habbo.catalog.viewer.IItemGrid;
   import com.sulake.habbo.catalog.viewer._SafeCls_6141;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.window.widgets._SafeCls_6025;
   import flash.events.TimerEvent;
   
   public class RecyclerPrizesCatalogWidget extends CatalogWidget implements _SafeCls_6184, IItemGrid
   {
      
      private static const STAR_LEVELS:Array = ["bronze","silver","gold","diamond","ruby","pink","green","grey"];
      
      private var _SafeStr_2668:Array;
      
      private var _itemList:IItemListWindow;
      
      private var _gridItemLayout:XML;
      
      private var _levelItemLayout:XML;
      
      private var _SafeStr_6922:_SafeCls_6141;
      
      public function RecyclerPrizesCatalogWidget(param1:_SafeCls_5986)
      {
         super(param1);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _SafeStr_2668 = null;
         _itemList = null;
         _gridItemLayout = null;
         _levelItemLayout = null;
         _SafeStr_6922 = null;
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         _itemList = _window.findChildByName("itemList") as IItemListWindow;
         var _loc2_:XmlAsset = page.viewer.catalog.assets.getAssetByName("gridItem") as XmlAsset;
         _gridItemLayout = null.content as XML;
         _loc2_ = page.viewer.catalog.assets.getAssetByName("recyclerPrizesWidgetLevelItem") as XmlAsset;
         _levelItemLayout = null.content as XML;
         var _loc1_:Array = recycler.getPrizeTable(onPrizesReceived);
         if(_loc1_ != null)
         {
            onPrizesReceived(_loc1_);
         }
         return true;
      }
      
      private function onPrizesReceived(param1:Array) : void
      {
         if(param1 == null)
         {
            return;
         }
         _SafeStr_2668 = param1;
         populateItemGrid();
         if(_SafeStr_2668.length > 0 && _SafeStr_2668[0].prizes.length > 0)
         {
            select(_SafeStr_2668[0].prizes[0] as _SafeCls_6141,false);
         }
      }
      
      private function populateItemGrid(param1:TimerEvent = null) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _SafeStr_2668.length)
         {
            createLevelItem(_SafeStr_2668[_loc2_]);
            _loc2_++;
         }
      }
      
      private function createLevelItem(param1:PrizeLevelContainer) : void
      {
         var _loc5_:int = 0;
         var _loc6_:PrizeContainer = null;
         var _loc3_:_SafeCls_5986 = page.viewer.catalog.windowManager.buildFromXML(_levelItemLayout) as _SafeCls_5986;
         _itemList.addListItem(_loc3_);
         var _loc4_:_SafeCls_5959 = _loc3_.findChildByName("level_title");
         _loc4_.caption = page.viewer.catalog.localization.getLocalization("recycler.prizes.category." + param1.prizeLevelId);
         _loc4_ = _loc3_.findChildByName("level_chances");
         if(param1.prizeLevelId == 1)
         {
            _loc4_.visible = false;
         }
         else
         {
            _loc4_.visible = true;
            _loc4_.caption = page.viewer.catalog.localization.getLocalizationWithParams("recycler.prizes.odds","","odds","1:" + param1.probabilityDenominator);
         }
         _loc3_.findChildByName("level_splitter").visible = param1.prizeLevelId > 1;
         IStaticBitmapWrapperWindow(_loc3_.findChildByName("star_icon")).assetUri = "star_small_" + STAR_LEVELS[param1.prizeLevelId - 1];
         var _loc2_:IItemGridWindow = _loc3_.findChildByName("itemGrid") as IItemGridWindow;
         _loc5_ = 0;
         while(_loc5_ < param1.prizes.length)
         {
            _loc6_ = param1.prizes[_loc5_];
            createPrizeItem(_loc6_,_loc2_);
            _loc5_++;
         }
      }
      
      private function createPrizeItem(param1:PrizeContainer, param2:IItemGridWindow) : void
      {
         if(param1 == null || param2 == null || Boolean(param2.disposed))
         {
            return;
         }
         var _loc3_:_SafeCls_5986 = page.viewer.catalog.windowManager.buildFromXML(_gridItemLayout) as _SafeCls_5986;
         _loc3_.findChildByName("clubLevelIcon").visible = false;
         param1.view = _loc3_;
         param1.grid = this;
         param1.setIcon(page.viewer.roomEngine);
         param2.addGridItem(_loc3_);
         param2.height = param2.scrollableRegion.height;
         if(param1 is DealPrizeContainer)
         {
            param2.width = param2.scrollableRegion.width;
         }
      }
      
      public function select(param1:_SafeCls_6141, param2:Boolean) : void
      {
         if(param1 == null)
         {
            return;
         }
         if(_SafeStr_6922 != null)
         {
            _SafeStr_6922.deactivate();
         }
         _SafeStr_6922 = param1;
         param1.activate();
         var _loc3_:_SafeCls_5986 = window.findChildByName("productView") as _SafeCls_5986;
         var _loc5_:PrizeContainer = param1 as PrizeContainer;
         var _loc4_:String = "";
         viewProduct(page.viewer.roomEngine,_loc3_,_loc5_.productItemType,_loc5_.productItemTypeId,_loc5_.title,_loc4_);
      }
      
      public function viewProduct(param1:IRoomEngine, param2:_SafeCls_5986, param3:String, param4:int, param5:String, param6:String) : void
      {
         var _loc7_:_SafeCls_6062 = param2.findChildByName("product_viewer") as _SafeCls_6062;
         var _loc8_:_SafeCls_6025 = _loc7_.widget as _SafeCls_6025;
         _loc8_.productInfo = new RecycleRewardDisplayWrapper(param3,param4);
         param2.findChildByName("ctlg_product_name").caption = param5;
         param2.findChildByName("ctlg_description").caption = param6 ? param6 : "";
      }
      
      public function startDragAndDrop(param1:_SafeCls_6141) : Boolean
      {
         return false;
      }
      
      private function get recycler() : IRecycler
      {
         return page.viewer.catalog.getRecycler();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6025 = "_-32z"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6141 = "_-z1f"
 * @identifier _SafeCls_6184 = "_-HU"
 * @identifier _SafeStr_2668 = "_-Mm"
 * @identifier _SafeStr_6922 = "_-e1Y"
 */
