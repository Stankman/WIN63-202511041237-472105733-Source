package com.sulake.habbo.inventory.recycler
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.inventory.HabboInventory;
   import com.sulake.habbo.inventory.IInventoryModel;
   import com.sulake.habbo.inventory.furni.FurniModel;
   import com.sulake.habbo.inventory.items._SafeCls_6011;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.window._SafeCls_4295;
   
   public class RecyclerModel implements IInventoryModel
   {
      
      public static const STATE_READY:uint = 0;
      
      public static const STATE_ACTIVE:uint = 1;
      
      private var _inventory:HabboInventory;
      
      private var _SafeStr_7240:_SafeCls_55;
      
      private var _roomEngine:IRoomEngine;
      
      private var _communication:_SafeCls_59;
      
      private var _localization:_SafeCls_52;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_2202:Boolean = false;
      
      private var _SafeStr_2288:uint = 0;
      
      private var _itemList:_SafeCls_58;
      
      public function RecyclerModel(param1:HabboInventory, param2:_SafeCls_4295, param3:_SafeCls_59, param4:_SafeCls_55, param5:IRoomEngine, param6:_SafeCls_52)
      {
         super();
         _inventory = param1;
         _communication = param3;
         _SafeStr_7240 = param4;
         _roomEngine = param5;
         _localization = param6;
      }
      
      public function get running() : Boolean
      {
         return _SafeStr_2288 == 1;
      }
      
      public function get state() : uint
      {
         return _SafeStr_2288;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function set state(param1:uint) : void
      {
         _SafeStr_2288 = param1;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            _inventory = null;
            _communication = null;
            _SafeStr_7240 = null;
            _roomEngine = null;
            _localization = null;
            _disposed = true;
         }
         stopRecycler();
      }
      
      public function startRecycler() : void
      {
         if(_inventory == null || _inventory.furniModel == null)
         {
            return;
         }
         _SafeStr_2288 = 1;
         _itemList = new _SafeCls_58();
         _inventory.furniModel.showRecyclable(true);
      }
      
      public function stopRecycler() : void
      {
         if(_itemList == null || _inventory == null || _inventory.furniModel == null)
         {
            return;
         }
         _SafeStr_2288 = 0;
         _inventory.furniModel.showRecyclable(false);
         var _loc2_:int = 0;
         while(0 < _itemList.length)
         {
            var _loc1_:int = _itemList.getKey(0);
            _inventory.furniModel.removeLockFrom(0);
            _loc2_++;
         }
         _itemList = null;
      }
      
      public function lockSelectedFurni() : int
      {
         if(_itemList == null || _inventory == null || _inventory.furniModel == null)
         {
            return 0;
         }
         var _loc1_:_SafeCls_6011 = _inventory.furniModel.requestSelectedFurniToRecycler();
         if(_loc1_ == null)
         {
            return 0;
         }
         if(_itemList.getValue(_loc1_.id) == null)
         {
            _itemList.add(_loc1_.id,_loc1_);
         }
         return _loc1_.id;
      }
      
      public function releaseFurni(param1:int) : Boolean
      {
         if(_itemList == null)
         {
            return true;
         }
         var _loc2_:_SafeCls_6011 = _itemList.getValue(param1);
         if(_loc2_ == null)
         {
            return false;
         }
         var _loc3_:FurniModel = _inventory.furniModel;
         if(_loc3_ == null)
         {
            return false;
         }
         _loc3_.removeLockFrom(param1);
         _itemList.remove(param1);
         return true;
      }
      
      public function getOwnItemsInRecycler() : Array
      {
         var _loc2_:int = 0;
         var _loc1_:Array = [];
         if(_itemList == null)
         {
            return [];
         }
         _loc2_ = 0;
         while(_loc2_ < _itemList.length)
         {
            _loc1_.push(_itemList.getKey(_loc2_));
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function closingInventoryView() : void
      {
      }
      
      public function requestInitialization() : void
      {
      }
      
      public function categorySwitch(param1:String) : void
      {
      }
      
      public function subCategorySwitch(param1:String) : void
      {
      }
      
      public function getWindowContainer() : _SafeCls_5986
      {
         return null;
      }
      
      public function updateView() : void
      {
      }
      
      public function selectItemById(param1:String) : void
      {
         _SafeCls_48.log("NOT SUPPORTED: MARKETPLACE SELECT BY ID");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6011 = "_-zr"
 * @identifier _SafeStr_2202 = "_-A1C"
 * @identifier _SafeStr_2288 = "_-6c"
 * @identifier _SafeStr_7240 = "_-825"
 */
