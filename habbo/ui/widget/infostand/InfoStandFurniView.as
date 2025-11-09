package com.sulake.habbo.ui.widget.infostand
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IIconWindow;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6057;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.session.furniture._SafeCls_5982;
   import com.sulake.habbo.tracking.HabboTracking;
   import com.sulake.habbo.tracking._SafeCls_4304;
   import com.sulake.habbo.ui.widget.events.RoomWidgetFurniInfoUpdateEvent;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetFurniActionMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetGetBadgeDetailsMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetOpenProfileMessage;
   import com.sulake.habbo.utils.FriendlyTime;
   import com.sulake.habbo.utils._SafeCls_6145;
   import com.sulake.habbo.window.widgets.ILimitedItemPreviewOverlayWidget;
   import com.sulake.habbo.window.widgets.IRarityItemPreviewOverlayWidget;
   import com.sulake.habbo.window.widgets._SafeCls_6241;
   import com.sulake.room.object.IRoomObject;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class InfoStandFurniView
   {
      
      private static const _SafeStr_10774:int = -12345678;
      
      protected var _window:IItemListWindow;
      
      protected var _SafeStr_6858:_SafeCls_5986;
      
      protected var _SafeStr_9701:_SafeCls_5959;
      
      protected var _SafeStr_6553:_SafeCls_6057;
      
      protected var _SafeStr_6556:IItemListWindow;
      
      protected var _catalog:IHabboCatalog;
      
      protected var _habboTracking:_SafeCls_4304;
      
      protected var _SafeStr_6789:_SafeCls_5959;
      
      protected var _SafeStr_8596:_SafeCls_5959;
      
      protected var _SafeStr_6804:_SafeCls_5959;
      
      protected var _SafeStr_6811:_SafeCls_5959;
      
      protected var _SafeStr_6791:_SafeCls_5959;
      
      private var _SafeStr_6997:int;
      
      private var _SafeStr_3064:int = 0;
      
      protected var _SafeStr_6541:InfoStandWidget;
      
      protected var _SafeStr_6615:IItemListWindow;
      
      private const _SafeStr_10168:int = 0;
      
      private const _SafeStr_10654:int = 1;
      
      private const _SafeStr_10432:int = 2;
      
      public function InfoStandFurniView(param1:InfoStandWidget, param2:String, param3:IHabboCatalog)
      {
         _SafeStr_6997 = _SafeStr_10168;
         super();
         _SafeStr_6541 = param1;
         _catalog = param3;
         _habboTracking = HabboTracking.getInstance();
         createWindow(param2);
      }
      
      public function dispose() : void
      {
         _catalog = null;
         _SafeStr_6541 = null;
         _window.dispose();
         _window = null;
      }
      
      public function get window() : IItemListWindow
      {
         return _window;
      }
      
      protected function createWindow(param1:String) : void
      {
         var _loc4_:XmlAsset = _SafeStr_6541.assets.getAssetByName("furni_view") as XmlAsset;
         _window = _SafeStr_6541.windowManager.buildFromXML(_loc4_.content as XML) as IItemListWindow;
         if(_window == null)
         {
            throw new Error("Failed to construct window from XML!");
         }
         _SafeStr_6553 = _window.getListItemByName("info_border") as _SafeCls_6057;
         _SafeStr_6556 = _window.getListItemByName("button_list") as IItemListWindow;
         _SafeStr_6858 = _window.getListItemByName("custom_variables") as _SafeCls_5986;
         if(!_SafeStr_6541.handler.container.sessionDataManager.hasSecurity(5))
         {
            _SafeStr_6858.dispose();
            _SafeStr_6858 = null;
         }
         if(_SafeStr_6858 != null)
         {
            _SafeStr_6858.procedure = customVarsWindowProcedure;
            _SafeStr_9701 = IItemListWindow(_SafeStr_6858.findChildByName("variable_list")).removeListItemAt(0);
         }
         if(_SafeStr_6553 != null)
         {
            _SafeStr_6615 = _SafeStr_6553.findChildByName("infostand_element_list") as IItemListWindow;
         }
         _window.name = param1;
         _SafeStr_6541.mainContainer.addChild(_window);
         var _loc3_:_SafeCls_5959 = _SafeStr_6553.findChildByTag("close");
         if(_loc3_ != null)
         {
            _loc3_.addEventListener("WME_CLICK",onClose);
         }
         if(_SafeStr_6556 != null)
         {
            var _loc5_:int = 0;
            while(0 < _SafeStr_6556.numListItems)
            {
               var _loc2_:_SafeCls_5959 = _SafeStr_6556.getListItemAt(0);
               null.addEventListener("WME_CLICK",onButtonClicked);
               _loc5_++;
            }
         }
         _SafeStr_6789 = _SafeStr_6553.findChildByTag("catalog");
         if(_SafeStr_6789 != null)
         {
            _SafeStr_6789.addEventListener("WME_CLICK",onCatalogButtonClicked);
         }
         _SafeStr_8596 = _SafeStr_6553.findChildByName("bc_place_button");
         if(_SafeStr_8596 != null)
         {
            _SafeStr_8596.addEventListener("WME_CLICK",onBcPlaceMoreButtonClicked);
         }
         _SafeStr_6804 = _SafeStr_6553.findChildByName("rent_button");
         if(_SafeStr_6804 != null)
         {
            _SafeStr_6804.addEventListener("WME_CLICK",onRentButtonClicked);
         }
         _SafeStr_6811 = _SafeStr_6553.findChildByName("extend_button");
         if(_SafeStr_6811 != null)
         {
            _SafeStr_6811.addEventListener("WME_CLICK",onExtendButtonClicked);
         }
         _SafeStr_6791 = _SafeStr_6553.findChildByName("buyout_button");
         if(_SafeStr_6791 != null)
         {
            _SafeStr_6791.addEventListener("WME_CLICK",onBuyoutButtonClicked);
         }
         var _loc6_:IRegionWindow = _SafeStr_6615.getListItemByName("owner_region") as IRegionWindow;
         if(_loc6_ != null)
         {
            _loc6_.addEventListener("WME_CLICK",onOwnerRegion);
            _loc6_.addEventListener("WME_OVER",onOwnerRegion);
            _loc6_.addEventListener("WME_OUT",onOwnerRegion);
         }
         var _loc7_:_SafeCls_5959 = _SafeStr_6553.findChildByName("group_details_container");
         if(_loc7_)
         {
            _loc7_.addEventListener("WME_CLICK",onGroupInfoClicked);
         }
      }
      
      private function customVarsWindowProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc5_:_SafeCls_58 = null;
         var _loc3_:IItemListWindow = null;
         var _loc4_:int = 0;
         var _loc6_:_SafeCls_5986 = null;
         if(param1.type != "WME_CLICK" || _SafeStr_6858 == null)
         {
            return;
         }
         var _loc7_:* = param2.name;
         if("set_values" === _loc7_)
         {
            _loc5_ = new _SafeCls_58();
            _loc3_ = _SafeStr_6858.findChildByName("variable_list") as IItemListWindow;
            _loc4_ = 0;
            while(_loc4_ < _loc3_.numListItems)
            {
               _loc6_ = _loc3_.getListItemAt(_loc4_) as _SafeCls_5986;
               _loc5_[_loc6_.name] = _loc6_.findChildByName("value").caption;
               _loc4_++;
            }
            _SafeStr_6541.handler.setObjectData(_loc5_);
         }
      }
      
      protected function onBuyoutButtonClicked(param1:WindowMouseEvent) : void
      {
         var _loc2_:_SafeCls_5982 = null;
         if(_catalog != null && _SafeStr_6541 && _SafeStr_6541.furniData)
         {
            _loc2_ = getFurnitureData(_SafeStr_6541.furniData);
            if(_loc2_)
            {
               _catalog.openRentConfirmationWindow(_loc2_,true,_SafeStr_6541.furniData.id);
            }
         }
      }
      
      protected function onExtendButtonClicked(param1:WindowMouseEvent) : void
      {
         var _loc2_:_SafeCls_5982 = null;
         if(_catalog != null && _SafeStr_6541 && _SafeStr_6541.furniData)
         {
            _loc2_ = getFurnitureData(_SafeStr_6541.furniData);
            if(_loc2_)
            {
               _catalog.openRentConfirmationWindow(_loc2_,false,_SafeStr_6541.furniData.id);
            }
         }
      }
      
      private function getRoomObject(param1:int) : IRoomObject
      {
         var _loc3_:int = _SafeStr_6541.handler.container.roomSession.roomId;
         var _loc2_:IRoomObject = _SafeStr_6541.handler.container.roomEngine.getRoomObject(_loc3_,param1,10);
         if(_loc2_ == null)
         {
            _loc2_ = _SafeStr_6541.handler.container.roomEngine.getRoomObject(_loc3_,param1,20);
         }
         return _loc2_;
      }
      
      private function getFurnitureData(param1:InfoStandFurniData) : _SafeCls_5982
      {
         var _loc4_:_SafeCls_5982 = null;
         var _loc2_:IRoomObject = getRoomObject(param1.id);
         if(_loc2_ == null)
         {
            return null;
         }
         var _loc3_:* = _SafeStr_6541.furniData.category == 20;
         var _loc5_:int = int(_loc2_.getModel().getNumber("furniture_type_id"));
         if(_loc3_)
         {
            _loc4_ = _SafeStr_6541.handler.container.sessionDataManager.getWallItemData(_loc5_);
         }
         else
         {
            _loc4_ = _SafeStr_6541.handler.container.sessionDataManager.getFloorItemData(_loc5_);
         }
         return _loc4_;
      }
      
      protected function onRentButtonClicked(param1:WindowMouseEvent) : void
      {
         if(_catalog != null)
         {
            _catalog.openCatalogPageByOfferId(_SafeStr_6541.furniData.rentOfferId,"NORMAL");
         }
      }
      
      protected function onClose(param1:WindowMouseEvent) : void
      {
         _SafeStr_6541.close();
      }
      
      public function set name(param1:String) : void
      {
         var _loc2_:ITextWindow = _SafeStr_6615.getListItemByName("name_text") as ITextWindow;
         if(_loc2_ == null)
         {
            return;
         }
         _loc2_.text = param1;
         _loc2_.visible = true;
         _loc2_.height = _loc2_.textHeight + 5;
         updateWindow();
      }
      
      public function set isNft(param1:Boolean) : void
      {
         var _loc2_:_SafeCls_6139 = null;
         var _loc4_:BitmapDataAsset = null;
         var _loc3_:BitmapData = null;
         var _loc5_:_SafeCls_5986 = _SafeStr_6615.getListItemByName("nft_indicator") as _SafeCls_5986;
         if(_loc5_ == null)
         {
            return;
         }
         _loc5_.height = param1 ? 22 : 0;
         _loc5_.visible = param1;
         if(param1)
         {
            _loc2_ = _SafeStr_6553.findChildByName("nft_icon") as _SafeCls_6139;
            if(_loc2_ != null)
            {
               _loc2_.bitmap = new BitmapData(_loc2_.width,_loc2_.height,true,0);
               _loc4_ = _SafeStr_6541.assets.getAssetByName("icon_nft") as BitmapDataAsset;
               _loc3_ = _loc4_.content as BitmapData;
               _loc2_.bitmap = new BitmapData(_loc2_.width,_loc2_.height,true,0);
               _loc2_.bitmap.copyPixels(_loc3_,_loc3_.rect,new Point(0,0));
            }
         }
         updateWindow();
      }
      
      public function set furniImage(param1:BitmapData) : void
      {
         setImage(param1,"image");
      }
      
      private function setImage(param1:BitmapData, param2:String) : void
      {
         var _loc3_:_SafeCls_6139 = _SafeStr_6553.findChildByName(param2) as _SafeCls_6139;
         if(_loc3_ == null)
         {
            return;
         }
         if(param1 == null)
         {
            param1 = new BitmapData(_loc3_.width,40,true);
         }
         _loc3_.height = Math.min(param1.height,200);
         _loc3_.bitmap = param1.clone();
         _loc3_.visible = true;
         updateWindow();
      }
      
      public function set description(param1:String) : void
      {
         var _loc2_:ITextWindow = _SafeStr_6615.getListItemByName("description_text") as ITextWindow;
         if(_loc2_ == null)
         {
            return;
         }
         _loc2_.text = param1;
         _loc2_.height = _loc2_.textHeight + 5;
         updateWindow();
      }
      
      public function setOwnerInfo(param1:int, param2:String) : void
      {
         _SafeStr_3064 = param1;
         if(_SafeStr_3064 == 0)
         {
            showWindow("owner_region",false);
            showWindow("owner_spacer",false);
         }
         else
         {
            var _loc4_:IRegionWindow = _SafeStr_6615.getListItemByName("owner_region") as IRegionWindow;
            var _loc5_:ITextWindow = _loc4_.findChildByName("owner_name") as ITextWindow;
            var _loc3_:_SafeCls_5959 = null.findChildByName("owner_link");
            var _loc6_:_SafeCls_5959 = null.findChildByName("bcw_icon");
            if(_SafeStr_3064 != -12345678)
            {
               null.text = param2;
               null.toolTipCaption = _SafeStr_6541.localizations.getLocalization("infostand.profile.link.tooltip","");
               null.toolTipDelay = 100;
               null.visible = true;
            }
            else
            {
               null.text = "${builder.catalog.title}";
               null.toolTipCaption = "";
               null.visible = false;
            }
            showWindow("owner_region",true);
            showWindow("owner_spacer",true);
         }
         updateWindow();
      }
      
      private function set expiration(param1:int) : void
      {
         var _loc2_:_SafeCls_5959 = _SafeStr_6615.getListItemByName("expiration_text");
         if(_loc2_ == null)
         {
            return;
         }
         _SafeStr_6541.localizations.registerParameter("infostand.rent.expiration","time",FriendlyTime.getFriendlyTime(_SafeStr_6541.handler.container.localization,param1));
         _loc2_.visible = param1 >= 0 && _SafeStr_3064 == _SafeStr_6541.handler.container.sessionDataManager.userId;
         updateWindow();
      }
      
      protected function onButtonClicked(param1:WindowMouseEvent) : void
      {
         var _loc5_:String = null;
         var _loc2_:_SafeCls_5959 = param1.target as _SafeCls_5959;
         switch(_loc2_.name)
         {
            case "rotate":
               _loc5_ = "RWFUAM_ROTATE";
               break;
            case "move":
               _loc5_ = "RWFAM_MOVE";
               break;
            case "pickup":
               if(_SafeStr_6997 == 2)
               {
                  _loc5_ = "RWFAM_PICKUP";
               }
               else
               {
                  _loc5_ = "RWFAM_EJECT";
               }
               _SafeStr_6541.close();
               break;
            case "save_branding_configuration":
               if(_SafeStr_6541.handler.container.sessionDataManager.hasSecurity(4))
               {
                  _loc5_ = "RWFAM_SAVE_STUFF_DATA";
                  var _loc3_:String = getVisibleAdFurnitureExtraParams();
                  break;
               }
            case "use":
               _loc5_ = "RWFAM_USE";
               break;
            case "wired_inspect":
               _loc5_ = "RWFAM_WIRED_INSPECT";
         }
         if(_loc5_ != null)
         {
            var _loc4_:RoomWidgetMessage = new RoomWidgetFurniActionMessage(_loc5_,_SafeStr_6541.furniData.id,_SafeStr_6541.furniData.category,_SafeStr_6541.furniData.purchaseOfferId,null);
            _SafeStr_6541.messageListener.processWidgetMessage(null);
         }
      }
      
      private function onGroupInfoClicked(param1:WindowMouseEvent) : void
      {
         _SafeStr_6541.messageListener.processWidgetMessage(new RoomWidgetGetBadgeDetailsMessage(false,_SafeStr_6541.furniData.groupId));
      }
      
      protected function onCatalogButtonClicked(param1:WindowMouseEvent) : void
      {
         if(_catalog != null)
         {
            _catalog.openCatalogPageByOfferId(_SafeStr_6541.furniData.purchaseOfferId,"NORMAL");
            if(_habboTracking && !_habboTracking.disposed)
            {
               _habboTracking.trackGoogle("infostandCatalogButton","offer",_SafeStr_6541.furniData.purchaseOfferId);
            }
         }
      }
      
      protected function onBcPlaceMoreButtonClicked(param1:WindowMouseEvent) : void
      {
         _SafeStr_6541.requestItemToMover();
      }
      
      protected function onOwnerRegion(param1:WindowMouseEvent) : void
      {
         if(param1.type == "WME_CLICK")
         {
            if(_SafeStr_3064 == -12345678)
            {
               if(_SafeStr_6541.furniData.availableForBuildersClub && _SafeStr_6541.furniData.purchaseOfferId >= 0)
               {
                  _catalog.openCatalogPageByOfferId(_SafeStr_6541.furniData.purchaseOfferId,"BUILDERS_CLUB");
               }
               else
               {
                  _SafeStr_6541.handler.container.catalog.toggleBuilderCatalog();
               }
            }
            else
            {
               _SafeStr_6541.messageListener.processWidgetMessage(new RoomWidgetOpenProfileMessage("RWOPEM_OPEN_USER_PROFILE",_SafeStr_3064,"infoStand_furniView"));
            }
         }
         if(param1.type == "WME_OUT")
         {
            IIconWindow(IRegionWindow(param1.target).findChildByName("owner_link")).style = 21;
         }
         if(param1.type == "WME_OVER")
         {
            IIconWindow(IRegionWindow(param1.target).findChildByName("owner_link")).style = 22;
         }
      }
      
      protected function updateWindow() : void
      {
         if(_SafeStr_6615 == null || _SafeStr_6553 == null || _SafeStr_6556 == null)
         {
            return;
         }
         _SafeStr_6615.arrangeListItems();
         _SafeStr_6556.width = _SafeStr_6556.scrollableRegion.width;
         _SafeStr_6615.height = _SafeStr_6615.scrollableRegion.height;
         _SafeStr_6553.height = _SafeStr_6615.height + 20;
         _window.width = Math.max(_SafeStr_6553.width,_SafeStr_6556.width);
         _window.height = _window.scrollableRegion.height;
         if(_SafeStr_6553.width < _SafeStr_6556.width)
         {
            _SafeStr_6553.x = _window.width - _SafeStr_6553.width;
            _SafeStr_6556.x = 0;
         }
         else
         {
            _SafeStr_6556.x = _window.width - _SafeStr_6556.width;
            _SafeStr_6553.x = 0;
         }
         if(_SafeStr_6858 != null)
         {
            _SafeStr_6858.x = _SafeStr_6553.x;
         }
         _SafeStr_6541.refreshContainer();
      }
      
      public function update(param1:RoomWidgetFurniInfoUpdateEvent) : void
      {
         if(_SafeStr_6553 != null)
         {
            _SafeStr_6553.color = _SafeCls_6145.isBuilderClubId(param1.id) ? 14121216 : 16777215;
         }
         var _loc8_:IRoomSession = _SafeStr_6541.handler.container.roomSession;
         var _loc4_:Boolean = _loc8_ != null && _loc8_.playTestMode;
         name = param1.name;
         description = param1.description;
         furniImage = param1.image;
         expiration = param1.expiration;
         isNft = param1.isNft;
         setOwnerInfo(_SafeCls_6145.isBuilderClubId(param1.id) ? -12345678 : param1.ownerId,param1.ownerName);
         var _loc3_:Boolean = false;
         var _loc6_:* = false;
         var _loc7_:Boolean = false;
         var _loc2_:Boolean = false;
         if(!_loc4_ && (param1.roomControllerLevel >= 1 || param1.isOwner || param1.isRoomOwner || param1.isAnyRoomController))
         {
            _loc3_ = true;
            _loc6_ = !param1.isWallItem;
         }
         if(param1.isAnyRoomController)
         {
            _loc7_ = true;
         }
         var _loc9_:* = param1.roomControllerLevel >= 1;
         var _loc5_:Boolean = Boolean(_SafeStr_6541.config.getBoolean("infostand.use.button.enabled"));
         if(_loc5_)
         {
            if(param1.usagePolicy == 2)
            {
               _loc2_ = true;
            }
            if(!_loc4_ && (param1.usagePolicy == 1 && _loc9_ || param1.extraParam == "RWEIEP_JUKEBOX" && _loc9_ || param1.extraParam == "RWEIEP_USABLE_PRODUCT" && _loc9_))
            {
               _loc2_ = true;
            }
         }
         updatePickupMode(param1,_loc4_);
         showButton("move",_loc3_);
         showButton("rotate",_loc6_);
         showButton("use",_loc2_);
         showButton("wired_inspect",!_loc4_ && _SafeStr_6541.handler.container.userDefinedRoomEvents.showInspectButton());
         showAdFurnitureDetails(_loc7_);
         showGroupInfo(param1.groupId > 0);
         updatePurchaseButtonVisibility(param1.isOwner,param1.expiration >= 0,param1.purchaseOfferId >= 0,param1.rentOfferId >= 0,param1.purchaseCouldBeUsedForBuyout,param1.rentCouldBeUsedForBuyout,param1.bcOfferId >= 0 && param1.availableForBuildersClub && _catalog.canPlaceWithBC());
         showLimitedItem(param1.stuffData.uniqueSerialNumber > 0,param1.stuffData);
         showRarityItem(param1.stuffData.rarityLevel >= 0,param1.stuffData);
         _SafeStr_6556.visible = _loc3_ || _loc6_ || _SafeStr_6997 != 0 || _loc2_;
         updateCustomVarsWindow();
         updateWindow();
      }
      
      private function updateCustomVarsWindow() : void
      {
         var _loc1_:_SafeCls_5986 = null;
         if(_SafeStr_6858 == null || _SafeStr_6541.furniData == null)
         {
            return;
         }
         var _loc6_:IRoomObject = getRoomObject(_SafeStr_6541.furniData.id);
         if(_loc6_ == null)
         {
            return;
         }
         var _loc3_:Array = _loc6_.getModel().getStringArray("furniture_custom_variables");
         _SafeStr_6858.visible = _loc3_ != null && _loc3_.length > 0;
         if(!_SafeStr_6858.visible)
         {
            return;
         }
         var _loc5_:IItemListWindow = _SafeStr_6858.findChildByName("variable_list") as IItemListWindow;
         _loc5_.destroyListItems();
         var _loc4_:_SafeCls_58 = _loc6_.getModel().getStringToStringMap("furniture_data");
         for each(var _loc2_ in _loc3_)
         {
            _loc1_ = _SafeStr_9701.clone() as _SafeCls_5986;
            _loc1_.name = _loc2_;
            _loc1_.findChildByName("name").caption = _loc2_;
            _loc1_.findChildByName("value").caption = _loc4_[_loc2_];
            _loc5_.addListItem(_loc1_);
         }
      }
      
      private function updatePickupMode(param1:RoomWidgetFurniInfoUpdateEvent, param2:Boolean) : void
      {
         _SafeStr_6997 = 0;
         if(!param2)
         {
            if(param1.isOwner || param1.isAnyRoomController)
            {
               _SafeStr_6997 = 2;
            }
            else if(param1.isRoomOwner || param1.roomControllerLevel >= 3)
            {
               _SafeStr_6997 = 1;
            }
            if(param1.isStickie)
            {
               _SafeStr_6997 = 0;
            }
         }
         showButton("pickup",_SafeStr_6997 != 0);
         localizePickupButton(_SafeStr_6997);
      }
      
      private function localizePickupButton(param1:int) : void
      {
         if(_SafeStr_6556 == null)
         {
            return;
         }
         var _loc2_:_SafeCls_5959 = _SafeStr_6556.getListItemByName("pickup");
         if(_loc2_ != null)
         {
            if(param1 == 1)
            {
               _loc2_.caption = "${infostand.button.eject}";
            }
            else
            {
               _loc2_.caption = "${infostand.button.pickup}";
            }
         }
      }
      
      private function createAdElement(param1:String, param2:String) : void
      {
         var _loc4_:XmlAsset = null;
         if(_SafeStr_6615 != null)
         {
            _loc4_ = _SafeStr_6541.assets.getAssetByName("furni_view_branding_element") as XmlAsset;
            if(_loc4_ != null)
            {
               var _loc5_:_SafeCls_5986 = _SafeStr_6541.windowManager.buildFromXML(_loc4_.content as XML) as _SafeCls_5986;
               if(_loc5_ != null)
               {
                  var _loc6_:_SafeCls_5959 = null.findChildByName("element_name");
                  if(_loc6_ != null)
                  {
                     null.caption = param1;
                  }
                  var _loc3_:_SafeCls_5959 = null.findChildByName("element_value");
               }
            }
         }
      }
      
      private function getAdFurnitureExtraParams() : _SafeCls_58
      {
         var _loc5_:String = null;
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         var _loc7_:String = null;
         var _loc6_:String = null;
         var _loc1_:_SafeCls_58 = new _SafeCls_58();
         if(_SafeStr_6541 != null)
         {
            _loc5_ = _SafeStr_6541.furniData.extraParam.substr("RWEIEP_BRANDING_OPTIONS".length);
            _loc3_ = _loc5_.split("\t");
            if(_loc3_ != null)
            {
               for each(var _loc2_ in _loc3_)
               {
                  _loc4_ = _loc2_.split("=",2);
                  if(_loc4_ != null && _loc4_.length == 2)
                  {
                     _loc7_ = _loc4_[0];
                     _loc6_ = _loc4_[1];
                     _loc1_.add(_loc7_,_loc6_);
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function getVisibleAdFurnitureExtraParams() : String
      {
         var _loc2_:Array = null;
         var _loc7_:_SafeCls_5959 = null;
         var _loc3_:_SafeCls_5959 = null;
         var _loc5_:String = null;
         var _loc4_:String = null;
         var _loc1_:String = "";
         if(_SafeStr_6553 != null)
         {
            _loc2_ = [];
            _SafeStr_6553.groupChildrenWithTag("branding_element",_loc2_,-1);
            if(_loc2_.length > 0)
            {
               for each(var _loc6_ in _loc2_)
               {
                  _loc7_ = _loc6_.findChildByName("element_name");
                  _loc3_ = _loc6_.findChildByName("element_value");
                  if(_loc7_ != null && _loc3_ != null)
                  {
                     _loc5_ = trimAdFurnitureExtramParam(_loc7_.caption);
                     _loc4_ = trimAdFurnitureExtramParam(_loc3_.caption);
                     _loc1_ += _loc5_ + "=" + _loc4_ + "\t";
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function trimAdFurnitureExtramParam(param1:String) : String
      {
         if(param1 != null)
         {
            if(param1.indexOf("\t") != -1)
            {
               return param1.replace("\t","");
            }
         }
         return param1;
      }
      
      private function showAdFurnitureDetails(param1:Boolean) : void
      {
         var _loc5_:String = null;
         var _loc8_:_SafeCls_58 = null;
         var _loc9_:String = null;
         if(_SafeStr_6541 == null || _SafeStr_6553 == null)
         {
            return;
         }
         var _loc4_:_SafeCls_5959 = _SafeStr_6553.findChildByName("furni_details_spacer");
         if(_loc4_ != null)
         {
            _loc4_.visible = param1;
         }
         var _loc2_:Array = [];
         _SafeStr_6553.groupChildrenWithTag("branding_element",_loc2_,-1);
         if(_loc2_.length > 0)
         {
            for each(var _loc6_ in _loc2_)
            {
               _SafeStr_6553.removeChild(_loc6_);
               _loc6_.dispose();
            }
         }
         var _loc3_:Boolean = false;
         var _loc7_:_SafeCls_5959 = _SafeStr_6553.findChildByName("furni_details_text") as ITextWindow;
         if(_loc7_ != null)
         {
            _loc7_.visible = param1;
            _loc5_ = "id: " + _SafeStr_6541.furniData.id;
            _loc8_ = getAdFurnitureExtraParams();
            if(_loc8_.length > 0)
            {
               _loc3_ = true;
               for each(var _loc10_ in _loc8_.getKeys())
               {
                  _loc9_ = _loc8_.getValue(_loc10_);
                  createAdElement(_loc10_,_loc9_);
               }
            }
            _loc7_.caption = _loc5_;
         }
         showButton("save_branding_configuration",_loc3_);
      }
      
      private function showGroupInfo(param1:Boolean) : void
      {
         showWindow("group_details_spacer",param1);
         showWindow("group_details_container",param1);
         showWindow("group_badge_image",false);
         showWindow("group_name",false);
      }
      
      private function showWindow(param1:String, param2:Boolean) : void
      {
         var _loc3_:_SafeCls_5959 = _SafeStr_6553.findChildByName(param1);
         if(_loc3_)
         {
            _loc3_.visible = param2;
         }
      }
      
      private function adElementKeyEventProc(param1:_SafeCls_5966 = null, param2:_SafeCls_5959 = null) : void
      {
      }
      
      protected function showButton(param1:String, param2:Boolean) : void
      {
         if(_SafeStr_6556 == null)
         {
            return;
         }
         var _loc3_:_SafeCls_5959 = _SafeStr_6556.getListItemByName(param1);
         if(_loc3_ != null)
         {
            _loc3_.visible = param2;
            _SafeStr_6556.arrangeListItems();
         }
      }
      
      private function updatePurchaseButtonVisibility(param1:Boolean, param2:Boolean, param3:Boolean, param4:Boolean, param5:Boolean, param6:Boolean, param7:Boolean) : void
      {
         var _loc12_:* = false;
         var _loc10_:Boolean = param1 && param2;
         var _loc9_:Boolean = _loc10_ && param6;
         var _loc11_:Boolean = _loc10_ && param5;
         var _loc13_:Boolean = !_loc10_ && param3;
         var _loc15_:Boolean = param7 && Boolean(_SafeStr_6541.config.getBoolean("infostand.place_more.enabled"));
         var _loc14_:Boolean = !_loc10_ && param4;
         if(_SafeStr_8596 != null)
         {
            _SafeStr_8596.visible = _loc15_;
            if(!_loc12_)
            {
               _loc12_ = _loc15_;
            }
         }
         if(_SafeStr_6789 != null)
         {
            _SafeStr_6789.visible = _loc13_;
            if(!_loc12_)
            {
               _loc12_ = _loc13_;
            }
         }
         if(_SafeStr_6804 != null)
         {
            _SafeStr_6804.visible = _loc14_;
            if(!_loc12_)
            {
               _loc12_ = _loc14_;
            }
         }
         if(_SafeStr_6811 != null)
         {
            _SafeStr_6811.visible = _loc9_;
            if(!_loc12_)
            {
               _loc12_ = _loc9_;
            }
         }
         if(_SafeStr_6791 != null)
         {
            _SafeStr_6791.visible = _loc11_;
            if(!_loc12_)
            {
               _loc12_ = _loc11_;
            }
         }
         var _loc8_:IItemListWindow = _SafeStr_6615.getListItemByName("purchase_buttons") as IItemListWindow;
         if(_loc8_ != null)
         {
            _loc8_.arrangeListItems();
            _loc8_.visible = _loc12_;
         }
         _SafeStr_6615.arrangeListItems();
      }
      
      public function set groupName(param1:String) : void
      {
         var _loc2_:_SafeCls_5959 = _SafeStr_6553.findChildByName("group_name");
         if(_loc2_)
         {
            _loc2_.caption = param1;
            _loc2_.visible = true;
         }
      }
      
      private function showLimitedItem(param1:Boolean, param2:IStuffData) : void
      {
         var _loc3_:_SafeCls_6062 = null;
         var _loc4_:ILimitedItemPreviewOverlayWidget = null;
         var _loc6_:_SafeCls_5986 = _SafeStr_6553.findChildByName("unique_item_background_container") as _SafeCls_5986;
         var _loc5_:_SafeCls_5986 = _SafeStr_6553.findChildByName("unique_item_overlay_container") as _SafeCls_5986;
         if(!_loc6_ || !_loc5_)
         {
            return;
         }
         if(!param1)
         {
            _loc6_.visible = false;
            _loc5_.visible = false;
         }
         else
         {
            _loc6_.visible = true;
            _loc5_.visible = true;
            _loc3_ = _SafeCls_6062(_loc5_.findChildByName("unique_item_plaque_widget"));
            _loc4_ = ILimitedItemPreviewOverlayWidget(_loc3_.widget);
            _loc4_.serialNumber = param2.uniqueSerialNumber;
            _loc4_.seriesSize = param2.uniqueSeriesSize;
         }
      }
      
      private function showRarityItem(param1:Boolean, param2:IStuffData) : void
      {
         var _loc3_:_SafeCls_6062 = null;
         var _loc4_:IRarityItemPreviewOverlayWidget = null;
         var _loc5_:_SafeCls_5986 = _SafeStr_6553.findChildByName("rarity_item_overlay_container") as _SafeCls_5986;
         if(!_loc5_)
         {
            return;
         }
         if(!param1)
         {
            _loc5_.visible = false;
         }
         else
         {
            _loc5_.visible = true;
            _loc3_ = _SafeCls_6062(_loc5_.findChildByName("rarity_item_overlay_widget"));
            _loc4_ = IRarityItemPreviewOverlayWidget(_loc3_.widget);
            _loc4_.rarityLevel = param2.rarityLevel;
         }
      }
      
      public function set groupBadgeId(param1:String) : void
      {
         var _loc3_:_SafeCls_6062 = _SafeStr_6553.findChildByName("group_badge_image") as _SafeCls_6062;
         var _loc2_:_SafeCls_6241 = _loc3_.widget as _SafeCls_6241;
         _loc2_.badgeId = param1;
         _loc2_.groupId = _SafeStr_6541.furniData.groupId;
         _loc3_.visible = true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_4304 = "_-SA"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5982 = "_-111"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6057 = "_-P1v"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6145 = "_-gQ"
 * @identifier _SafeCls_6241 = "_-aM"
 * @identifier _SafeStr_3064 = "_-NL"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_6553 = "_-F2d"
 * @identifier _SafeStr_6556 = "_-O23"
 * @identifier _SafeStr_6615 = "_-bj"
 * @identifier _SafeStr_6789 = "_-Y1z"
 * @identifier _SafeStr_6791 = "_-WI"
 * @identifier _SafeStr_6804 = "_-T17"
 * @identifier _SafeStr_6811 = "_-g1y"
 * @identifier _SafeStr_6858 = "_-D1U"
 * @identifier _SafeStr_6997 = "_-o1g"
 * @identifier _SafeStr_8596 = "_-x1b"
 * @identifier _SafeStr_9701 = "_-H1q"
 * @identifier _SafeStr_10168 = "_-wh"
 * @identifier _SafeStr_10432 = "_-zT"
 * @identifier _SafeStr_10654 = "_-61j"
 * @identifier _SafeStr_10774 = "_-d1F"
 */
