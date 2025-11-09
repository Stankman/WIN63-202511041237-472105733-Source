package com.sulake.habbo.catalog.recycler
{
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_5964;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.utils.getTimer;
   
   public class RecyclerLogic implements IRecycler
   {
      
      private static const STATUS_OFF:int = 0;
      
      private static const STATUS_READY:int = 1;
      
      private static const STATUS_WAITING_FOR_SERVER:int = 2;
      
      private var _localStatus:int = 0;
      
      private var _systemStatus:int;
      
      private var _SafeStr_9319:int;
      
      private var _SafeStr_6657:Array = [];
      
      private var _catalog:HabboCatalog;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _SafeStr_6543:IRecyclerVisualization;
      
      private var _SafeStr_2668:Array;
      
      private var _SafeStr_7855:Function;
      
      private var _SafeStr_7877:int;
      
      public function RecyclerLogic(param1:HabboCatalog, param2:_SafeCls_4295)
      {
         super();
         _catalog = param1;
         _windowManager = param2;
         _SafeStr_7877 = param1.getInteger("recycler.number_of_slots",5);
      }
      
      private function get statusActive() : Boolean
      {
         return _localStatus != 0;
      }
      
      private function get systemActive() : Boolean
      {
         return _systemStatus != 2;
      }
      
      private function get ready() : Boolean
      {
         return active && _localStatus == 1;
      }
      
      public function get active() : Boolean
      {
         return statusActive && systemActive;
      }
      
      public function get numberOfSlots() : int
      {
         return _SafeStr_7877;
      }
      
      public function dispose() : void
      {
         _SafeStr_6657 = null;
         _catalog = null;
         _windowManager = null;
         _SafeStr_7855 = null;
      }
      
      public function init(param1:IRecyclerVisualization = null) : void
      {
         _localStatus = 2;
         _SafeStr_6657 = new Array(_SafeStr_7877);
         if(param1 == null)
         {
            return;
         }
         _SafeStr_6543 = param1;
         _catalog.getRecyclerStatus();
      }
      
      public function activate() : void
      {
         if(systemActive)
         {
            _localStatus = 1;
         }
      }
      
      public function cancel() : void
      {
         _catalog.setupInventoryForRecycler(false);
         releaseAllSlots();
         _localStatus = 0;
      }
      
      public function releaseAllSlots() : void
      {
         var _loc1_:int = 0;
         if(!ready)
         {
            return;
         }
         _loc1_ = 0;
         while(_loc1_ < _SafeStr_7877)
         {
            if(_SafeStr_6657[_loc1_] != null)
            {
               _catalog.returnInventoryFurniFromRecycler(_SafeStr_6657[_loc1_].id);
               _SafeStr_6657[_loc1_] = null;
            }
            _loc1_ += 1;
         }
         updateRecyclerSlots();
         updateRecyclerButton();
      }
      
      public function empty() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _SafeStr_7877)
         {
            releaseSlot(_loc1_);
            _loc1_++;
         }
         updateRecyclerSlots();
         updateRecyclerButton();
      }
      
      public function secondsToWait() : int
      {
         if(_systemStatus == 3)
         {
            return Math.max(0,int(Math.ceil((_SafeStr_9319 - getTimer()) / 1000)));
         }
         return 0;
      }
      
      public function setNextRecycleAllowedTimestamp(param1:int) : void
      {
         _SafeStr_9319 = param1;
         if(_SafeStr_9319 > getTimer())
         {
            _systemStatus = 3;
         }
      }
      
      public function setSystemStatus(param1:int, param2:int) : void
      {
         _systemStatus = param1;
         setNextRecycleAllowedTimestamp(getTimer() + param2 * 1000);
         if(!systemActive)
         {
            if(_SafeStr_6543 == null || _SafeStr_6543.disposed)
            {
               return;
            }
            _SafeStr_6543.updateUI();
            return;
         }
         _localStatus = 1;
         if(_SafeStr_6543 == null || _SafeStr_6543.disposed)
         {
            return;
         }
         _SafeStr_6543.updateUI();
         _catalog.setupInventoryForRecycler(_systemStatus != 2);
         verifyRoomSessionStatus();
         updateRecyclerSlots();
         updateRecyclerButton();
      }
      
      public function setFinished(param1:int, param2:int) : void
      {
         var status:int = param1;
         var prizeId:int = param2;
         if(!statusActive)
         {
            return;
         }
         _localStatus = 1;
         if(!systemActive)
         {
            return;
         }
         switch(status - 1)
         {
            case 0:
               if(_SafeStr_6543 != null)
               {
                  _SafeStr_6543.updateUI();
               }
               break;
            case 1:
               _SafeCls_48.log("* Recycler finished with FAILURE");
               _windowManager.alert("${generic.alert.title}","${recycler.info.closed}",0,function(param1:_SafeCls_5964, param2:_SafeCls_5966):void
               {
                  param1.dispose();
               });
               if(_SafeStr_6543 != null)
               {
                  _SafeStr_6543.updateUI();
               }
         }
         releaseAllSlots();
      }
      
      public function getSlotContent(param1:int) : FurniSlotItem
      {
         if(_SafeStr_6657 == null)
         {
            return null;
         }
         if(param1 >= _SafeStr_6657.length)
         {
            return null;
         }
         return _SafeStr_6657[param1];
      }
      
      public function placeObjectAtSlot(param1:int, param2:int, param3:int, param4:int, param5:String, param6:Boolean = false) : void
      {
         var oldObjectData:FurniSlotItem;
         var newSlotId:int;
         var itemId:int;
         var slotId:int = param1;
         var id:int = param2;
         var category:int = param3;
         var typeId:int = param4;
         var xxxExtra:String = param5;
         var findNewSlotId:Boolean = param6;
         if(!ready)
         {
            return;
         }
         if(!findNewSlotId)
         {
            oldObjectData = _SafeStr_6657[slotId];
            if(oldObjectData != null)
            {
               releaseSlot(slotId);
            }
         }
         else if(_SafeStr_6657.length > 0)
         {
            oldObjectData = _SafeStr_6657[0];
            newSlotId = 0;
            while(oldObjectData != null && newSlotId < _SafeStr_7877)
            {
               oldObjectData = _SafeStr_6657[newSlotId];
               if(oldObjectData != null)
               {
                  newSlotId = newSlotId + 1;
               }
            }
            if(oldObjectData != null)
            {
               return;
            }
            slotId = newSlotId;
         }
         itemId = _catalog.requestInventoryFurniToRecycler();
         if(itemId == 0)
         {
            _windowManager.alert("${generic.alert.title}","${recycler.alert.non.recyclable}",0,function(param1:_SafeCls_5964, param2:_SafeCls_5966):void
            {
               param1.dispose();
            });
            return;
         }
         _SafeStr_6657[slotId] = new FurniSlotItem(itemId,category,typeId,xxxExtra);
         updateRecyclerSlots();
         updateRecyclerButton();
      }
      
      public function releaseSlot(param1:int) : void
      {
         if(!ready)
         {
            return;
         }
         if(_SafeStr_6657[param1] == null)
         {
            return;
         }
         if(!_catalog.returnInventoryFurniFromRecycler(_SafeStr_6657[param1].id))
         {
            return;
         }
         _SafeStr_6657[param1] = null;
         updateRecyclerSlots();
         updateRecyclerButton();
      }
      
      public function executeRecycler() : void
      {
         if(!isReadyToRecycle())
         {
            return;
         }
         _localStatus = 2;
         updateRecyclerButton();
         var _loc3_:Array = [];
         var _loc1_:int = 0;
         if(0 >= _SafeStr_6657.length)
         {
            _catalog.sendRecycleItems(_loc3_);
            _SafeStr_6543.updateUI();
            return;
         }
         var _loc2_:FurniSlotItem = _SafeStr_6657[0];
      }
      
      public function isReadyToRecycle() : Boolean
      {
         if(!ready || !_catalog.privateRoomSessionActive)
         {
            return false;
         }
         if(isTradingActive())
         {
            _windowManager.alert("${generic.alert.title}","${recycler.alert.trading}",0,function(param1:_SafeCls_5964, param2:_SafeCls_5966):void
            {
               param1.dispose();
            });
            return false;
         }
         return isPoolFull();
      }
      
      public function get ducketCost() : int
      {
         return _catalog.getInteger("recycler.ducket_cost",0);
      }
      
      public function hasEnoughDuckets() : Boolean
      {
         return _catalog.getPurse().getActivityPointsForType(0) >= ducketCost;
      }
      
      public function get timeout() : int
      {
         return _catalog.getInteger("recycler.timeout_seconds",10);
      }
      
      public function setRoomSessionActive(param1:Boolean) : void
      {
         if(param1 == false)
         {
            empty();
            verifyRoomSessionStatus();
         }
         updateRecyclerButton();
      }
      
      private function verifyRoomSessionStatus() : void
      {
         if(!_catalog.privateRoomSessionActive && ready)
         {
            _windowManager.alert("${generic.alert.title}","${recycler.alert.privateroom}",0,function(param1:_SafeCls_5964, param2:_SafeCls_5966):void
            {
               param1.dispose();
            });
         }
      }
      
      private function updateRecyclerSlots() : void
      {
         if(_SafeStr_6543 == null || !statusActive)
         {
            return;
         }
         _SafeStr_6543.updateSlots();
      }
      
      private function updateRecyclerButton() : void
      {
         if(_SafeStr_6543 == null || !statusActive)
         {
            return;
         }
         _SafeStr_6543.updateRecycleButton();
      }
      
      private function isPoolFull() : Boolean
      {
         var _loc1_:int = 0;
         if(_SafeStr_6657 == null)
         {
            return false;
         }
         if(_SafeStr_6657.length < _SafeStr_7877)
         {
            return false;
         }
         _loc1_ = 0;
         while(_loc1_ < _SafeStr_6657.length)
         {
            if(_SafeStr_6657[_loc1_] == null)
            {
               return false;
            }
            _loc1_++;
         }
         return true;
      }
      
      private function isTradingActive() : Boolean
      {
         return _catalog.tradingActive;
      }
      
      public function storePrizeTable(param1:Array) : void
      {
         _SafeStr_2668 = [];
         var _loc3_:int = 0;
         while(0 < param1.length)
         {
            var _loc2_:PrizeLevelContainer = new PrizeLevelContainer(param1[0],_catalog);
            _SafeStr_2668.push(null);
            _loc3_++;
         }
         if(_SafeStr_7855 != null)
         {
            _SafeStr_7855(_SafeStr_2668);
            _SafeStr_7855 = null;
         }
      }
      
      public function getPrizeTable(param1:Function) : Array
      {
         if(_SafeStr_2668 == null)
         {
            _SafeStr_7855 = param1;
            _catalog.getRecyclerPrizes();
            return null;
         }
         return _SafeStr_2668;
      }
      
      public function get recyclerDisabled() : Boolean
      {
         return !systemActive;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5964 = "_-H1p"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeStr_2668 = "_-Mm"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_6657 = "_-B1w"
 * @identifier _SafeStr_7855 = "_-5w"
 * @identifier _SafeStr_7877 = "_-O2V"
 * @identifier _SafeStr_9319 = "_-XC"
 */
