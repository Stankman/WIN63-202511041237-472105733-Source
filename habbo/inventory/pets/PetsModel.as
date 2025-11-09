package com.sulake.habbo.inventory.pets
{
   import _SafePkg_184._SafeCls_944;
   import _SafePkg_601._SafeCls_1167;
   import _SafePkg_1391._SafeCls_1999;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.inventory.HabboInventory;
   import com.sulake.habbo.inventory.IInventoryModel;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.events.Event;
   
   public class PetsModel implements IInventoryModel
   {
      
      private var _SafeStr_2452:HabboInventory;
      
      private var _SafeStr_6543:PetsView;
      
      private var _assets:_SafeCls_55;
      
      private var _communication:_SafeCls_59;
      
      private var _roomEngine:IRoomEngine;
      
      private var _catalog:IHabboCatalog;
      
      private var _SafeStr_7081:_SafeCls_58;
      
      private var _SafeStr_8495:Boolean = false;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_9549:Boolean;
      
      public function PetsModel(param1:HabboInventory, param2:_SafeCls_4295, param3:_SafeCls_59, param4:_SafeCls_55, param5:IRoomEngine, param6:IHabboCatalog)
      {
         super();
         _SafeStr_2452 = param1;
         _assets = param4;
         _communication = param3;
         _roomEngine = param5;
         _roomEngine.events.addEventListener("REOE_PLACED",onObjectPlaced);
         _catalog = param6;
         _SafeStr_7081 = new _SafeCls_58();
         _SafeStr_6543 = new PetsView(this,param2,param4,param5);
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
            if(_roomEngine)
            {
               if(_roomEngine.events)
               {
                  _roomEngine.events.removeEventListener("REOE_PLACED",onObjectPlaced);
               }
               _roomEngine = null;
            }
            if(_SafeStr_7081)
            {
               _SafeStr_7081.dispose();
               _SafeStr_7081 = null;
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
         return _SafeStr_9549;
      }
      
      public function setListInitialized() : void
      {
         _SafeStr_9549 = true;
         _SafeStr_6543.updateState();
      }
      
      public function requestPetInventory() : void
      {
         if(_communication == null)
         {
            return;
         }
         var _loc1_:IConnection = _communication.connection;
         if(_loc1_ == null)
         {
            return;
         }
         _loc1_.send(new _SafeCls_1167());
      }
      
      public function get pets() : _SafeCls_58
      {
         return _SafeStr_7081;
      }
      
      public function addPet(param1:_SafeCls_1999) : void
      {
         if(_SafeStr_7081.add(param1.id,param1))
         {
            _SafeStr_6543.addPet(param1);
         }
         _SafeStr_6543.updateState();
      }
      
      public function updatePets(param1:_SafeCls_58) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Array = param1.getKeys();
         var _loc4_:Array = _SafeStr_7081.getKeys();
         _SafeStr_2452.setInventoryCategoryInit("pets");
         for each(_loc3_ in _loc4_)
         {
            if(_loc2_.indexOf(_loc3_) == -1)
            {
               _SafeStr_7081.remove(_loc3_);
               _SafeStr_6543.removePet(_loc3_);
            }
         }
         for each(_loc3_ in _loc2_)
         {
            if(_loc4_.indexOf(_loc3_) == -1)
            {
               _SafeStr_7081.add(_loc3_,param1.getValue(_loc3_));
               _SafeStr_6543.addPet(param1.getValue(_loc3_));
            }
         }
         setListInitialized();
      }
      
      public function removePet(param1:int) : void
      {
         _SafeStr_7081.remove(param1);
         _SafeStr_6543.removePet(param1);
         _SafeStr_6543.updateState();
      }
      
      public function requestInitialization() : void
      {
         requestPetInventory();
      }
      
      public function categorySwitch(param1:String) : void
      {
         if(param1 == "pets" && _SafeStr_2452.isVisible)
         {
            _SafeStr_2452.events.dispatchEvent(new Event("HABBO_INVENTORY_TRACKING_EVENT_PETS"));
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
      }
      
      public function placePetToRoom(param1:int, param2:Boolean = false) : Boolean
      {
         var _loc4_:int = 0;
         var _loc5_:_SafeCls_1999 = getPetById(param1);
         if(_loc5_ == null)
         {
            return false;
         }
         var _loc3_:String = null;
         if(_loc5_.typeId == 16)
         {
            if(_loc5_.level >= 7)
            {
               _loc3_ = "std";
            }
            else
            {
               _loc3_ = "grw" + _loc5_.level;
            }
         }
         if(_SafeStr_2452.roomSession.isRoomOwner)
         {
            _loc4_ = _loc5_.id * -1;
            _SafeStr_8495 = _roomEngine.initializeRoomObjectInsert("inventory",_loc4_,100,2,_loc5_.figureString,null,-1,-1,_loc3_);
            _SafeStr_2452.closeView();
            return _SafeStr_8495;
         }
         if(!_SafeStr_2452.roomSession.arePetsAllowed)
         {
            return false;
         }
         if(!param2)
         {
            _communication.connection.send(new _SafeCls_944(_loc5_.id,0,0));
         }
         return true;
      }
      
      public function updateView() : void
      {
         if(_SafeStr_6543 == null)
         {
            return;
         }
         _SafeStr_6543.update();
      }
      
      private function getPetById(param1:int) : _SafeCls_1999
      {
         for each(var _loc2_ in _SafeStr_7081)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function onObjectPlaced(param1:Event) : void
      {
         if(param1 == null)
         {
            return;
         }
         if(_SafeStr_8495 && param1.type == "REOE_PLACED")
         {
            _SafeStr_2452.showView();
            _SafeStr_8495 = false;
         }
      }
      
      public function get roomSession() : IRoomSession
      {
         return _SafeStr_2452.roomSession;
      }
      
      public function updatePetsAllowed() : void
      {
         _SafeStr_6543.update();
      }
      
      public function resetUnseenItems() : void
      {
         _SafeStr_2452.unseenItemTracker.resetCategory(3);
         _SafeStr_2452.updateUnseenItemCounts();
         _SafeStr_6543.update();
      }
      
      public function isUnseen(param1:int) : Boolean
      {
         return _SafeStr_2452.unseenItemTracker.isUnseen(3,param1);
      }
      
      public function removeUnseenFurniCounter(param1:int) : Boolean
      {
         if(isUnseen(param1))
         {
            var _loc2_:Boolean = _SafeStr_2452.unseenItemTracker.removeUnseen(3,param1);
         }
         return false;
      }
      
      public function selectItemById(param1:String) : void
      {
         _SafeStr_6543.selectById(int(param1));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_944 = "_-Dl"
 * @identifier _SafeCls_1167 = "_-L1z"
 * @identifier _SafeCls_1999 = "_-nq"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafePkg_184 = "_-M1C"
 * @identifier _SafePkg_601 = "_-Zj"
 * @identifier _SafePkg_1391 = "_-mq"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_7081 = "_-gI"
 * @identifier _SafeStr_8495 = "_-aH"
 * @identifier _SafeStr_9549 = "_-G1u"
 */
