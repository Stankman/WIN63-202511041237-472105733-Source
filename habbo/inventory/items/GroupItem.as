package com.sulake.habbo.inventory.items
{
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.inventory.furni.FurniModel;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.habbo.room._SafeCls_6123;
   import com.sulake.habbo.room._SafeCls_5993;
   import com.sulake.habbo.session.furniture._SafeCls_5982;
   import com.sulake.habbo.sound.ISongInfo;
   import com.sulake.habbo.sound.events.SongInfoReceivedEvent;
   import com.sulake.habbo.window.widgets.ILimitedItemGridOverlayWidget;
   import com.sulake.habbo.window.widgets.IRarityItemGridOverlayWidget;
   import flash.display.BitmapData;
   
   public class GroupItem implements _SafeCls_5993
   {
      
      private static const THUMB_WINDOW_LAYOUT:String = "inventory_thumb_xml";
      
      private static const THUMB_COLOR_NORMAL:int = 13421772;
      
      private static const THUMB_COLOR_UNSEEN:int = 10275685;
      
      public static const THUMB_BLEND_ITEMS_AVAILABLE:Number = 1;
      
      public static const THUMB_BLEND_ITEMS_NOT_AVAILABLE:Number = 0.2;
      
      protected var _items:_SafeCls_58;
      
      protected var _window:_SafeCls_5986;
      
      protected var _SafeStr_6558:FurniModel;
      
      private var _SafeStr_2391:int;
      
      private var _roomEngine:IRoomEngine;
      
      private var _SafeStr_2298:Boolean;
      
      private var _selected:Boolean;
      
      private var _SafeStr_2537:int;
      
      private var _SafeStr_3054:IStuffData;
      
      private var _SafeStr_2830:Number;
      
      private var _SafeStr_7253:int = 0;
      
      private var _SafeStr_7264:BitmapData;
      
      private var _SafeStr_8735:int;
      
      private var _SafeStr_7852:Boolean;
      
      private var _SafeStr_8513:Boolean;
      
      private var _SafeStr_9559:Boolean;
      
      private var _icon:BitmapData;
      
      private var _SafeStr_7308:_SafeCls_5959;
      
      private var _hasUnseenItems:Boolean;
      
      private var _SafeStr_7323:Boolean;
      
      private var _SafeStr_9066:String = "center";
      
      private var _SafeStr_4000:Boolean = false;
      
      private var _name:String = "";
      
      private var _SafeStr_2525:String = "";
      
      private var _SafeStr_8189:int = -1;
      
      private var _SafeStr_7656:int = -1;
      
      public function GroupItem(param1:FurniModel, param2:int, param3:int, param4:IRoomEngine, param5:Boolean, param6:IStuffData, param7:Number, param8:BitmapData, param9:Boolean, param10:String)
      {
         super();
         _SafeStr_6558 = param1;
         _SafeStr_2391 = param2;
         _roomEngine = param4;
         _SafeStr_8513 = param5;
         _items = new _SafeCls_58();
         _SafeStr_2537 = param3;
         _SafeStr_3054 = param6;
         _SafeStr_2830 = param7;
         _SafeStr_9066 = param10;
         _icon = param8;
         _SafeStr_9559 = param9;
         switch(_SafeStr_2537 - 2)
         {
            case 0:
               _name = _SafeStr_6558.controller.localization.getLocalization("inventory.furni.item.wallpaper.name");
               _SafeStr_2525 = _SafeStr_6558.controller.localization.getLocalization("inventory.furni.item.wallpaper.desc");
               break;
            case 1:
               _name = _SafeStr_6558.controller.localization.getLocalization("inventory.furni.item.floor.name");
               _SafeStr_2525 = _SafeStr_6558.controller.localization.getLocalization("inventory.furni.item.floor.desc");
               break;
            case 2:
               _name = _SafeStr_6558.controller.localization.getLocalization("inventory.furni.item.landscape.name");
               _SafeStr_2525 = _SafeStr_6558.controller.localization.getLocalization("inventory.furni.item.landscape.desc");
         }
         _SafeStr_6558.soundManager.events.addEventListener("SIR_TRAX_SONG_INFO_RECEIVED",onSongInfoReceivedEvent);
      }
      
      public function get isImageInited() : Boolean
      {
         return _SafeStr_4000 && _SafeStr_7852;
      }
      
      public function get isImageFinished() : Boolean
      {
         return _SafeStr_7253 == -1;
      }
      
      public function get window() : _SafeCls_5986
      {
         if(!_SafeStr_4000)
         {
            initWindow();
         }
         if(_window == null)
         {
            return null;
         }
         if(_window.disposed)
         {
            return null;
         }
         return _window;
      }
      
      public function get isLocked() : Boolean
      {
         return _SafeStr_2298;
      }
      
      public function set isLocked(param1:Boolean) : void
      {
         _SafeStr_2298 = param1;
      }
      
      public function get isSelected() : Boolean
      {
         return _selected;
      }
      
      public function set isSelected(param1:Boolean) : void
      {
         if(_selected != param1)
         {
            _selected = param1;
            updateSelectionVisual();
         }
      }
      
      public function get type() : int
      {
         return _SafeStr_2391;
      }
      
      public function get iconImage() : BitmapData
      {
         return _SafeStr_7264;
      }
      
      public function set iconImage(param1:BitmapData) : void
      {
         _SafeStr_7264 = param1;
      }
      
      public function get iconCallbackId() : int
      {
         return _SafeStr_7253;
      }
      
      public function set iconCallbackId(param1:int) : void
      {
         _SafeStr_7253 = param1;
      }
      
      public function get previewCallbackId() : int
      {
         return _SafeStr_8735;
      }
      
      public function set previewCallbackId(param1:int) : void
      {
         _SafeStr_8735 = param1;
      }
      
      public function get category() : int
      {
         return _SafeStr_2537;
      }
      
      public function get stuffData() : IStuffData
      {
         return _SafeStr_3054;
      }
      
      public function get extra() : Number
      {
         return _SafeStr_2830;
      }
      
      public function set showRecyclable(param1:Boolean) : void
      {
         if(_SafeStr_8513 != param1)
         {
            _SafeStr_8513 = param1;
            updateRecycleStatusVisual();
         }
      }
      
      public function get hasUnseenItems() : Boolean
      {
         return _hasUnseenItems;
      }
      
      public function set hasUnseenItems(param1:Boolean) : void
      {
         if(_hasUnseenItems != param1)
         {
            _hasUnseenItems = param1;
            updateBackgroundVisual();
         }
      }
      
      public function get alignment() : String
      {
         return _SafeStr_9066;
      }
      
      public function get isWallItem() : Boolean
      {
         var _loc1_:FurnitureItem = getAt(0);
         return _loc1_ ? _loc1_.isWallItem : false;
      }
      
      public function get flatId() : int
      {
         var _loc1_:FurnitureItem = getAt(0);
         return _loc1_ ? _loc1_.flatId : -1;
      }
      
      public function get isGroupable() : Boolean
      {
         var _loc1_:FurnitureItem = getAt(0);
         return _loc1_ ? _loc1_.groupable : true;
      }
      
      public function get isRented() : Boolean
      {
         var _loc1_:FurnitureItem = getAt(0);
         return _loc1_ ? _loc1_.isRented : false;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get description() : String
      {
         return _SafeStr_2525;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_6558.soundManager)
         {
            if(_SafeStr_6558.soundManager.events != null)
            {
               _SafeStr_6558.soundManager.events.removeEventListener("SIR_TRAX_SONG_INFO_RECEIVED",onSongInfoReceivedEvent);
            }
         }
         _SafeStr_6558 = null;
         _SafeStr_7308 = null;
         _roomEngine = null;
         if(_items)
         {
            _items.dispose();
            _items = null;
         }
         _SafeStr_3054 = null;
         if(_window)
         {
            _window.dispose();
         }
      }
      
      public function removeIntervalProcedure() : void
      {
         if(_window)
         {
            _window.procedure = null;
         }
      }
      
      public function initImage(param1:Boolean = true) : Boolean
      {
         var _loc2_:_SafeCls_6123 = null;
         if(_SafeStr_7264 != null)
         {
            return false;
         }
         if(_SafeStr_7852)
         {
            return false;
         }
         if(isWallItem)
         {
            _loc2_ = _roomEngine.getWallItemIcon(_SafeStr_2391,this,_SafeStr_3054.getLegacyString());
         }
         else
         {
            _loc2_ = _roomEngine.getFurnitureIcon(_SafeStr_2391,this,String(_SafeStr_2830),_SafeStr_3054);
         }
         if(_loc2_.id > 0)
         {
            if(param1)
            {
               setLoadingImage(_loc2_.data);
            }
            _SafeStr_7253 = _loc2_.id;
         }
         else
         {
            setFinalImage(_loc2_.data);
            _SafeStr_7253 = -1;
         }
         _SafeStr_7852 = true;
         return _loc2_.id > 0;
      }
      
      public function push(param1:FurnitureItem, param2:Boolean = false) : void
      {
         var _loc3_:FurnitureItem = _items.getValue(param1.id);
         if(_loc3_ == null)
         {
            _items.add(param1.id,param1);
         }
         else
         {
            _loc3_.locked = false;
         }
         updateItemCountVisual();
         updateSelectionVisual();
         updateRentStateVisual();
         if(_name == null || _name.length == 0)
         {
            _name = getFurniItemName();
         }
         if(_SafeStr_2525 == null || _SafeStr_2525.length == 0)
         {
            _SafeStr_2525 = getFurniItemDesc();
         }
         if(param2 != _hasUnseenItems)
         {
            _hasUnseenItems = param2;
            updateBackgroundVisual();
         }
      }
      
      public function unshift(param1:FurnitureItem) : void
      {
         var _loc2_:FurnitureItem = _items.getValue(param1.id);
         if(_loc2_ == null)
         {
            _items.unshift(param1.id,param1);
         }
         else
         {
            _loc2_.locked = false;
         }
         updateAllThumbDataVisuals();
      }
      
      public function pop() : FurnitureItem
      {
         var _loc1_:FurnitureItem = null;
         if(_items.length > 0)
         {
            _loc1_ = _items.getWithIndex(_items.length - 1) as FurnitureItem;
            _items.remove(_loc1_.id);
         }
         updateAllThumbDataVisuals();
         return _loc1_;
      }
      
      public function peek() : FurnitureItem
      {
         var _loc1_:FurnitureItem = null;
         if(_items.length > 0)
         {
            _loc1_ = _items.getWithIndex(_items.length - 1) as FurnitureItem;
            updateAllThumbDataVisuals();
         }
         return _loc1_;
      }
      
      public function getAt(param1:int) : FurnitureItem
      {
         return _items.getWithIndex(param1);
      }
      
      public function getItemsForTrade(param1:int) : Vector.<_SafeCls_6011>
      {
         var _loc5_:int = 0;
         var _loc3_:Vector.<_SafeCls_6011> = new Vector.<_SafeCls_6011>();
         var _loc6_:_SafeCls_6011 = getOneForTrade();
         if(_loc6_ == null)
         {
            return _loc3_;
         }
         _loc5_ = 0;
         while(_loc5_ < _items.length)
         {
            if(0 >= param1)
            {
               break;
            }
            var _loc2_:FurnitureItem = _items.getWithIndex(_loc5_);
            if(!null.locked && Boolean(null.tradeable) && null.type == _loc6_.type)
            {
               (++_loc3_).push(null);
            }
            _loc5_++;
         }
         return _loc3_;
      }
      
      public function getOneForTrade() : FurnitureItem
      {
         var _loc2_:FurnitureItem = null;
         var _loc3_:int = 0;
         var _loc1_:FurnitureItem = null;
         if(_SafeStr_7656 >= 0 && _SafeStr_7656 < _items.length)
         {
            _loc2_ = _items.getWithIndex(_SafeStr_7656);
            if(!_loc2_.locked && _loc2_.tradeable)
            {
               return _loc2_;
            }
         }
         _loc3_ = 0;
         while(_loc3_ < _items.length)
         {
            _loc1_ = _items.getWithIndex(_loc3_);
            if(!_loc1_.locked && _loc1_.tradeable)
            {
               return _loc1_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getOneForRecycle() : FurnitureItem
      {
         var _loc2_:int = 0;
         var _loc1_:FurnitureItem = null;
         _loc2_ = 0;
         while(_loc2_ < _items.length)
         {
            _loc1_ = _items.getWithIndex(_loc2_);
            if(!_loc1_.locked && _loc1_.recyclable)
            {
               addLockTo(_loc1_.id);
               return _loc1_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function getOneForSelling() : FurnitureItem
      {
         var _loc2_:int = 0;
         var _loc1_:FurnitureItem = null;
         _loc2_ = 0;
         while(_loc2_ < _items.length)
         {
            _loc1_ = _items.getWithIndex(_loc2_);
            if(!_loc1_.locked && _loc1_.sellable)
            {
               return _loc1_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function getFurniIds() : Array
      {
         var _loc2_:Array = [];
         for each(var _loc1_ in _items)
         {
            _loc2_.push(_loc1_.id);
         }
         return _loc2_;
      }
      
      public function getNonRentedFurnitureIds() : Array
      {
         var _loc2_:Array = [];
         for each(var _loc1_ in _items)
         {
            if(!_loc1_.isRented)
            {
               _loc2_.push(_loc1_.id);
            }
         }
         return _loc2_;
      }
      
      public function addLockTo(param1:int) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:FurnitureItem = null;
         _loc3_ = 0;
         while(_loc3_ < _items.length)
         {
            _loc2_ = _items.getWithIndex(_loc3_);
            if(_loc2_.id == param1)
            {
               _loc2_.locked = true;
               updateItemCountVisual();
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function updateLocks(param1:Array) : void
      {
         var _loc2_:FurnitureItem = null;
         var _loc4_:* = false;
         var _loc3_:int = _items.length - 1;
         while(_loc3_ >= 0)
         {
            _loc2_ = _items.getWithIndex(_loc3_);
            _loc4_ = param1.indexOf(_loc2_.ref) >= 0;
            if(_loc2_.locked != _loc4_)
            {
               _loc2_.locked = _loc4_;
               var _loc5_:Boolean = true;
            }
            _loc3_--;
         }
      }
      
      public function removeLockFrom(param1:int) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:FurnitureItem = null;
         _loc3_ = 0;
         while(_loc3_ < _items.length)
         {
            _loc2_ = _items.getWithIndex(_loc3_);
            if(_loc2_.id == param1)
            {
               _loc2_.locked = false;
               updateItemCountVisual();
               updateRecycleStatusVisual();
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function removeAllLocks() : void
      {
         var _loc3_:Boolean = false;
         var _loc2_:int = 0;
         var _loc1_:FurnitureItem = null;
         _loc2_ = _items.length - 1;
         while(_loc2_ >= 0)
         {
            _loc1_ = _items.getWithIndex(_loc2_);
            if(_loc1_.locked)
            {
               _loc1_.locked = false;
               _loc3_ = true;
            }
            _loc2_--;
         }
         if(_loc3_)
         {
            updateItemCountVisual();
         }
      }
      
      public function getTotalCount() : int
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:FurnitureItem = null;
         if(category == 5)
         {
            _loc2_ = 0;
            _loc3_ = 0;
            while(_loc3_ < _items.length)
            {
               _loc1_ = _items.getWithIndex(_loc3_) as FurnitureItem;
               _loc2_ += int(_loc1_.stuffData.getLegacyString());
               _loc3_++;
            }
            return _loc2_;
         }
         return _items.length;
      }
      
      public function getRecyclableCount() : int
      {
         var _loc3_:int = 0;
         var _loc1_:FurnitureItem = null;
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _items.length)
         {
            _loc1_ = _items.getWithIndex(_loc3_) as FurnitureItem;
            if(_loc1_.recyclable && !_loc1_.locked)
            {
               _loc2_++;
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function getTradeableCount() : int
      {
         var _loc3_:int = 0;
         var _loc1_:FurnitureItem = null;
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _items.length)
         {
            _loc1_ = _items.getWithIndex(_loc3_) as FurnitureItem;
            if(_loc1_.tradeable && !_loc1_.locked)
            {
               _loc2_++;
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function remove(param1:int) : FurnitureItem
      {
         var _loc2_:FurnitureItem = _items.getValue(param1);
         if(_loc2_)
         {
            _items.remove(param1);
            updateAllThumbDataVisuals();
            return _loc2_;
         }
         return null;
      }
      
      public function getItem(param1:int) : FurnitureItem
      {
         return _items.getValue(param1);
      }
      
      public function replaceItem(param1:int, param2:FurnitureItem) : void
      {
         _items.add(param1,param2);
         updateAllThumbDataVisuals();
      }
      
      public function getMinimumItemsToShowCounter() : int
      {
         return 2;
      }
      
      public function getUnlockedCount() : int
      {
         var _loc1_:FurnitureItem = null;
         var _loc3_:int = 0;
         if(category == 5)
         {
            return getTotalCount();
         }
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _items.length)
         {
            _loc1_ = _items.getWithIndex(_loc3_);
            if(!_loc1_.locked)
            {
               _loc2_++;
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function updateAllThumbDataVisuals() : void
      {
         if(_window == null)
         {
            return;
         }
         if(_window.disposed)
         {
            return;
         }
         updateItemImageVisual();
         updateBackgroundVisual();
         updateItemCountVisual();
         updateRecycleStatusVisual();
         updateSelectionVisual();
         updateRentStateVisual();
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         if(_window == null)
         {
            return;
         }
         if(_window.disposed)
         {
            return;
         }
         if(_SafeStr_7253 != param1)
         {
            return;
         }
         _SafeStr_7264 = param2;
         updateItemImageVisual();
      }
      
      public function imageFailed(param1:int) : void
      {
      }
      
      private function setFinalImage(param1:BitmapData) : void
      {
         _SafeStr_7264 = param1;
         _SafeStr_7852 = true;
         _SafeStr_7253 = -1;
         updateItemImageVisual();
      }
      
      private function setLoadingImage(param1:BitmapData) : void
      {
         _SafeStr_7264 = param1;
         _SafeStr_7852 = true;
         updateItemImageVisual();
      }
      
      private function updateRentStateVisual() : void
      {
         if(_window == null || Boolean(_window.disposed))
         {
            return;
         }
         var _loc2_:FurnitureItem = getAt(0);
         var _loc1_:IStaticBitmapWrapperWindow = _window.findChildByName("rent_state") as IStaticBitmapWrapperWindow;
         if(!_loc2_ || !isRented)
         {
            _loc1_.visible = false;
            return;
         }
         _loc1_.visible = isRented;
         var _loc3_:int = _SafeStr_6558.controller.getInteger("purchase.rent.warning_duration_seconds",172800);
         _loc1_.assetUri = !_loc2_.hasRentPeriodStarted ? "inventory_thumb_rent_not_started" : (_loc2_.secondsToExpiration < _loc3_ ? "inventory_thumb_rent_ending" : "inventory_thumb_rent_started");
      }
      
      private function updateItemCountVisual() : void
      {
         var _loc4_:ITextWindow = null;
         if(!_window)
         {
            return;
         }
         var _loc5_:int = getUnlockedCount();
         var _loc1_:* = _loc5_ >= getMinimumItemsToShowCounter();
         var _loc3_:_SafeCls_5959 = _window.findChildByName("number_container");
         _loc3_.visible = _loc1_;
         if(_loc1_)
         {
            _loc4_ = _window.findChildByName("number") as ITextWindow;
            _loc4_.text = String(_loc5_);
         }
         var _loc2_:_SafeCls_6139 = _window.findChildByName("bitmap") as _SafeCls_6139;
         if(_loc5_ <= 0)
         {
            _loc2_.blend = 0.2;
         }
         else
         {
            _loc2_.blend = 1;
         }
      }
      
      private function updateBackgroundVisual() : void
      {
         if(!_window)
         {
            return;
         }
         if(!_SafeStr_7308)
         {
            _SafeStr_7308 = _window.findChildByTag("BG_COLOR");
         }
         _SafeStr_7308.color = _hasUnseenItems ? 10275685 : 13421772;
      }
      
      private function updateSelectionVisual() : void
      {
         if(!_window)
         {
            return;
         }
         _window.findChildByName("outline").visible = isSelected;
      }
      
      private function updateRecycleStatusVisual() : void
      {
         if(!_window)
         {
            return;
         }
         var _loc1_:_SafeCls_5959 = _window.findChildByName("recyclable_container");
         if(_loc1_)
         {
            _loc1_.visible = _SafeStr_8513 && getRecyclableCount() > 0;
         }
      }
      
      private function updateItemImageVisual() : void
      {
         var _loc2_:ILimitedItemGridOverlayWidget = null;
         var _loc4_:_SafeCls_6062 = null;
         var _loc5_:_SafeCls_6062 = null;
         var _loc1_:IRarityItemGridOverlayWidget = null;
         if(!_window)
         {
            return;
         }
         if(stuffData.uniqueSerialNumber > 0)
         {
            _loc4_ = _SafeCls_6062(_window.findChildByName("unique_item_overlay_container"));
            _loc2_ = ILimitedItemGridOverlayWidget(_loc4_.widget);
            _loc4_.visible = true;
            _loc2_.serialNumber = stuffData.uniqueSerialNumber;
            _loc2_.animated = true;
            _window.findChildByName("unique_item_background_bitmap").visible = true;
         }
         else if(stuffData.rarityLevel >= 0)
         {
            _loc5_ = _SafeCls_6062(_window.findChildByName("rarity_item_overlay_container"));
            _loc1_ = IRarityItemGridOverlayWidget(_loc5_.widget);
            _loc1_.rarityLevel = stuffData.rarityLevel;
            _loc5_.visible = true;
         }
         var _loc3_:_SafeCls_6139 = _window.findChildByName("bitmap") as _SafeCls_6139;
         if(_loc3_)
         {
            _loc3_.bitmap = _SafeStr_7264;
         }
      }
      
      private function itemEventProc(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc3_:Boolean = false;
         switch(param1.type)
         {
            case "WME_UP":
               _SafeStr_7323 = false;
               _SafeStr_6558.cancelFurniInMover();
               break;
            case "WME_DOWN":
               _SafeStr_6558.removeSelections();
               isSelected = true;
               _SafeStr_7323 = true;
               _SafeStr_6558.updateActionView();
               _SafeStr_6558.categorySelection = this;
               break;
            case "WME_OUT":
               if(!_SafeStr_7323 || _SafeStr_6558.isTradingOpen)
               {
                  return;
               }
               _loc3_ = _SafeStr_6558.requestSelectedFurniPlacement(true);
               if(_loc3_)
               {
                  _SafeStr_7323 = false;
               }
               break;
            case "WME_CLICK":
               _SafeStr_7323 = false;
               break;
            case "WME_DOUBLE_CLICK":
               _SafeStr_6558.requestCurrentActionOnSelection();
               _SafeStr_7323 = false;
         }
      }
      
      private function initWindow() : void
      {
         createWindow();
         if(_icon != null)
         {
            setFinalImage(_icon);
         }
         else if(!_SafeStr_9559)
         {
            initImage();
         }
         _window.procedure = itemEventProc;
         _window.name = _roomEngine.getFurnitureType(type) + "." + category;
         if(stuffData && stuffData.getLegacyString() != "")
         {
            _window.name += ".s" + stuffData;
         }
         if(!isNaN(extra))
         {
            _window.name += ".e" + extra;
         }
         updateBackgroundVisual();
         updateItemCountVisual();
         updateItemImageVisual();
         updateRecycleStatusVisual();
         updateSelectionVisual();
         updateRentStateVisual();
         _SafeStr_4000 = true;
      }
      
      protected function createWindow() : void
      {
         _window = _SafeStr_6558.createItemWindow("inventory_thumb_xml");
      }
      
      private function getFurniItemName() : String
      {
         var _loc2_:String = null;
         var _loc1_:FurnitureItem = peek();
         if(_loc1_ == null)
         {
            return "";
         }
         switch(_SafeStr_2537 - 6)
         {
            case 0:
               _loc2_ = "poster_" + _loc1_.stuffData.getLegacyString() + "_name";
               break;
            case 2:
               var _loc3_:ISongInfo = _SafeStr_6558.soundManager.musicController.getSongInfo(_loc1_.extra);
               getSongInfo(_loc1_);
               return "";
            default:
               if(isWallItem)
               {
                  _loc2_ = "wallItem.name." + _loc1_.type;
                  break;
               }
               _loc2_ = "roomItem.name." + _loc1_.type;
         }
         return _SafeStr_6558.controller.localization.getLocalization(_loc2_);
      }
      
      public function isNft() : Boolean
      {
         var _loc1_:FurnitureItem = peek();
         if(_loc1_ == null)
         {
            return "";
         }
         var _loc3_:String = isWallItem ? "i" : "s";
         var _loc2_:_SafeCls_5982 = _SafeStr_6558.controller.getFurnitureData(_loc1_.type,_loc3_);
         if(_loc2_ == null)
         {
            return false;
         }
         return _loc2_.className.indexOf("nft_") == 0;
      }
      
      private function getFurniItemDesc() : String
      {
         var _loc2_:String = null;
         var _loc1_:FurnitureItem = peek();
         if(_loc1_ == null)
         {
            return "";
         }
         switch(_SafeStr_2537 - 6)
         {
            case 0:
               _loc2_ = "poster_" + _loc1_.stuffData.getLegacyString() + "_desc";
               break;
            case 2:
               var _loc3_:ISongInfo = _SafeStr_6558.soundManager.musicController.getSongInfo(_loc1_.extra);
               getSongInfo(_loc1_);
               return "";
            default:
               if(isWallItem)
               {
                  _loc2_ = "wallItem.desc." + _loc1_.type;
                  break;
               }
               _loc2_ = "roomItem.desc." + _loc1_.type;
         }
         return _SafeStr_6558.controller.localization.getLocalization(_loc2_);
      }
      
      private function getSongInfo(param1:FurnitureItem) : void
      {
         if(param1 == null)
         {
            return;
         }
         _SafeStr_8189 = -1;
         if(param1 != null)
         {
            if(param1.category == 8)
            {
               var _loc2_:int = param1.extra;
               var _loc3_:ISongInfo = _SafeStr_6558.soundManager.musicController.getSongInfo(0);
               _SafeStr_6558.soundManager.musicController.requestSongInfoWithoutSamples(0);
               _SafeStr_8189 = 0;
            }
         }
      }
      
      private function onSongInfoReceivedEvent(param1:SongInfoReceivedEvent) : void
      {
         if(param1.id == _SafeStr_8189)
         {
            _SafeStr_8189 = -1;
            _name = getFurniItemName();
            _SafeStr_2525 = getFurniItemDesc();
            if(_SafeStr_6558.getSelectedItem() == this)
            {
               _SafeStr_6558.updateActionView();
            }
         }
      }
      
      public function get selectedItemIndex() : int
      {
         if(_SafeStr_7656 >= _items.length)
         {
            _SafeStr_7656 = Math.max(0,_items.length - 1);
         }
         return _SafeStr_7656;
      }
      
      public function set selectedItemIndex(param1:int) : void
      {
         if(param1 >= _items.length)
         {
            param1 = 0;
         }
         _SafeStr_7656 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5982 = "_-111"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5993 = "_-y1q"
 * @identifier _SafeCls_6011 = "_-zr"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6123 = "_-d1X"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_2298 = "_-Th"
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_2525 = "_-61b"
 * @identifier _SafeStr_2537 = "_-mx"
 * @identifier _SafeStr_2830 = "_-84"
 * @identifier _SafeStr_3054 = "_-l1z"
 * @identifier _SafeStr_4000 = "_-31B"
 * @identifier _SafeStr_6558 = "_-b1t"
 * @identifier _SafeStr_7253 = "_-A1r"
 * @identifier _SafeStr_7264 = "_-k17"
 * @identifier _SafeStr_7308 = "_-N2V"
 * @identifier _SafeStr_7323 = "_-yQ"
 * @identifier _SafeStr_7656 = "_-92I"
 * @identifier _SafeStr_7852 = "_-XT"
 * @identifier _SafeStr_8189 = "_-E2I"
 * @identifier _SafeStr_8513 = "_-m16"
 * @identifier _SafeStr_8735 = "_-Q1m"
 * @identifier _SafeStr_9066 = "_-jj"
 * @identifier _SafeStr_9559 = "_-r1V"
 */
