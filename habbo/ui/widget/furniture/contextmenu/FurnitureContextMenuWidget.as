package com.sulake.habbo.ui.widget.furniture.contextmenu
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_53;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.friendlist._SafeCls_4501;
   import com.sulake.habbo.groups._SafeCls_4383;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.events.RoomEngineObjectEvent;
   import com.sulake.habbo.ui.IRoomDesktop;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.IRoomWidgetHandlerContainer;
   import com.sulake.habbo.ui.handler.FurnitureContextMenuWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.ui.widget.contextmenu.ContextInfoView;
   import com.sulake.habbo.ui.widget.contextmenu._SafeCls_6004;
   import com.sulake.habbo.ui.widget.furniture.effectbox.EffectBoxOpenDialogView;
   import com.sulake.habbo.ui.widget.furniture.friendfurni.FriendFurniContextMenuView;
   import com.sulake.habbo.ui.widget.furniture.guildfurnicontextmenu.GuildFurnitureContextMenuView;
   import com.sulake.habbo.ui.widget.furniture.mysterybox.MysteryBoxContextMenuView;
   import com.sulake.habbo.ui.widget.furniture.mysterybox.MysteryBoxOpenDialogView;
   import com.sulake.habbo.ui.widget.furniture.mysterytrophy.MysteryTrophyOpenDialogView;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.room.object.IRoomObject;
   
   public class FurnitureContextMenuWidget extends RoomWidgetBase implements _SafeCls_6004, _SafeCls_75
   {
      
      private var _SafeStr_6578:_SafeCls_54;
      
      private var _SafeStr_6543:FurnitureContextInfoView;
      
      private var _selectedObject:IRoomObject = null;
      
      private var _SafeStr_7465:GuildFurnitureContextMenuView;
      
      private var _SafeStr_8056:RandomTeleportContextMenuView;
      
      private var _SafeStr_8330:MonsterPlantSeedContextMenuView;
      
      private var _SafeStr_7343:MonsterPlantSeedConfirmationView;
      
      private var _SafeStr_7677:EffectBoxOpenDialogView;
      
      private var _SafeStr_7286:MysteryBoxContextMenuView;
      
      private var _SafeStr_7756:MysteryTrophyOpenDialogView;
      
      private var _SafeStr_8349:MysteryBoxOpenDialogView;
      
      private var _SafeStr_7468:FriendFurniContextMenuView;
      
      private var _SafeStr_7294:GenericUsableFurnitureContextMenuView;
      
      private var _catalog:IHabboCatalog;
      
      private var _container:IRoomWidgetHandlerContainer = null;
      
      private var _SafeStr_7723:PurchasableClothingConfirmationView;
      
      public function FurnitureContextMenuWidget(param1:IRoomWidgetHandler, param2:_SafeCls_4295, param3:_SafeCls_55, param4:_SafeCls_53, param5:_SafeCls_52, param6:_SafeCls_54, param7:_SafeCls_4383, param8:IHabboCatalog)
      {
         super(param1,param2,param3,param5);
         _SafeStr_6578 = param6;
         _SafeStr_7465 = new GuildFurnitureContextMenuView(this,param7,param2);
         _SafeStr_8056 = new RandomTeleportContextMenuView(this);
         _SafeStr_8330 = new MonsterPlantSeedContextMenuView(this);
         _SafeStr_7286 = new MysteryBoxContextMenuView(this);
         _SafeStr_7468 = new FriendFurniContextMenuView(this);
         _SafeStr_7294 = new GenericUsableFurnitureContextMenuView(this);
         _SafeStr_7343 = new MonsterPlantSeedConfirmationView(this);
         _SafeStr_8349 = new MysteryBoxOpenDialogView(this);
         _SafeStr_7677 = new EffectBoxOpenDialogView(this);
         _SafeStr_7756 = new MysteryTrophyOpenDialogView(this);
         _SafeStr_7723 = new PurchasableClothingConfirmationView(this);
         _catalog = param8;
         this.handler.widget = this;
         this.handler.roomEngine.events.addEventListener("REOE_REMOVED",onRoomObjectRemoved);
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         _SafeStr_6578.removeUpdateReceiver(this);
         removeView(_SafeStr_6543,false);
         _SafeStr_7465.dispose();
         _SafeStr_7465 = null;
         _SafeStr_8056.dispose();
         _SafeStr_8056 = null;
         _SafeStr_8330.dispose();
         _SafeStr_8330 = null;
         _SafeStr_7343.dispose();
         _SafeStr_7343 = null;
         _SafeStr_7286.dispose();
         _SafeStr_7286 = null;
         _SafeStr_8349.dispose();
         _SafeStr_8349 = null;
         _SafeStr_7468.dispose();
         _SafeStr_7468 = null;
         _SafeStr_7294.dispose();
         _SafeStr_7294 = null;
         _SafeStr_7677.dispose();
         _SafeStr_7677 = null;
         _SafeStr_7756.dispose();
         _SafeStr_7756 = null;
         _SafeStr_7723.dispose();
         _SafeStr_7723 = null;
         _catalog = null;
         super.dispose();
      }
      
      public function set container(param1:IRoomWidgetHandlerContainer) : void
      {
         _container = param1;
      }
      
      public function get container() : IRoomWidgetHandlerContainer
      {
         return _container;
      }
      
      public function get handler() : FurnitureContextMenuWidgetHandler
      {
         return _SafeStr_6562 as FurnitureContextMenuWidgetHandler;
      }
      
      public function get roomEngine() : IRoomEngine
      {
         return _container ? _container.roomEngine : null;
      }
      
      public function hideContextMenu(param1:IRoomObject) : void
      {
         if(_selectedObject != null && _selectedObject.getId() == param1.getId())
         {
            removeView(_SafeStr_6543,false);
            _SafeStr_6578.removeUpdateReceiver(this);
            _selectedObject = null;
         }
      }
      
      public function showGuildFurnitureContextMenu(param1:IRoomObject, param2:int, param3:String, param4:int, param5:Boolean, param6:Boolean) : void
      {
         _selectedObject = param1;
         _SafeStr_7465._SafeStr_2693 = param2;
         _SafeStr_7465._SafeStr_2501 = param4;
         _SafeStr_7465._SafeStr_2691 = param5;
         _SafeStr_7465._SafeStr_2731 = param6;
         if(_SafeStr_6543 != null)
         {
            removeView(_SafeStr_6543,false);
         }
         _SafeStr_6543 = _SafeStr_7465;
         FurnitureContextInfoView.setup(_SafeStr_6543,param1,param3);
         _SafeStr_6578.registerUpdateReceiver(this,10);
      }
      
      public function showRandomTeleportContextMenu(param1:IRoomObject, param2:int) : void
      {
         _selectedObject = param1;
         if(_SafeStr_6543 != null)
         {
            removeView(_SafeStr_6543,false);
         }
         _SafeStr_8056.objectCategory = param2;
         _SafeStr_6543 = _SafeStr_8056;
         FurnitureContextInfoView.setup(_SafeStr_6543,param1);
         _SafeStr_6578.registerUpdateReceiver(this,10);
      }
      
      public function showMonsterPlantSeedContextMenu(param1:IRoomObject, param2:int) : void
      {
         _selectedObject = param1;
         if(_SafeStr_6543 != null)
         {
            removeView(_SafeStr_6543,false);
         }
         _SafeStr_8330.objectCategory = param2;
         _SafeStr_6543 = _SafeStr_8330;
         FurnitureContextInfoView.setup(_SafeStr_6543,param1);
         _SafeStr_6578.registerUpdateReceiver(this,10);
      }
      
      public function showPlantSeedConfirmationDialog(param1:IRoomObject) : void
      {
         _selectedObject = param1;
         if(_SafeStr_6543 != null)
         {
            removeView(_SafeStr_6543,false);
         }
         if(!_SafeStr_7343)
         {
            _SafeStr_7343 = new MonsterPlantSeedConfirmationView(this);
         }
         _SafeStr_7343.open(param1.getId());
      }
      
      public function showPurchasableClothingConfirmationDialog(param1:IRoomObject) : void
      {
         _selectedObject = param1;
         if(_SafeStr_6543 != null)
         {
            removeView(_SafeStr_6543,false);
         }
         if(!_SafeStr_7723)
         {
            _SafeStr_7723 = new PurchasableClothingConfirmationView(this);
         }
         _SafeStr_7723.open(param1.getId());
      }
      
      public function showEffectBoxOpenDialog(param1:IRoomObject) : void
      {
         _selectedObject = param1;
         if(_SafeStr_6543 != null)
         {
            removeView(_SafeStr_6543,false);
         }
         if(!_SafeStr_7677)
         {
            _SafeStr_7677 = new EffectBoxOpenDialogView(this);
         }
         _SafeStr_7677.open(param1.getId());
      }
      
      public function showMysteryTrophyOpenDialog(param1:IRoomObject) : void
      {
         _selectedObject = param1;
         if(_SafeStr_6543 != null)
         {
            removeView(_SafeStr_6543,false);
         }
         if(!_SafeStr_7756)
         {
            _SafeStr_7756 = new MysteryTrophyOpenDialogView(this);
         }
         _SafeStr_7756.open(param1.getId());
      }
      
      private function removePlantSeedConfirmationView() : void
      {
         if(_SafeStr_7343 != null)
         {
            _SafeStr_7343.close();
         }
      }
      
      public function showMysteryBoxContextMenu(param1:IRoomObject) : void
      {
         _selectedObject = param1;
         if(_SafeStr_6543 != null)
         {
            removeView(_SafeStr_6543,false);
         }
         if(_SafeStr_7286 == null)
         {
            _SafeStr_7286 = new MysteryBoxContextMenuView(this);
         }
         _SafeStr_7286.isOwnerMode = handler.container.isOwnerOfFurniture(param1);
         _SafeStr_7286.show();
         _SafeStr_6543 = _SafeStr_7286;
         FurnitureContextInfoView.setup(_SafeStr_6543,param1);
         _SafeStr_6578.registerUpdateReceiver(this,10);
      }
      
      public function showFriendFurnitureContextMenu(param1:IRoomObject) : void
      {
         _selectedObject = param1;
         if(_SafeStr_6543 != null)
         {
            removeView(_SafeStr_6543,false);
         }
         if(_SafeStr_7468 == null)
         {
            _SafeStr_7468 = new FriendFurniContextMenuView(this);
         }
         _SafeStr_7468.show();
         _SafeStr_6543 = _SafeStr_7468;
         FurnitureContextInfoView.setup(_SafeStr_6543,param1);
         _SafeStr_6578.registerUpdateReceiver(this,10);
      }
      
      public function showUsableFurnitureContextMenu(param1:IRoomObject, param2:int) : void
      {
         _selectedObject = param1;
         if(_SafeStr_6543 != null)
         {
            removeView(_SafeStr_6543,false);
         }
         if(_SafeStr_7294 == null)
         {
            _SafeStr_7294 = new GenericUsableFurnitureContextMenuView(this);
         }
         _SafeStr_7294.show();
         _SafeStr_7294.objectCategory = param2;
         _SafeStr_6543 = _SafeStr_7294;
         FurnitureContextInfoView.setup(_SafeStr_6543,param1);
         _SafeStr_6578.registerUpdateReceiver(this,10);
      }
      
      public function showMysteryBoxOpenDialog(param1:IRoomObject) : void
      {
         _selectedObject = param1;
         if(_SafeStr_6543 != null)
         {
            removeView(_SafeStr_6543,false);
         }
         _SafeStr_8349.startOpenFlow(param1);
      }
      
      public function removeView(param1:ContextInfoView, param2:Boolean) : void
      {
         if(param1)
         {
            param1.hide(false);
            if(param1 == _SafeStr_6543)
            {
               _SafeStr_6543 = null;
            }
         }
      }
      
      public function update(param1:uint) : void
      {
         if(_SafeStr_6543 && _selectedObject)
         {
            _SafeStr_6543.update(this.handler.getObjectRectangle(_selectedObject.getId()),this.handler.getObjectScreenLocation(_selectedObject.getId()),param1);
         }
      }
      
      public function get catalog() : IHabboCatalog
      {
         return _catalog;
      }
      
      private function onRoomObjectRemoved(param1:RoomEngineObjectEvent) : void
      {
         var _loc2_:int = 0;
         if(param1.category == 10)
         {
            _loc2_ = param1.objectId;
            if(_selectedObject != null && _selectedObject.getId() == _loc2_)
            {
               removeView(_SafeStr_6543,false);
               removePlantSeedConfirmationView();
               _SafeStr_6578.removeUpdateReceiver(this);
               _selectedObject = null;
            }
         }
      }
      
      public function get friendList() : _SafeCls_4501
      {
         return null;
      }
      
      override public function release() : void
      {
         if(_selectedObject != null)
         {
            hideContextMenu(_selectedObject);
         }
         if(_SafeStr_6543 != null)
         {
            removeView(_SafeStr_6543,false);
         }
         super.release();
      }
      
      override public function reuse(param1:IRoomDesktop) : void
      {
         super.reuse(param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_53 = "_-pa"
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4383 = "_-929"
 * @identifier _SafeCls_4501 = "_-b1J"
 * @identifier _SafeCls_6004 = "_-xS"
 * @identifier _SafeStr_2501 = "_-725"
 * @identifier _SafeStr_2691 = "_-O2I"
 * @identifier _SafeStr_2693 = "_-K1a"
 * @identifier _SafeStr_2731 = "_-m1O"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_6562 = "_-61m"
 * @identifier _SafeStr_6578 = "_-w1v"
 * @identifier _SafeStr_7286 = "_-f1a"
 * @identifier _SafeStr_7294 = "_-s17"
 * @identifier _SafeStr_7343 = "_-M2O"
 * @identifier _SafeStr_7465 = "_-32h"
 * @identifier _SafeStr_7468 = "_-02n"
 * @identifier _SafeStr_7677 = "_-om"
 * @identifier _SafeStr_7723 = "_-4u"
 * @identifier _SafeStr_7756 = "_-H1y"
 * @identifier _SafeStr_8056 = "_-L7"
 * @identifier _SafeStr_8330 = "_-aU"
 * @identifier _SafeStr_8349 = "_-gN"
 */
