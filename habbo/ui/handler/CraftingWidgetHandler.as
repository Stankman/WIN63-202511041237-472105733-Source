package com.sulake.habbo.ui.handler
{
   import _SafePkg_1401._SafeCls_1968;
   import _SafePkg_385._SafeCls_384;
   import _SafePkg_466._SafeCls_1086;
   import _SafePkg_466._SafeCls_1175;
   import _SafePkg_466._SafeCls_465;
   import _SafePkg_466._SafeCls_566;
   import _SafePkg_466._SafeCls_1087;
   import _SafePkg_867._SafeCls_966;
   import _SafePkg_867._SafeCls_866;
   import _SafePkg_867._SafeCls_934;
   import _SafePkg_867._SafeCls_1228;
   import _SafePkg_318._SafeCls_470;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.habbo.inventory.events.HabboInventoryFurniListParsedEvent;
   import com.sulake.habbo.room.events.RoomEngineToWidgetEvent;
   import com.sulake.habbo.session.furniture._SafeCls_5982;
   import com.sulake.habbo.session.product._SafeCls_6043;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.IRoomWidgetHandlerContainer;
   import com.sulake.habbo.ui.RoomDesktop;
   import com.sulake.habbo.ui.widget.crafting.CraftingWidget;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUpdateEvent;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMessage;
   import com.sulake.room.object.IRoomObject;
   import flash.events.Event;
   
   public class CraftingWidgetHandler implements IRoomWidgetHandler
   {
      
      private var _disposed:Boolean = false;
      
      private var _container:IRoomWidgetHandlerContainer;
      
      private var _SafeStr_6541:CraftingWidget;
      
      private var _SafeStr_7491:RoomDesktop;
      
      private var _SafeStr_7937:IMessageEvent;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_7442:int;
      
      private var _SafeStr_8555:Boolean;
      
      private var _SafeStr_8232:Boolean;
      
      private var _craftingInProgress:Boolean;
      
      private var _SafeStr_8956:_SafeCls_6043;
      
      private var _SafeStr_8502:String;
      
      public function CraftingWidgetHandler(param1:RoomDesktop)
      {
         super();
         _SafeStr_7491 = param1;
      }
      
      public function dispose() : void
      {
         removeMessageEvents();
         _SafeStr_6541 = null;
         _container = null;
         _SafeStr_7491 = null;
         _SafeStr_8956 = null;
         _SafeStr_8502 = null;
         _disposed = true;
      }
      
      private function addMessageEvents() : void
      {
         if(!_container || !_container.connection)
         {
            return;
         }
         _messageEvents = new Vector.<IMessageEvent>(0);
         _messageEvents.push(new _SafeCls_1228(onCraftableProductsMessage));
         _messageEvents.push(new _SafeCls_934(onCraftingRecipeMessage));
         _messageEvents.push(new _SafeCls_966(onCraftingResultMessage));
         _messageEvents.push(new _SafeCls_866(onCraftingRecipesAvailableMessage));
         for each(var _loc1_ in _messageEvents)
         {
            _container.connection.addMessageEvent(_loc1_);
         }
      }
      
      private function removeMessageEvents() : void
      {
         if(!_container || !_container.connection || !_messageEvents)
         {
            return;
         }
         for each(var _loc1_ in _messageEvents)
         {
            _container.connection.removeMessageEvent(_loc1_);
            _loc1_.dispose();
         }
         removeInventoryUpdateEvent();
         if(_container.inventory && _container.inventory.events)
         {
            _container.inventory.events.removeEventListener("HFLPE_FURNI_LIST_PARSED",onFurniListParsed);
         }
         _messageEvents = null;
      }
      
      public function initializeData() : void
      {
         if(_SafeStr_8555)
         {
            return;
         }
         _SafeStr_8555 = true;
         if(_container.inventory.checkCategoryInitilization("furni"))
         {
            getCraftableProducts();
         }
      }
      
      private function onFurniListParsed(param1:HabboInventoryFurniListParsedEvent) : void
      {
         if(_SafeStr_8555 && param1.category == "furni")
         {
            getCraftableProducts();
         }
      }
      
      private function getCraftableProducts() : void
      {
         _container.connection.send(new _SafeCls_566(_SafeStr_7442));
      }
      
      private function onCraftableProductsMessage(param1:_SafeCls_1228) : void
      {
         _SafeStr_8555 = false;
         if(!_SafeStr_6541)
         {
            return;
         }
         if(!param1.getParser().hasData())
         {
            _SafeStr_6541.hide();
            return;
         }
         _SafeStr_6541.showWidget();
         _SafeStr_6541.showCraftingCategories(param1.getParser().recipeProductItems,param1.getParser().usableInventoryFurniClasses,_container.roomEngine,_container.sessionDataManager);
         _SafeStr_8232 = false;
      }
      
      public function getCraftingRecipe(param1:String, param2:String) : void
      {
         _SafeStr_8956 = _container.sessionDataManager.getProductData(param2);
         _SafeStr_8502 = param1;
         _container.connection.send(new _SafeCls_1175(param1));
      }
      
      private function onCraftingRecipeMessage(param1:_SafeCls_934) : void
      {
         _SafeStr_6541.showCraftingRecipe(param1.getParser().ingredients);
      }
      
      public function getCraftingRecipesAvailable(param1:Vector.<int>) : void
      {
         _container.connection.send(new _SafeCls_1087(_SafeStr_7442,param1));
      }
      
      private function onCraftingRecipesAvailableMessage(param1:_SafeCls_866) : void
      {
         _SafeStr_6541.infoCtrl.craftingSecretRecipesAvailable(param1.getParser().count,param1.getParser().recipeComplete);
      }
      
      public function doCraftingWithRecipe() : void
      {
         if(!_SafeStr_8956 || !_SafeStr_8502)
         {
            return;
         }
         _SafeStr_6541.infoCtrl.setState(1000);
         registerForFurniListInvalidate();
         _container.connection.send(new _SafeCls_465(_SafeStr_7442,_SafeStr_8502));
      }
      
      public function doCraftingWithMixer() : void
      {
         _SafeStr_6541.infoCtrl.setState(1000);
         var _loc1_:Vector.<int> = _SafeStr_6541.getSelectedIngredients();
         registerForFurniListInvalidate();
         _container.connection.send(new _SafeCls_1086(_SafeStr_7442,_loc1_));
      }
      
      private function onCraftingResultMessage(param1:_SafeCls_966) : void
      {
         _craftingInProgress = false;
         if(!param1.getParser().success)
         {
            _SafeStr_6541.clearMixerItems();
            _SafeStr_8232 = false;
            removeInventoryUpdateEvent();
            _SafeStr_6541.setInfoState(1);
            return;
         }
         _SafeStr_6541.clearMixerItems();
         var _loc2_:_SafeCls_1968 = param1.getParser().productData;
         var _loc3_:_SafeCls_5982 = _container.sessionDataManager.getFloorItemDataByName(null.furnitureClassName);
      }
      
      private function registerForFurniListInvalidate() : void
      {
         _SafeStr_8232 = true;
         if(_SafeStr_7937 == null)
         {
            _SafeStr_7937 = new _SafeCls_470(onFurniListInvalidate);
            _container.connection.addMessageEvent(_SafeStr_7937);
         }
      }
      
      private function onFurniListInvalidate(param1:_SafeCls_470) : void
      {
         _container.connection.send(new _SafeCls_384());
         _container.connection.send(new _SafeCls_566(_SafeStr_7442));
         removeInventoryUpdateEvent();
      }
      
      public function removeInventoryUpdateEvent() : void
      {
         if(_SafeStr_7937)
         {
            _container.connection.removeMessageEvent(_SafeStr_7937);
            _SafeStr_7937 = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get type() : String
      {
         return "RWE_CRAFTING";
      }
      
      public function set container(param1:IRoomWidgetHandlerContainer) : void
      {
         _container = param1;
         addMessageEvents();
         if(_container.inventory && _container.inventory.events)
         {
            _container.inventory.events.addEventListener("HFLPE_FURNI_LIST_PARSED",onFurniListParsed);
         }
      }
      
      public function get container() : IRoomWidgetHandlerContainer
      {
         return _container;
      }
      
      public function set widget(param1:CraftingWidget) : void
      {
         _SafeStr_6541 = param1;
      }
      
      public function getWidgetMessages() : Array
      {
         return null;
      }
      
      public function processWidgetMessage(param1:RoomWidgetMessage) : RoomWidgetUpdateEvent
      {
         return null;
      }
      
      public function getProcessedEvents() : Array
      {
         return ["RETWE_OPEN_WIDGET","RETWE_CLOSE_WIDGET"];
      }
      
      public function processEvent(param1:Event) : void
      {
         if(_container.roomEngine == null || _SafeStr_6541 == null)
         {
            return;
         }
         var _loc3_:RoomEngineToWidgetEvent = param1 as RoomEngineToWidgetEvent;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:IRoomObject = _container.roomEngine.getRoomObject(_loc3_.roomId,_loc3_.objectId,_loc3_.category);
         switch(param1.type)
         {
            case "RETWE_OPEN_WIDGET":
               if(_SafeStr_6541.window != null)
               {
                  return;
               }
               if(_loc2_ != null)
               {
                  _SafeStr_7442 = _loc2_.getId();
                  initializeData();
               }
               break;
            case "RETWE_CLOSE_WIDGET":
               _SafeStr_7442 = -1;
               _SafeStr_6541.hide();
         }
      }
      
      public function get isOwner() : Boolean
      {
         var _loc1_:int = _container.roomEngine.activeRoomId;
         var _loc2_:IRoomObject = _container.roomEngine.getRoomObject(_loc1_,_SafeStr_7442,10);
         return _loc2_ != null && _container.isOwnerOfFurniture(_loc2_);
      }
      
      public function get craftingInProgress() : Boolean
      {
         return _craftingInProgress;
      }
      
      public function set craftingInProgress(param1:Boolean) : void
      {
         _craftingInProgress = param1;
      }
      
      public function get inventoryDirty() : Boolean
      {
         return _SafeStr_8232;
      }
      
      public function update() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_384 = "_-R1Y"
 * @identifier _SafeCls_465 = "_-Of"
 * @identifier _SafeCls_470 = "_-xK"
 * @identifier _SafeCls_566 = "_-d1Y"
 * @identifier _SafeCls_866 = "_-LA"
 * @identifier _SafeCls_934 = "_-YQ"
 * @identifier _SafeCls_966 = "_-AZ"
 * @identifier _SafeCls_1086 = "_-127"
 * @identifier _SafeCls_1087 = "_-zG"
 * @identifier _SafeCls_1175 = "_-12D"
 * @identifier _SafeCls_1228 = "_-l1c"
 * @identifier _SafeCls_1968 = "_-kk"
 * @identifier _SafeCls_5982 = "_-111"
 * @identifier _SafeCls_6043 = "_-iC"
 * @identifier _SafePkg_318 = "_-pD"
 * @identifier _SafePkg_385 = "_-B2x"
 * @identifier _SafePkg_466 = "_-f1k"
 * @identifier _SafePkg_867 = "_-hH"
 * @identifier _SafePkg_1401 = "_-12J"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_7442 = "_-K1B"
 * @identifier _SafeStr_7491 = "_-1Y"
 * @identifier _SafeStr_7937 = "_-D1K"
 * @identifier _SafeStr_8232 = "_-n1M"
 * @identifier _SafeStr_8502 = "_-nM"
 * @identifier _SafeStr_8555 = "_-p1m"
 * @identifier _SafeStr_8956 = "_-h1C"
 */
