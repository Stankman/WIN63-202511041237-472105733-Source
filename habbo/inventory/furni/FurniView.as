package com.sulake.habbo.inventory.furni
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IInteractiveWindow;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6144;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.inventory.IInventoryView;
   import com.sulake.habbo.inventory.items.FurnitureItem;
   import com.sulake.habbo.inventory.items.GroupItem;
   import com.sulake.habbo.inventory.items._SafeCls_6011;
   import com.sulake.habbo.inventory.marketplace.MarketplaceModel;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.object.data.MapStuffData;
   import com.sulake.habbo.room.preview.RoomPreviewer;
   import com.sulake.habbo.session.furniture._SafeCls_5982;
   import com.sulake.habbo.utils.FriendlyTime;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.habbo.window.widgets.ILimitedItemPreviewOverlayWidget;
   import com.sulake.habbo.window.widgets.IRarityItemPreviewOverlayWidget;
   import com.sulake.habbo.window.widgets.IRoomPreviewerWidget;
   import com.sulake.room.utils.Vector3d;
   
   public class FurniView implements IInventoryView, _SafeCls_75
   {
      
      private static const STATE_NULL:int = 0;
      
      private static const STATE_INITIALIZING:int = 1;
      
      private static const STATE_EMPTY:int = 2;
      
      private static const STATE_CONTENT:int = 3;
      
      private static const UNSEEN_SYMBOL_MARGIN:int = 4;
      
      private var _SafeStr_9727:String = "";
      
      private var _windowManager:_SafeCls_4295;
      
      private var _SafeStr_7240:_SafeCls_55;
      
      private var _SafeStr_6543:_SafeCls_5986;
      
      private var _SafeStr_7020:FurniGridView;
      
      private var _SafeStr_6558:FurniModel;
      
      private var _marketplace:MarketplaceModel;
      
      private var _roomEngine:IRoomEngine;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_8156:int = 0;
      
      private var _SafeStr_7651:ILimitedItemPreviewOverlayWidget;
      
      private var _SafeStr_7884:IRarityItemPreviewOverlayWidget;
      
      private var _SafeStr_6635:IItemListWindow;
      
      private var _SafeStr_8200:_SafeCls_5973;
      
      private var _SafeStr_9121:_SafeCls_5973;
      
      private var _SafeStr_9175:_SafeCls_5973;
      
      private var _offerInTradingButton:_SafeCls_5973;
      
      private var _offerInTradingCountButton:ITextFieldWindow;
      
      private var _SafeStr_9389:_SafeCls_5973;
      
      private var _SafeStr_9365:_SafeCls_5973;
      
      private var _SafeStr_9154:_SafeCls_5973;
      
      private var _SafeStr_4000:Boolean = false;
      
      private var _SafeStr_6732:RoomPreviewer;
      
      private var _SafeStr_8777:int = 0;
      
      public function FurniView(param1:FurniModel, param2:MarketplaceModel, param3:_SafeCls_4295, param4:_SafeCls_55, param5:IRoomEngine)
      {
         super();
         _SafeStr_6558 = param1;
         _marketplace = param2;
         _SafeStr_7240 = param4;
         _windowManager = param3;
         _roomEngine = param5;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get isVisible() : Boolean
      {
         return _SafeStr_6543 && _SafeStr_6543.parent != null && _SafeStr_6543.visible;
      }
      
      public function get isInitialized() : Boolean
      {
         return _SafeStr_4000;
      }
      
      public function get currentPageItems() : Vector.<GroupItem>
      {
         return _SafeStr_7020 ? _SafeStr_7020.currentPageItems : null;
      }
      
      public function get grid() : FurniGridView
      {
         return _SafeStr_7020;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_SafeStr_6558 && _SafeStr_6558.controller)
            {
               _SafeStr_6558.controller.removeUpdateReceiver(this);
            }
            _SafeStr_6558 = null;
            _marketplace = null;
            _SafeStr_7240 = null;
            _windowManager = null;
            _roomEngine = null;
            if(_SafeStr_7651)
            {
               _SafeStr_7651.dispose();
               _SafeStr_7651 = null;
            }
            if(_SafeStr_7884)
            {
               _SafeStr_7884.dispose();
               _SafeStr_7884 = null;
            }
            if(_SafeStr_6543)
            {
               _SafeStr_6543.dispose();
               _SafeStr_6543 = null;
            }
            _disposed = true;
         }
      }
      
      public function getWindowContainer() : _SafeCls_5986
      {
         if(!_SafeStr_4000)
         {
            init();
         }
         if(_SafeStr_6543 == null)
         {
            return null;
         }
         if(_SafeStr_6543.disposed)
         {
            return null;
         }
         updateActionButtons(false);
         return _SafeStr_6543;
      }
      
      public function setViewToState() : void
      {
         var _loc1_:int = 0;
         if(!_SafeStr_6558.isListInited())
         {
            _loc1_ = 1;
         }
         else if(!_SafeStr_6558.furniData || _SafeStr_6558.furniData.length == 0)
         {
            _loc1_ = 2;
         }
         else
         {
            _loc1_ = 3;
         }
         if(_SafeStr_8156 == _loc1_)
         {
            return;
         }
         _SafeStr_8156 = _loc1_;
         updateContainerVisibility();
      }
      
      public function clearViews() : void
      {
         updateActionView();
      }
      
      public function getFirstThumb() : _SafeCls_5986
      {
         return _SafeStr_7020 != null ? _SafeStr_7020.getFirstThumb() : null;
      }
      
      public function updateActionView() : void
      {
         var _loc4_:FurnitureItem = null;
         var _loc5_:String = null;
         if(_SafeStr_6543 == null)
         {
            return;
         }
         if(_SafeStr_6543.disposed)
         {
            return;
         }
         updateContainerVisibility();
         var _loc6_:Boolean = false;
         var _loc7_:GroupItem = _SafeStr_6558.getSelectedItem();
         if(_loc7_ != null && _loc7_.peek() != null)
         {
            if(_loc7_.selectedItemIndex >= 0)
            {
               _loc4_ = _loc7_.getAt(_loc7_.selectedItemIndex);
               if(!_loc4_)
               {
                  _loc4_ = _loc7_.peek();
               }
            }
            else
            {
               _loc4_ = _loc7_.peek();
            }
            _loc6_ = true;
            _loc5_ = _roomEngine.getWallItemType(_loc4_.type);
            _SafeStr_6543.findChildByName("nextItemButton").visible = _SafeStr_6543.findChildByName("viewItemButton").visible = _loc5_ && _loc5_.indexOf("external_image_wallitem") != -1;
            _SafeStr_6543.findChildByName("furni_preview_widget").visible = true;
            var _loc10_:String = _roomEngine.getRoomStringValue(_roomEngine.activeRoomId,"room_wall_type");
            var _loc19_:String = _roomEngine.getRoomStringValue(_roomEngine.activeRoomId,"room_floor_type");
            var _loc8_:String = _roomEngine.getRoomStringValue(_roomEngine.activeRoomId,"room_landscape_type");
            _loc10_ = "101";
            _loc19_ = "101";
            _loc8_ = "1.1";
            _SafeStr_6732.reset(false);
            _SafeStr_6732.updateObjectRoom(null,null,null);
            if(_loc4_.category == 2 || _loc4_.category == 3 || _loc4_.category == 4)
            {
               _SafeStr_6732.updateRoomWallsAndFloorVisibility(true,true);
               var _loc17_:String = _loc4_.category == 3 ? _loc7_.stuffData.getLegacyString() : null;
               var _loc3_:String = _loc4_.category == 2 ? _loc7_.stuffData.getLegacyString() : null;
               var _loc20_:String = _loc4_.category == 4 ? _loc7_.stuffData.getLegacyString() : null;
               _SafeStr_6732.updateObjectRoom(null,null,null);
               if(_loc4_.category == 4)
               {
                  var _loc12_:_SafeCls_5982 = _SafeStr_6558.controller.getFurnitureDataByName("ads_twi_windw","i");
                  _SafeStr_6732.addWallItemIntoRoom(null.id,new Vector3d(90,0,0),null.customParams);
               }
            }
            else if(_loc7_.isWallItem)
            {
               _SafeStr_6732.updateRoomWallsAndFloorVisibility(true,true);
               _SafeStr_6732.addWallItemIntoRoom(_loc7_.type,new Vector3d(90,0,0),_loc4_.stuffData.getLegacyString());
            }
            else
            {
               _SafeStr_6732.updateRoomWallsAndFloorVisibility(false,true);
               _SafeStr_6732.addFurnitureIntoRoom(_loc7_.type,new Vector3d(90,0,0),_loc7_.stuffData,_loc7_.extra.toString());
            }
            var _loc14_:IStaticBitmapWrapperWindow = _SafeStr_6543.findChildByName("tradeable_icon") as IStaticBitmapWrapperWindow;
            var _loc18_:ITextWindow = _SafeStr_6543.findChildByName("tradeable_number") as ITextWindow;
            var _loc16_:IRegionWindow = _SafeStr_6543.findChildByName("tradeable_info_region") as IRegionWindow;
            _loc14_ = _SafeStr_6543.findChildByName("recyclable_icon") as IStaticBitmapWrapperWindow;
            _loc18_ = _SafeStr_6543.findChildByName("recyclable_number") as ITextWindow;
            _loc16_ = _SafeStr_6543.findChildByName("recyclable_info_region") as IRegionWindow;
            var _loc1_:_SafeCls_6062 = _SafeCls_6062(_SafeStr_6543.findChildByName("unique_limited_item_overlay_widget"));
            if(_loc4_.stuffData && _loc4_.stuffData.uniqueSerialNumber > 0)
            {
               if(_SafeStr_7651 == null)
               {
                  _SafeStr_7651 = ILimitedItemPreviewOverlayWidget(null.widget);
               }
               _SafeStr_7651.serialNumber = _loc4_.stuffData.uniqueSerialNumber;
               _SafeStr_7651.seriesSize = _loc4_.stuffData.uniqueSeriesSize;
               null.visible = true;
            }
            else
            {
               null.visible = false;
            }
            var _loc11_:_SafeCls_6062 = _SafeCls_6062(_SafeStr_6543.findChildByName("rarity_item_overlay_widget"));
            if(_loc4_.stuffData && _loc4_.stuffData.rarityLevel >= 0)
            {
               if(_SafeStr_7884 == null)
               {
                  _SafeStr_7884 = IRarityItemPreviewOverlayWidget(null.widget);
               }
               _SafeStr_7884.rarityLevel = _loc4_.stuffData.rarityLevel;
               null.visible = true;
            }
            else
            {
               null.visible = false;
            }
         }
         else
         {
            _SafeStr_6543.findChildByName("furni_preview_widget").visible = _SafeStr_6543.findChildByName("nextItemButton").visible = _SafeStr_6543.findChildByName("viewItemButton").visible = false;
            _loc14_ = _SafeStr_6543.findChildByName("tradeable_icon") as IStaticBitmapWrapperWindow;
            _loc18_ = _SafeStr_6543.findChildByName("tradeable_number") as ITextWindow;
            _loc16_ = _SafeStr_6543.findChildByName("tradeable_info_region") as IRegionWindow;
            _loc14_ = _SafeStr_6543.findChildByName("recyclable_icon") as IStaticBitmapWrapperWindow;
            _loc18_ = _SafeStr_6543.findChildByName("recyclable_number") as ITextWindow;
            _loc16_ = _SafeStr_6543.findChildByName("recyclable_info_region") as IRegionWindow;
         }
         var _loc2_:Boolean = _SafeStr_6558.isTradingOpen;
         updateActionButtons(_loc6_);
         if(_loc7_ && _loc4_)
         {
            _SafeStr_6543.findChildByName("furni_name").caption = _loc7_.name;
            if(_loc4_ && _roomEngine.getWallItemType(_loc4_.type) == "external_image_wallitem")
            {
               _SafeStr_6543.findChildByName("furni_description").caption = _loc4_.stuffData.getJSONValue("m");
            }
            else
            {
               _SafeStr_6543.findChildByName("furni_description").caption = _loc7_.description;
            }
         }
         else
         {
            _SafeStr_6543.findChildByName("furni_name").caption = "";
            _SafeStr_6543.findChildByName("furni_description").caption = "";
         }
         var _loc15_:ITextWindow = _SafeStr_6543.findChildByName("furni_extra") as ITextWindow;
         if(_loc15_ != null)
         {
            if(_loc4_ != null && _loc4_.stuffData != null && _loc4_.stuffData.rarityLevel >= 0)
            {
               var _loc13_:String = (_loc4_.stuffData as MapStuffData).getValue("rarity");
               if(_loc13_ != null)
               {
                  _windowManager.registerLocalizationParameter("inventory.rarity","rarity",String(_loc4_.stuffData.rarityLevel));
                  _loc15_.text = _SafeStr_6558.localization.getLocalization("inventory.rarity");
                  _loc15_.visible = true;
               }
            }
            else
            {
               _loc15_.text = "";
            }
         }
         updateRentedItem();
      }
      
      public function displayItemInfo(param1:GroupItem) : void
      {
         if(_SafeStr_6543 == null)
         {
            return;
         }
         if(_SafeStr_6543.disposed)
         {
            return;
         }
         var _loc2_:FurnitureItem = param1.peek();
         if(_loc2_.isWallItem)
         {
            _SafeStr_6732.addWallItemIntoRoom(_loc2_.type,new Vector3d(90,0,0),_loc2_.stuffData.getLegacyString());
         }
         else
         {
            _SafeStr_6732.addFurnitureIntoRoom(_loc2_.type,new Vector3d(90,0,0),_loc2_.stuffData);
         }
         _SafeStr_8200.disable();
         _offerInTradingButton.disable();
         _offerInTradingCountButton.disable();
      }
      
      public function addItems(param1:Vector.<GroupItem>) : void
      {
         if(_SafeStr_7020)
         {
            _SafeStr_7020.setItems(param1);
         }
      }
      
      public function updateGridFilters() : void
      {
         if(_SafeStr_6543 == null || Boolean(_SafeStr_6543.disposed))
         {
            return;
         }
         var _loc4_:_SafeCls_6144 = _SafeStr_6543.findChildByName("filter.options") as _SafeCls_6144;
         var _loc2_:_SafeCls_6144 = _SafeStr_6543.findChildByName("placement.options") as _SafeCls_6144;
         var _loc3_:String = _SafeStr_6543.findChildByName("filter").caption;
         var _loc1_:String = _loc4_.enumerateSelection()[_loc4_.selection];
         _SafeStr_7020.setFilter(_loc4_.selection,_loc1_,_SafeStr_6558.showingRentedFurni,_SafeStr_6558.controller.mergeRentFurni,_loc3_,_loc2_.selection,_SafeStr_6558.showingNfts);
      }
      
      public function resetFilters(param1:String) : void
      {
         var _loc3_:_SafeCls_6144 = _SafeStr_6543.findChildByName("filter.options") as _SafeCls_6144;
         var _loc2_:_SafeCls_6144 = _SafeStr_6543.findChildByName("placement.options") as _SafeCls_6144;
         _loc3_.selection = 0;
         switch(param1)
         {
            case "furni":
               _loc2_.selection = _loc2_.numMenuItems > 2 ? 2 : 0;
               _loc2_.disable();
               break;
            case "rentables":
               _loc2_.selection = _SafeStr_8777;
               _loc2_.enable();
         }
         if(_SafeStr_9727 != param1)
         {
            _SafeStr_6543.findChildByName("filter").caption = "";
            _SafeStr_6543.findChildByName("clear_filter_button").visible = false;
         }
         _SafeStr_9727 = param1;
         updateGridFilters();
      }
      
      private function init() : void
      {
         _SafeStr_6543 = _SafeStr_6558.controller.view.getView("furni");
         _SafeStr_6543.enableLookupCache();
         _SafeStr_6543.visible = false;
         _SafeStr_6543.procedure = windowEventProc;
         var _loc1_:IItemGridWindow = _SafeStr_6543.findChildByName("item_grid") as IItemGridWindow;
         var _loc3_:IItemListWindow = _SafeStr_6543.findChildByName("item_grid_pages") as IItemListWindow;
         _loc3_.enableScrollByDragging = true;
         _SafeStr_7020 = new FurniGridView(_loc1_,_loc3_);
         populateFilterOptions();
         _SafeStr_6635 = _SafeStr_6543.findChildByName("preview_element_list") as IItemListWindow;
         _SafeStr_8200 = _SafeStr_6635.removeListItem(_SafeStr_6635.getListItemByName("placeinroom_btn")) as _SafeCls_5973;
         _SafeStr_9365 = _SafeStr_6635.removeListItem(_SafeStr_6635.getListItemByName("extendrent_btn")) as _SafeCls_5973;
         _SafeStr_9154 = _SafeStr_6635.removeListItem(_SafeStr_6635.getListItemByName("buyrenteditem_btn")) as _SafeCls_5973;
         _SafeStr_9121 = _SafeStr_6635.removeListItem(_SafeStr_6635.getListItemByName("goto_room_btn")) as _SafeCls_5973;
         _SafeStr_9389 = _SafeStr_6635.removeListItem(_SafeStr_6635.getListItemByName("use_btn")) as _SafeCls_5973;
         _offerInTradingCountButton = _SafeStr_6635.removeListItem(_SafeStr_6635.getListItemByName("offertotrade_cnt")) as ITextFieldWindow;
         _offerInTradingButton = _SafeStr_6635.removeListItem(_SafeStr_6635.getListItemByName("offertotrade_btn")) as _SafeCls_5973;
         _SafeStr_9175 = _SafeStr_6635.removeListItem(_SafeStr_6635.getListItemByName("sell_btn")) as _SafeCls_5973;
         var _loc2_:IRoomPreviewerWidget = (_SafeStr_6543.findChildByName("furni_preview_widget") as _SafeCls_6062).widget as IRoomPreviewerWidget;
         _SafeStr_6732 = _loc2_.roomPreviewer;
         _SafeStr_6558.controller.registerUpdateReceiver(this,1);
         setViewToState();
         _SafeStr_4000 = true;
      }
      
      private function fixPreviewHeightInTrading() : void
      {
         var _loc1_:_SafeCls_6062 = _SafeStr_6543.findChildByName("furni_preview_widget") as _SafeCls_6062;
         var _loc2_:IRoomPreviewerWidget = (_SafeStr_6543.findChildByName("furni_preview_widget") as _SafeCls_6062).widget as IRoomPreviewerWidget;
         _loc2_.roomPreviewer.modifyRoomCanvas(_loc1_.width,_loc1_.height);
      }
      
      private function updateActionButtons(param1:Boolean) : void
      {
         if(_SafeStr_6558.isTradingOpen)
         {
            fixPreviewHeightInTrading();
         }
         removeButtons();
         var _loc2_:Boolean = _SafeStr_6558.isTradingOpen;
         var _loc6_:GroupItem = _SafeStr_6558.getSelectedItem();
         var _loc3_:FurnitureItem = null;
         if(_loc6_)
         {
            _loc3_ = _loc6_.peek();
         }
         if(_loc3_ == null)
         {
            return;
         }
         var _loc10_:_SafeCls_5982 = _SafeStr_6558.controller.getFurnitureData(_loc3_.type,_loc3_.isWallItem ? "i" : "s");
         var _loc9_:Boolean = param1 && _marketplace && _marketplace.isEnabled && _loc3_.sellable && !_SafeStr_6558.controller.sessionData.isAccountSafetyLocked() && !_loc2_;
         var _loc5_:Boolean = _SafeStr_6558.isPrivateRoom && param1 && (_loc3_.category == 16 || _loc3_.category == 14 || _loc3_.category == 15 || _loc3_.category == 13 || _loc3_.category == 20);
         var _loc4_:Boolean = true;
         if(_loc3_.isRented)
         {
            if(_loc3_.flatId > -1)
            {
               _loc4_ = false;
            }
         }
         var _loc11_:* = _loc3_.flatId > -1;
         var _loc7_:Boolean = _loc3_.isRented && _loc4_ && _loc10_ && _loc10_.rentCouldBeUsedForBuyout;
         var _loc8_:Boolean = _loc3_.isRented && _loc4_ && _loc10_ && _loc10_.purchaseCouldBeUsedForBuyout;
         if(_loc10_ && _loc10_.isExternalImageType)
         {
            _loc9_ = false;
         }
         updateButtonAvailability(_SafeStr_8200,!_loc2_ && _loc4_);
         updateButtonAvailability(_SafeStr_9365,!_loc2_ && _loc7_);
         updateButtonAvailability(_SafeStr_9154,!_loc2_ && _loc8_);
         updateButtonAvailability(_SafeStr_9121,!_loc2_ && _loc11_);
         updateButtonAvailability(_offerInTradingCountButton,_loc2_ && _SafeStr_6558.controller.getBoolean("multi.item.trading.enabled"));
         updateButtonAvailability(_offerInTradingButton,_loc2_);
         updateButtonAvailability(_SafeStr_9175,_loc9_);
         updateButtonAvailability(_SafeStr_9389,_loc5_);
         if(param1 && _SafeStr_6558.isPrivateRoom)
         {
            _SafeStr_8200.enable();
         }
         else
         {
            _SafeStr_8200.disable();
         }
         if(param1 && _loc6_ != null && _loc3_ != null && _SafeStr_6558.canUserOfferToTrade())
         {
            if(_loc6_.getUnlockedCount() && _loc3_.tradeable)
            {
               _offerInTradingButton.enable();
               _offerInTradingCountButton.enable();
            }
            else
            {
               _offerInTradingButton.disable();
               _offerInTradingCountButton.disable();
            }
         }
         else
         {
            _offerInTradingButton.disable();
            _offerInTradingCountButton.disable();
         }
      }
      
      private function updateButtonAvailability(param1:IInteractiveWindow, param2:Boolean) : void
      {
         if(_SafeStr_6635.getListItemByName(param1.name) == null)
         {
            if(param2)
            {
               _SafeStr_6635.addListItem(param1);
            }
         }
         else if(!param2)
         {
            _SafeStr_6635.removeListItem(param1);
         }
      }
      
      private function removeButtons() : void
      {
         _SafeStr_6635.removeListItem(_SafeStr_8200);
         _SafeStr_6635.removeListItem(_SafeStr_9365);
         _SafeStr_6635.removeListItem(_SafeStr_9154);
         _SafeStr_6635.removeListItem(_SafeStr_9121);
         _SafeStr_6635.removeListItem(_SafeStr_9389);
         _SafeStr_6635.removeListItem(_offerInTradingCountButton);
         _SafeStr_6635.removeListItem(_offerInTradingButton);
         _SafeStr_6635.removeListItem(_SafeStr_9175);
      }
      
      private function updateContainerVisibility() : void
      {
         if(!_SafeStr_4000)
         {
            return;
         }
         if(_SafeStr_6558.controller.currentCategoryId != "furni" && _SafeStr_6558.controller.currentCategoryId != "rentables")
         {
            return;
         }
         var _loc1_:_SafeCls_5986 = _SafeStr_6558.controller.view.loadingContainer;
         var _loc4_:_SafeCls_5986 = _SafeStr_6558.controller.view.emptyContainer;
         var _loc5_:_SafeCls_5986 = _SafeStr_6543.findChildByName("grid_container") as _SafeCls_5986;
         var _loc2_:_SafeCls_5986 = _SafeStr_6543.findChildByName("preview_container") as _SafeCls_5986;
         var _loc3_:_SafeCls_5986 = _SafeStr_6543.findChildByName("options_container") as _SafeCls_5986;
         switch(_SafeStr_8156 - 1)
         {
            case 0:
               if(_loc1_)
               {
                  _loc1_.visible = true;
               }
               if(_loc4_)
               {
                  _loc4_.visible = false;
               }
               _loc5_.visible = false;
               _loc2_.visible = false;
               _loc3_.visible = false;
               break;
            case 1:
               if(_loc1_)
               {
                  _loc1_.visible = false;
               }
               if(_loc4_)
               {
                  _loc4_.visible = true;
               }
               _loc5_.visible = false;
               _loc2_.visible = false;
               _loc3_.visible = false;
               break;
            case 2:
               if(_loc1_)
               {
                  _loc1_.visible = false;
               }
               if(_loc4_)
               {
                  _loc4_.visible = false;
               }
               _loc5_.visible = true;
               _loc2_.visible = true;
               _loc3_.visible = true;
         }
      }
      
      private function showNextPreviewItem() : void
      {
         _SafeStr_6558.getSelectedItem().selectedItemIndex++;
         updateActionView();
      }
      
      private function windowEventProc(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc9_:GroupItem = null;
         var _loc3_:_SafeCls_6011 = null;
         var _loc6_:WindowKeyboardEvent = null;
         if(param1.type == "WME_CLICK")
         {
            switch(param2.name)
            {
               case "placeinroom_btn":
               case "furni_preview_region":
                  if(!_SafeStr_6558.isTradingOpen)
                  {
                     _SafeStr_6558.requestSelectedFurniPlacement(false);
                  }
                  break;
               case "nextItemButton":
                  showNextPreviewItem();
                  break;
               case "viewItemButton":
                  var _loc4_:GroupItem = _SafeStr_6558.getSelectedItem();
                  var _loc5_:FurnitureItem = _loc4_.getAt(_loc4_.selectedItemIndex);
                  if(!_loc5_)
                  {
                     _loc5_ = null.peek();
                  }
                  _roomEngine.showUseProductSelection(null.ref,null.type,null.id);
                  break;
               case "goto_room_btn":
                  _SafeStr_6558.gotoRoom();
                  break;
               case "offertotrade_btn":
                  var _loc8_:int = Math.max(1,int(_offerInTradingCountButton.caption));
                  if(_loc8_ != int(_offerInTradingCountButton.caption))
                  {
                     _offerInTradingCountButton.caption = String(0);
                  }
                  _SafeStr_6558.requestSelectedFurniToTrading(0,_offerInTradingCountButton);
                  break;
               case "sell_btn":
                  _SafeStr_6558.requestSelectedFurniSelling();
                  break;
               case "use_btn":
                  _SafeStr_6558.showUseProductSelection();
                  break;
               case "extendrent_btn":
                  _SafeStr_6558.extendRentPeriod();
                  break;
               case "buyrenteditem_btn":
                  _SafeStr_6558.buyRentedItem();
                  break;
               case "clear_filter_button":
                  _SafeStr_6543.findChildByName("filter").caption = "";
                  param2.visible = false;
                  updateGridFilters();
                  break;
               default:
                  _SafeStr_6558.cancelFurniInMover();
            }
         }
         else if(param1.type == "WME_DOWN")
         {
            var _loc10_:* = param2.name;
            if("furni_preview_region" === _loc10_)
            {
               _loc9_ = _SafeStr_6558.getSelectedItem();
               if(_loc9_ == null)
               {
                  return;
               }
               _loc3_ = _loc9_.peek();
               if(_loc3_.category == 2 || _loc3_.category == 3 || _loc3_.category == 4)
               {
                  return;
               }
               if(!_SafeStr_6558.isTradingOpen)
               {
                  _SafeStr_6558.requestSelectedFurniPlacement(false);
               }
            }
         }
         else if(param1.type == "WKE_KEY_UP")
         {
            _loc6_ = param1 as WindowKeyboardEvent;
            _loc10_ = param2.name;
            if("filter" === _loc10_)
            {
               _SafeStr_6543.findChildByName("clear_filter_button").visible = param2.caption.length > 0;
               if(_loc6_.keyCode == 13)
               {
                  updateGridFilters();
               }
            }
         }
         if(param1.type == "WE_SELECTED")
         {
            switch(param2.name)
            {
               case "filter.options":
                  updateGridFilters();
                  break;
               case "placement.options":
                  var _loc7_:_SafeCls_6144 = _SafeStr_6543.findChildByName("placement.options") as _SafeCls_6144;
                  if(_SafeStr_6558.controller.currentCategoryId == "rentables")
                  {
                     _SafeStr_8777 = null.selection;
                  }
                  updateGridFilters();
            }
         }
      }
      
      private function populateFilterOptions() : void
      {
         var _loc3_:_SafeCls_6144 = _SafeStr_6543.findChildByName("filter.options") as _SafeCls_6144;
         var _loc1_:Array = [];
         _loc1_.push(_SafeStr_6558.controller.localization.getLocalization("inventory.filter.option.everything","Everything"));
         _loc1_.push(_SafeStr_6558.controller.localization.getLocalization("inventory.furni.tab.floor","Floor"));
         _loc1_.push(_SafeStr_6558.controller.localization.getLocalization("inventory.furni.tab.wall","Wall"));
         _loc3_.populate(_loc1_);
         _loc3_.selection = 0;
         var _loc2_:_SafeCls_6144 = _SafeStr_6543.findChildByName("placement.options") as _SafeCls_6144;
         _loc1_ = [];
         _loc1_.push(_SafeStr_6558.controller.localization.getLocalization("inventory.placement.option.anywhere","Anywhere"));
         _loc1_.push(_SafeStr_6558.controller.localization.getLocalization("inventory.placement.option.inroom","In room"));
         _loc1_.push(_SafeStr_6558.controller.localization.getLocalization("inventory.placement.option.notinroom","Not in room"));
         _loc2_.populate(_loc1_);
         _loc2_.selection = 2;
         _SafeStr_8777 = 2;
         _SafeStr_6543.findChildByName("filter").caption = "";
         _SafeStr_6543.findChildByName("items.shown").visible = false;
         _SafeStr_6543.invalidate();
      }
      
      public function updateRentedItem() : void
      {
         if(_SafeStr_6558 == null)
         {
            return;
         }
         var _loc2_:GroupItem = _SafeStr_6558.getSelectedItem();
         var _loc1_:FurnitureItem = null;
         if(_loc2_)
         {
            _loc1_ = _loc2_.peek();
         }
         if(_loc1_ == null)
         {
            return;
         }
         if(!_loc1_.isRented)
         {
            return;
         }
         var _loc3_:_SafeCls_5959 = _SafeStr_6543.findChildByName("furni_extra") as ITextWindow;
         if(_loc3_ == null)
         {
            return;
         }
         _loc3_.visible = true;
         if(_loc1_.hasRentPeriodStarted)
         {
            _SafeStr_6558.controller.localization.registerParameter("inventory.rent.expiration","time",FriendlyTime.getFriendlyTime(_SafeStr_6558.controller.localization,_loc1_.secondsToExpiration));
            _loc3_.caption = _SafeStr_6558.controller.localization.getLocalization("inventory.rent.expiration");
         }
         else
         {
            _SafeStr_6558.controller.localization.registerParameter("inventory.rent.inactive","time",FriendlyTime.getFriendlyTime(_SafeStr_6558.controller.localization,_loc1_.secondsToExpiration));
            _loc3_.caption = _SafeStr_6558.controller.localization.getLocalization("inventory.rent.inactive");
         }
      }
      
      public function update(param1:uint) : void
      {
         if(_SafeStr_6732 != null)
         {
            _SafeStr_6732.updatePreviewRoomView();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5982 = "_-111"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6011 = "_-zr"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6144 = "_-Qo"
 * @identifier _SafeStr_4000 = "_-31B"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_6558 = "_-b1t"
 * @identifier _SafeStr_6635 = "_-C1p"
 * @identifier _SafeStr_6732 = "_-71l"
 * @identifier _SafeStr_7020 = "_-R1i"
 * @identifier _SafeStr_7240 = "_-825"
 * @identifier _SafeStr_7651 = "_-u1w"
 * @identifier _SafeStr_7884 = "_-aq"
 * @identifier _SafeStr_8156 = "_-42h"
 * @identifier _SafeStr_8200 = "_-G23"
 * @identifier _SafeStr_8777 = "_-81y"
 * @identifier _SafeStr_9121 = "_-We"
 * @identifier _SafeStr_9154 = "_-l1k"
 * @identifier _SafeStr_9175 = "_-D27"
 * @identifier _SafeStr_9365 = "_-j1s"
 * @identifier _SafeStr_9389 = "_-F1M"
 * @identifier _SafeStr_9727 = "_-I1T"
 */
