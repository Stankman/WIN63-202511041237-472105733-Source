package com.sulake.habbo.inventory
{
   import _SafePkg_290._SafeCls_289;
   import _SafePkg_290._SafeCls_721;
   import _SafePkg_1398._SafeCls_1908;
   import _SafePkg_232._SafeCls_719;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.inventory.enum._SafeCls_5981;
   import com.sulake.habbo.inventory.events.HabboUnseenItemsUpdatedEvent;
   import flash.events.IEventDispatcher;
   import flash.utils.Dictionary;
   
   public class UnseenItemTracker implements _SafeCls_6045
   {
      
      private var _communication:_SafeCls_59;
      
      private var _inventory:HabboInventory;
      
      private var _unseenItems:Dictionary;
      
      private var _SafeStr_2128:IEventDispatcher;
      
      public function UnseenItemTracker(param1:_SafeCls_59, param2:IEventDispatcher, param3:HabboInventory)
      {
         super();
         _communication = param1;
         _inventory = param3;
         _SafeStr_2128 = param2;
         _unseenItems = new Dictionary();
         _communication.addHabboConnectionMessageEvent(new _SafeCls_719(onUnseenItems));
      }
      
      public function dispose() : void
      {
         _communication = null;
         _unseenItems = null;
      }
      
      public function resetCategory(param1:int) : Boolean
      {
         if(getCount(param1) == 0)
         {
            return false;
         }
         delete _unseenItems[param1];
         sendResetCategoryMessage(param1);
         sendUpdateEvent();
         return true;
      }
      
      public function resetItems(param1:int, param2:Array) : Boolean
      {
         if(getCount(param1) == 0)
         {
            return false;
         }
         var _loc4_:Array = _unseenItems[param1];
         for each(var _loc3_ in param2)
         {
            _loc4_.splice(_loc4_.indexOf(_loc3_),1);
         }
         sendResetItemsMessage(param1,param2);
         sendUpdateEvent();
         return true;
      }
      
      public function resetCategoryIfEmpty(param1:int) : Boolean
      {
         if(getCount(param1) == 0)
         {
            delete _unseenItems[param1];
            sendResetCategoryMessage(param1);
            sendUpdateEvent();
            return true;
         }
         return false;
      }
      
      public function isUnseen(param1:int, param2:int) : Boolean
      {
         if(_unseenItems[param1] != null)
         {
            var _loc3_:Array = _unseenItems[param1];
            return null.indexOf(param2) >= 0;
         }
         return false;
      }
      
      public function removeUnseen(param1:int, param2:int) : Boolean
      {
         if(_unseenItems[param1] != null)
         {
            var _loc3_:Array = _unseenItems[param1];
            var _loc4_:int = int(null.indexOf(param2));
            if(_loc4_ >= 0)
            {
               null.splice(0,1);
               sendUpdateEvent();
               return true;
            }
         }
         return false;
      }
      
      public function getIds(param1:int) : Array
      {
         if(_unseenItems[param1] != null)
         {
            return _unseenItems[param1];
         }
         return [];
      }
      
      public function getCount(param1:int) : int
      {
         if(_unseenItems[param1] != null)
         {
            return (_unseenItems[param1] as Array).length;
         }
         return 0;
      }
      
      private function onUnseenItems(param1:_SafeCls_719) : void
      {
         var _loc2_:Boolean = false;
         var _loc5_:Array = null;
         var _loc3_:_SafeCls_1908 = param1.getParser();
         for each(var _loc4_ in _loc3_.getCategories())
         {
            _loc5_ = _loc3_.getItemsByCategory(_loc4_);
            addItems(_loc4_,_loc5_);
            if(_SafeCls_5981.INVENTORY_CATEGORIES.indexOf(_loc4_) >= 0)
            {
               _loc2_ = true;
            }
         }
         onUnseenItemsUpdate();
      }
      
      public function setUnseenItem(param1:int, param2:int) : void
      {
         addItems(param1,[param2]);
         onUnseenItemsUpdate();
      }
      
      private function onUnseenItemsUpdate() : void
      {
         if(_inventory.isInitialized)
         {
            _inventory.updateUnseenItemCounts();
            _inventory.furniModel.updateUnseenItemsThumbs();
            _inventory.petsModel.updateView();
            _inventory.botsModel.updateView();
         }
         sendUpdateEvent();
      }
      
      private function sendUpdateEvent() : void
      {
         var _loc2_:int = 0;
         var _loc1_:HabboUnseenItemsUpdatedEvent = new HabboUnseenItemsUpdatedEvent();
         var _loc3_:Array = _SafeCls_5981.INVENTORY_CATEGORIES;
         for each(var _loc4_ in _loc3_)
         {
            _loc2_ = getCount(_loc4_);
            _loc1_.setCategoryCount(_loc4_,_loc2_);
            if(_SafeCls_5981.INVENTORY_CATEGORIES.indexOf(_loc4_) >= 0)
            {
               _loc1_.inventoryCount += _loc2_;
            }
         }
         _SafeStr_2128.dispatchEvent(_loc1_);
      }
      
      private function addItems(param1:int, param2:Array) : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         if(param2 == null)
         {
            return;
         }
         if(_unseenItems[param1] == null)
         {
            _loc3_ = [];
            _unseenItems[param1] = _loc3_;
         }
         _loc3_ = _unseenItems[param1];
         for each(var _loc5_ in param2)
         {
            _loc4_ = int(_loc3_.indexOf(_loc5_));
            if(_loc4_ == -1)
            {
               _loc3_.push(_loc5_);
            }
         }
      }
      
      private function sendResetCategoryMessage(param1:int) : void
      {
         _communication.connection.send(new _SafeCls_721(param1));
      }
      
      private function sendResetItemsMessage(param1:int, param2:Array) : void
      {
         _communication.connection.send(new _SafeCls_289(param1,param2));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_289 = "_-42o"
 * @identifier _SafeCls_719 = "_-L1L"
 * @identifier _SafeCls_721 = "_-v1n"
 * @identifier _SafeCls_1908 = "_-8l"
 * @identifier _SafeCls_5981 = "_-RD"
 * @identifier _SafeCls_6045 = "_-41e"
 * @identifier _SafePkg_232 = "_-x9"
 * @identifier _SafePkg_290 = "_-D1E"
 * @identifier _SafePkg_1398 = "_-Vr"
 * @identifier _SafeStr_2128 = "_-125"
 */
