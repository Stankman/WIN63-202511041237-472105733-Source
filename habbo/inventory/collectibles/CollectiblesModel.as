package com.sulake.habbo.inventory.collectibles
{
   import _SafePkg_532._SafeCls_590;
   import _SafePkg_1413._SafeCls_2029;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.avatar._SafeCls_4301;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.inventory.HabboInventory;
   import com.sulake.habbo.inventory.IInventoryModel;
   import com.sulake.habbo.inventory.trading.TradingModel;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.events.Event;
   
   public class CollectiblesModel implements IInventoryModel
   {
      
      private var _SafeStr_2452:HabboInventory;
      
      private var _SafeStr_6543:CollectiblesView;
      
      private var _assets:_SafeCls_55;
      
      private var _communication:_SafeCls_59;
      
      private var _roomEngine:IRoomEngine;
      
      private var _catalog:IHabboCatalog;
      
      private var _disposed:Boolean = false;
      
      private var _isLoaded:Boolean;
      
      private var _items:_SafeCls_58;
      
      private var _SafeStr_8953:Boolean = false;
      
      private var _selected:CollectibleGroupedItem = null;
      
      public function CollectiblesModel(param1:HabboInventory, param2:_SafeCls_4295, param3:_SafeCls_59, param4:_SafeCls_55, param5:IRoomEngine, param6:IHabboCatalog, param7:_SafeCls_4301)
      {
         super();
         _SafeStr_2452 = param1;
         _assets = param4;
         _communication = param3;
         _roomEngine = param5;
         _catalog = param6;
         _items = new _SafeCls_58();
         _SafeStr_6543 = new CollectiblesView(this,param2,param4);
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_SafeStr_6543)
            {
               _SafeStr_6543.dispose();
               _SafeStr_6543 = null;
            }
            if(_items)
            {
               _items.dispose();
               _items = null;
            }
            _SafeStr_2452 = null;
            _catalog = null;
            _assets = null;
            _communication = null;
            _disposed = true;
         }
      }
      
      public function get controller() : HabboInventory
      {
         return _SafeStr_2452;
      }
      
      public function isListInitialized() : Boolean
      {
         return _isLoaded;
      }
      
      public function setListInitialized() : void
      {
         _isLoaded = true;
         _SafeStr_6543.updateState();
      }
      
      public function onTradeComplete() : void
      {
         _isLoaded = false;
         controller.setInventoryCategoryInit("collectibles",false);
         _SafeStr_6543.updateState();
      }
      
      public function get items() : _SafeCls_58
      {
         return _items;
      }
      
      public function initCollectibles(param1:_SafeCls_58) : void
      {
         var _loc6_:int = 0;
         var _loc2_:_SafeCls_2029 = null;
         var _loc3_:Array = param1.getKeys();
         var _loc7_:Array = _items.getKeys();
         var _loc4_:Vector.<_SafeCls_2029> = new Vector.<_SafeCls_2029>();
         var _loc5_:Vector.<_SafeCls_2029> = new Vector.<_SafeCls_2029>();
         for each(_loc6_ in _loc7_)
         {
            if(_loc3_.indexOf(_loc6_) == -1)
            {
               _loc2_ = _items.remove(_loc6_);
               if(_loc2_ != null)
               {
                  _loc4_.push(_loc2_);
               }
            }
         }
         for each(_loc6_ in _loc3_)
         {
            if(_loc7_.indexOf(_loc6_) == -1)
            {
               _loc2_ = param1.getValue(_loc6_);
               _items.add(_loc6_,_loc2_);
               _loc5_.push(_loc2_);
            }
         }
         _SafeStr_6543.initCollectibles(_loc5_,_loc4_);
         if(!controller.checkCategoryInitilization("collectibles"))
         {
            controller.setInventoryCategoryInit("collectibles");
            setListInitialized();
         }
      }
      
      public function requestAddTrading(param1:CollectibleGroupedItem, param2:int) : void
      {
         if(param1 == null)
         {
            return;
         }
         if(param2 < 1 || param2 > param1.unlockedAssetCount)
         {
            return;
         }
         var _loc3_:Vector.<Number> = param1.pop(param2);
         if(_loc3_.length < 1)
         {
            return;
         }
         controller.tradingModel.requestAddNftsToTrading(_loc3_);
      }
      
      public function updateItemLocks() : void
      {
         var _loc5_:CollectibleGroupedItem = null;
         _SafeStr_6543.unlockAll();
         var _loc3_:TradingModel = controller.tradingModel;
         if(_loc3_ == null || !_loc3_.running)
         {
            return;
         }
         var _loc4_:_SafeCls_58 = _loc3_.ownUserNftItems;
         for each(var _loc1_ in _loc4_.getValues())
         {
            _loc5_ = _SafeStr_6543.findGroupedItem(_loc1_.item,false);
            if(_loc5_ != null)
            {
               for each(var _loc2_ in _loc1_.assetIds)
               {
                  _loc5_.lockAsset(_loc2_);
               }
            }
         }
         _SafeStr_6543.updatePreview();
      }
      
      public function setSelected(param1:CollectibleGroupedItem) : void
      {
         if(param1 == _selected)
         {
            return;
         }
         if(_selected != null)
         {
            _selected.isSelected = false;
            _selected = null;
         }
         if(param1 != null)
         {
            param1.isSelected = true;
            _selected = param1;
         }
         _SafeStr_6543.updatePreview();
      }
      
      public function get selected() : CollectibleGroupedItem
      {
         return _selected;
      }
      
      public function requestInitialization() : void
      {
      }
      
      public function categorySwitch(param1:String) : void
      {
         if(param1 == "collectibles" && _SafeStr_2452.isVisible)
         {
            _SafeStr_2452.events.dispatchEvent(new Event("HABBO_INVENTORY_TRACKING_EVENT_COLLECTIBLES"));
            requestNftAssets();
            _SafeStr_6543.updateContainerVisibility();
         }
      }
      
      public function getWindowContainer() : _SafeCls_5986
      {
         return _SafeStr_6543.getWindowContainer();
      }
      
      public function closingInventoryView() : void
      {
         if(_SafeStr_6543.isVisible)
         {
            resetUnseenItems();
         }
      }
      
      public function subCategorySwitch(param1:String) : void
      {
         switch(param1)
         {
            case "trading":
               _SafeStr_8953 = false;
               if(_SafeStr_6543.isVisible)
               {
                  requestNftAssets();
               }
               break;
            case "empty":
               _SafeStr_6543.unlockAll();
         }
      }
      
      public function requestNftAssets() : void
      {
         if(!_SafeStr_8953)
         {
            _SafeStr_8953 = true;
            _communication.connection.send(new _SafeCls_590());
         }
      }
      
      public function updateView() : void
      {
         if(_SafeStr_6543 == null)
         {
            return;
         }
      }
      
      private function getItemById(param1:Number) : _SafeCls_2029
      {
         return _items[param1];
      }
      
      public function getGroupedItemById(param1:Number) : CollectibleGroupedItem
      {
         var _loc2_:_SafeCls_2029 = getItemById(param1);
         if(_loc2_ == null)
         {
            return null;
         }
         return _SafeStr_6543.findGroupedItem(_loc2_);
      }
      
      public function resetUnseenItems() : void
      {
         _SafeStr_2452.unseenItemTracker.resetCategory(7);
         _SafeStr_2452.updateUnseenItemCounts();
      }
      
      public function isUnseen(param1:int) : Boolean
      {
         return _SafeStr_2452.unseenItemTracker.isUnseen(5,param1);
      }
      
      public function selectItemById(param1:String) : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_590 = "_-j1"
 * @identifier _SafeCls_2029 = "_-3m"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4301 = "_-82z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafePkg_532 = "_-OB"
 * @identifier _SafePkg_1413 = "_-so"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_8953 = "_-jq"
 */
