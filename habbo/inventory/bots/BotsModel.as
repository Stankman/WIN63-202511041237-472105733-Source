package com.sulake.habbo.inventory.bots
{
   import _SafePkg_1726._SafeCls_2050;
   import _SafePkg_184._SafeCls_1319;
   import _SafePkg_1230._SafeCls_1229;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.avatar._SafeCls_4301;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.inventory.HabboInventory;
   import com.sulake.habbo.inventory.IInventoryModel;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.events.Event;
   
   public class BotsModel implements IInventoryModel
   {
      
      private var _SafeStr_2452:HabboInventory;
      
      private var _SafeStr_6543:BotsView;
      
      private var _assets:_SafeCls_55;
      
      private var _communication:_SafeCls_59;
      
      private var _roomEngine:IRoomEngine;
      
      private var _catalog:IHabboCatalog;
      
      private var _items:_SafeCls_58;
      
      private var _SafeStr_8495:Boolean = false;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_9549:Boolean;
      
      public function BotsModel(param1:HabboInventory, param2:_SafeCls_4295, param3:_SafeCls_59, param4:_SafeCls_55, param5:IRoomEngine, param6:IHabboCatalog, param7:_SafeCls_4301)
      {
         super();
         _SafeStr_2452 = param1;
         _assets = param4;
         _communication = param3;
         _roomEngine = param5;
         _roomEngine.events.addEventListener("REOE_PLACED",onObjectPlaced);
         _catalog = param6;
         _items = new _SafeCls_58();
         _SafeStr_6543 = new BotsView(this,param2,param4,param5,param7);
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
         return _SafeStr_9549;
      }
      
      public function setListInitialized() : void
      {
         _SafeStr_9549 = true;
         _SafeStr_6543.updateState();
      }
      
      public function requestInventory() : void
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
         _loc1_.send(new _SafeCls_1229());
      }
      
      public function get items() : _SafeCls_58
      {
         return _items;
      }
      
      public function addItem(param1:_SafeCls_2050) : void
      {
         if(_items.add(param1.id,param1))
         {
            _SafeStr_6543.addItem(param1);
         }
         _SafeStr_6543.updateState();
      }
      
      public function updateItems(param1:_SafeCls_58) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Array = param1.getKeys();
         var _loc4_:Array = _items.getKeys();
         for each(_loc3_ in _loc4_)
         {
            if(_loc2_.indexOf(_loc3_) == -1)
            {
               _items.remove(_loc3_);
               _SafeStr_6543.removeItem(_loc3_);
            }
         }
         for each(_loc3_ in _loc2_)
         {
            if(_loc4_.indexOf(_loc3_) == -1)
            {
               _items.add(_loc3_,param1.getValue(_loc3_));
               _SafeStr_6543.addItem(param1.getValue(_loc3_));
            }
         }
      }
      
      public function removeItem(param1:int) : void
      {
         _items.remove(param1);
         _SafeStr_6543.removeItem(param1);
         _SafeStr_6543.updateState();
      }
      
      public function requestInitialization() : void
      {
         requestInventory();
      }
      
      public function categorySwitch(param1:String) : void
      {
         if(param1 == "bots" && _SafeStr_2452.isVisible)
         {
            _SafeStr_2452.events.dispatchEvent(new Event("HABBO_INVENTORY_TRACKING_EVENT_BOTS"));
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
      
      public function placeItemToRoom(param1:int, param2:Boolean = false) : Boolean
      {
         var _loc4_:int = 0;
         var _loc3_:_SafeCls_2050 = getItemById(param1);
         if(_loc3_ == null)
         {
            return false;
         }
         if(!_SafeStr_2452.roomSession.areBotsAllowed)
         {
            return false;
         }
         if(_SafeStr_2452.roomSession.isRoomOwner)
         {
            _loc4_ = _loc3_.id * -1;
            _SafeStr_8495 = _roomEngine.initializeRoomObjectInsert("inventory",_loc4_,100,4,_loc3_.figure);
            _SafeStr_2452.closeView();
            return _SafeStr_8495;
         }
         if(!param2)
         {
            _communication.connection.send(new _SafeCls_1319(_loc3_.id,0,0));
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
      
      private function getItemById(param1:int) : _SafeCls_2050
      {
         for each(var _loc2_ in _items)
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
      
      public function resetUnseenItems() : void
      {
         _SafeStr_2452.unseenItemTracker.resetCategory(5);
         _SafeStr_2452.updateUnseenItemCounts();
         _SafeStr_6543.update();
      }
      
      public function isUnseen(param1:int) : Boolean
      {
         return _SafeStr_2452.unseenItemTracker.isUnseen(5,param1);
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
 * @identifier _SafeCls_1229 = "_-425"
 * @identifier _SafeCls_1319 = "_-Lr"
 * @identifier _SafeCls_2050 = "_-a1F"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4301 = "_-82z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafePkg_184 = "_-M1C"
 * @identifier _SafePkg_1230 = "_-i16"
 * @identifier _SafePkg_1726 = "_-02y"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_8495 = "_-aH"
 * @identifier _SafeStr_9549 = "_-G1u"
 */
