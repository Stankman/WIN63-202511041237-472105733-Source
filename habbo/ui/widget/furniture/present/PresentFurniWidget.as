package com.sulake.habbo.ui.widget.furniture.present
{
   import _SafePkg_166._SafeCls_1260;
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_53;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6057;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.avatar._SafeCls_4301;
   import com.sulake.habbo.avatar._SafeCls_5991;
   import com.sulake.habbo.avatar._SafeCls_4502;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.inventory._SafeCls_4308;
   import com.sulake.habbo.inventory.items._SafeCls_6011;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.session._SafeCls_6113;
   import com.sulake.habbo.session.furniture._SafeCls_5982;
   import com.sulake.habbo.tracking.HabboTracking;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.handler.FurniturePresentWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.ui.widget.events.RoomWidgetEcotronBoxDataUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetPresentDataUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetRoomObjectUpdateEvent;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetPresentOpenMessage;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.room.object.IRoomObject;
   import flash.display.BitmapData;
   import flash.events.IEventDispatcher;
   import flash.geom.Point;
   
   public class PresentFurniWidget extends RoomWidgetBase implements _SafeCls_4502
   {
      
      private static const _SafeStr_10180:String = "floor";
      
      private static const TYPE_WALLPAPER:String = "wallpaper";
      
      private static const TYPE_LANDSCAPE:String = "landscape";
      
      private var _SafeStr_9023:_SafeCls_53;
      
      private var _catalog:IHabboCatalog;
      
      private var _inventory:_SafeCls_4308;
      
      private var _roomEngine:IRoomEngine;
      
      private var _window:_SafeCls_6138;
      
      private var _SafeStr_2599:int = -1;
      
      private var _SafeStr_2592:int = 0;
      
      private var _SafeStr_2250:String;
      
      private var _text:String;
      
      private var _SafeStr_2452:Boolean;
      
      private var _SafeStr_6880:Boolean = false;
      
      private var _SafeStr_3360:String;
      
      private var _senderName:String;
      
      private var _SafeStr_3611:int = -1;
      
      private var _SafeStr_3707:String = "";
      
      private var _placedInRoom:Boolean = false;
      
      private var _SafeStr_3166:Boolean = false;
      
      public function PresentFurniWidget(param1:IRoomWidgetHandler, param2:_SafeCls_4295, param3:_SafeCls_55, param4:_SafeCls_52, param5:_SafeCls_53, param6:IHabboCatalog, param7:_SafeCls_4308, param8:IRoomEngine)
      {
         super(param1,param2,param3,param4);
         _SafeStr_9023 = param5;
         _catalog = param6;
         _inventory = param7;
         _roomEngine = param8;
      }
      
      override public function dispose() : void
      {
         hideInterface();
         _SafeStr_9023 = null;
         _catalog = null;
         _inventory = null;
         _roomEngine = null;
         super.dispose();
      }
      
      override public function registerUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.addEventListener("RWPDUE_PACKAGEINFO",onObjectUpdate);
         param1.addEventListener("RWPDUE_CONTENTS",onObjectUpdate);
         param1.addEventListener("RWPDUE_CONTENTS_IMAGE",onObjectUpdate);
         param1.addEventListener("RWPDUE_CONTENTS_CLUB",onObjectUpdate);
         param1.addEventListener("RWPDUE_CONTENTS_FLOOR",onObjectUpdate);
         param1.addEventListener("RWPDUE_CONTENTS_LANDSCAPE",onObjectUpdate);
         param1.addEventListener("RWPDUE_CONTENTS_WALLPAPER",onObjectUpdate);
         param1.addEventListener("RWROUE_FURNI_REMOVED",onRoomObjectRemoved);
         param1.addEventListener("RWEBDUE_PACKAGEINFO",onEcotronUpdate);
         super.registerUpdateEvents(param1);
      }
      
      override public function unregisterUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.removeEventListener("RWPDUE_PACKAGEINFO",onObjectUpdate);
         param1.removeEventListener("RWPDUE_CONTENTS",onObjectUpdate);
         param1.removeEventListener("RWPDUE_CONTENTS_IMAGE",onObjectUpdate);
         param1.removeEventListener("RWPDUE_CONTENTS_CLUB",onObjectUpdate);
         param1.removeEventListener("RWPDUE_CONTENTS_FLOOR",onObjectUpdate);
         param1.removeEventListener("RWPDUE_CONTENTS_LANDSCAPE",onObjectUpdate);
         param1.removeEventListener("RWPDUE_CONTENTS_WALLPAPER",onObjectUpdate);
         param1.removeEventListener("RWEBDUE_PACKAGEINFO",onEcotronUpdate);
         param1.removeEventListener("RWROUE_FURNI_REMOVED",onRoomObjectRemoved);
      }
      
      private function onObjectUpdate(param1:RoomWidgetPresentDataUpdateEvent) : void
      {
         switch(param1.type)
         {
            case "RWPDUE_PACKAGEINFO":
               hideInterface();
               _SafeStr_6880 = false;
               _SafeStr_2599 = param1.objectId;
               _text = param1.text;
               _SafeStr_2452 = param1.controller;
               _senderName = param1.purchaserName;
               _SafeStr_3360 = param1.purchaserFigure;
               _SafeStr_3166 = param1.trustedSender;
               showInterface();
               showIcon(param1.iconBitmapData);
               break;
            case "RWPDUE_CONTENTS_FLOOR":
               if(!_SafeStr_6880)
               {
                  return;
               }
               _SafeStr_2599 = param1.objectId;
               _SafeStr_2592 = param1.classId;
               _SafeStr_2250 = param1.itemType;
               _text = param1.text;
               _SafeStr_2452 = param1.controller;
               _SafeStr_3611 = param1.placedItemId;
               _SafeStr_3707 = param1.placedItemType;
               _placedInRoom = param1.placedInRoom;
               showGiftOpenedInterface();
               showCustomIcon("packagecard_icon_floor");
               break;
            case "RWPDUE_CONTENTS_LANDSCAPE":
               if(!_SafeStr_6880)
               {
                  return;
               }
               _SafeStr_2599 = param1.objectId;
               _SafeStr_2592 = param1.classId;
               _SafeStr_2250 = param1.itemType;
               _text = param1.text;
               _SafeStr_2452 = param1.controller;
               _SafeStr_3611 = param1.placedItemId;
               _SafeStr_3707 = param1.placedItemType;
               _placedInRoom = param1.placedInRoom;
               showGiftOpenedInterface();
               showCustomIcon("packagecard_icon_landscape");
               break;
            case "RWPDUE_CONTENTS_WALLPAPER":
               if(!_SafeStr_6880)
               {
                  return;
               }
               _SafeStr_2599 = param1.objectId;
               _SafeStr_2592 = param1.classId;
               _SafeStr_2250 = param1.itemType;
               _text = param1.text;
               _SafeStr_2452 = param1.controller;
               _SafeStr_3611 = param1.placedItemId;
               _SafeStr_3707 = param1.placedItemType;
               _placedInRoom = param1.placedInRoom;
               showGiftOpenedInterface();
               showCustomIcon("packagecard_icon_wallpaper");
               break;
            case "RWPDUE_CONTENTS_CLUB":
               if(!_SafeStr_6880)
               {
                  return;
               }
               _SafeStr_2599 = param1.objectId;
               _SafeStr_2592 = param1.classId;
               _SafeStr_2250 = param1.itemType;
               _text = param1.text;
               _SafeStr_2452 = param1.controller;
               showGiftOpenedInterface();
               showCustomIcon("packagecard_icon_hc");
               break;
            case "RWPDUE_CONTENTS":
               if(!_SafeStr_6880)
               {
                  return;
               }
               _SafeStr_2599 = param1.objectId;
               _SafeStr_2592 = param1.classId;
               _SafeStr_2250 = param1.itemType;
               _text = param1.text;
               _SafeStr_2452 = param1.controller;
               _SafeStr_3611 = param1.placedItemId;
               _SafeStr_3707 = param1.placedItemType;
               _placedInRoom = param1.placedInRoom;
               showGiftOpenedInterface();
               showIcon(param1.iconBitmapData);
               break;
            case "RWPDUE_CONTENTS_IMAGE":
               if(!_SafeStr_6880)
               {
                  return;
               }
               showIcon(param1.iconBitmapData);
         }
      }
      
      private function onRoomObjectRemoved(param1:RoomWidgetRoomObjectUpdateEvent) : void
      {
         if(param1.id == _SafeStr_2599)
         {
            hideInterface();
         }
         if(param1.id == _SafeStr_3611)
         {
            if(_placedInRoom)
            {
               _placedInRoom = false;
               updateRoomAndInventoryButtons();
            }
         }
      }
      
      private function onEcotronUpdate(param1:RoomWidgetEcotronBoxDataUpdateEvent) : void
      {
         var _loc2_:* = param1.type;
         if("RWEBDUE_PACKAGEINFO" === _loc2_)
         {
            hideInterface();
         }
      }
      
      private function showCustomIcon(param1:String) : void
      {
         var _loc2_:BitmapData = null;
         var _loc3_:BitmapDataAsset = assets.getAssetByName(param1) as BitmapDataAsset;
         if(_loc3_ != null)
         {
            _loc2_ = _loc3_.content as BitmapData;
         }
         showIcon(_loc2_);
      }
      
      private function showIcon(param1:BitmapData) : void
      {
         if(param1 == null)
         {
            param1 = new BitmapData(1,1);
         }
         if(_window == null || Boolean(_window.disposed))
         {
            return;
         }
         var _loc2_:_SafeCls_6139 = _window.findChildByName("gift_image") as _SafeCls_6139;
         if(_loc2_ == null)
         {
            return;
         }
         if(_loc2_.bitmap != null)
         {
            _loc2_.bitmap.dispose();
         }
         _loc2_.bitmap = new BitmapData(_loc2_.width,_loc2_.height,true,0);
         var _loc3_:Point = new Point((_loc2_.width - param1.width) / 2,(_loc2_.height - param1.height) / 2);
         _loc2_.bitmap.copyPixels(param1,param1.rect,_loc3_);
      }
      
      private function showGiftOpenedInterface() : void
      {
         if(_SafeStr_2599 < 0)
         {
            return;
         }
         if(_window != null)
         {
            _window.dispose();
         }
         var _loc9_:XmlAsset = assets.getAssetByName("packagecard_new_opened") as XmlAsset;
         _window = windowManager.buildFromXML(_loc9_.content as XML) as _SafeCls_6138;
         _window.center();
         if(!isUnknownSender())
         {
            var _loc11_:String = "widget.furni.present.window.title_from";
            _SafeStr_2157.registerParameter(null,"name",_senderName);
            _window.caption = _SafeStr_2157.getLocalization(null,_senderName);
         }
         var _loc6_:_SafeCls_5959 = _window.findChildByName("header_button_close");
         if(_loc6_ != null)
         {
            _loc6_.addEventListener("WME_CLICK",onClose);
         }
         var _loc7_:_SafeCls_6139 = _window.findChildByName("image_bg") as _SafeCls_6139;
         if(_loc7_ != null)
         {
            var _loc3_:BitmapDataAsset = assets.getAssetByName("gift_icon_background") as BitmapDataAsset;
         }
         var _loc5_:ITextWindow = _window.findChildByName("gift_message") as ITextWindow;
         if(_loc5_ != null)
         {
            _loc5_.text = "";
            if(_text != null)
            {
               var _loc2_:String = "widget.furni.present.message_opened";
               var _loc10_:Boolean = isSpacesItem();
               if(_loc10_)
               {
                  _loc2_ = "widget.furni.present.spaces.message_opened";
               }
               _SafeStr_2157.registerParameter(null,"product",_text);
               if(_SafeStr_2250 == "h")
               {
                  _loc5_.text = _text;
               }
               else
               {
                  _loc5_.text = _SafeStr_2157.getLocalization(null,_text);
               }
            }
            else
            {
               _loc5_.visible = false;
            }
         }
         var _loc8_:_SafeCls_5959 = _window.findChildByName("give_gift_button");
         if(_loc8_ != null)
         {
            if(!isUnknownSender())
            {
               var _loc4_:String = "widget.furni.present.give_gift";
               _SafeStr_2157.registerParameter(null,"name",_senderName);
               _loc8_.caption = _SafeStr_2157.getLocalization(null,_senderName);
               _loc8_.addEventListener("WME_CLICK",onGiveGiftOpened);
            }
            else
            {
               _loc8_.visible = false;
            }
         }
         prepareAvatarImageContainer();
         updateGiftDialogAvatarImage(_SafeStr_3360);
         updateRoomAndInventoryButtons();
         selectGiftedObject();
      }
      
      private function isSpacesItem() : Boolean
      {
         var _loc2_:_SafeCls_5982 = null;
         var _loc3_:String = null;
         var _loc1_:Boolean = false;
         if(_SafeStr_2250 == "i")
         {
            _loc2_ = (_SafeStr_6562 as FurniturePresentWidgetHandler).container.sessionDataManager.getWallItemData(_SafeStr_2592);
            if(_loc2_ != null)
            {
               _loc3_ = _loc2_.className;
               _loc1_ = _loc3_ == "floor" || _loc2_.className == "landscape" || _loc2_.className == "wallpaper";
            }
         }
         return _loc1_;
      }
      
      private function isClubItem() : Boolean
      {
         return _SafeStr_2250 == "h";
      }
      
      private function updateRoomAndInventoryButtons() : void
      {
         if(_window == null || Boolean(_window.disposed))
         {
            return;
         }
         var _loc4_:Boolean = isSpacesItem();
         var _loc7_:Boolean = isClubItem();
         var _loc10_:_SafeCls_5959 = _window.findChildByName("keep_in_room_button");
         if(_loc10_ != null)
         {
            _loc10_.addEventListener("WME_CLICK",onKeepInRoom);
            _loc10_.visible = _placedInRoom;
            if(_loc4_ || _loc7_)
            {
               _loc10_.visible = false;
            }
         }
         var _loc1_:_SafeCls_5959 = _window.findChildByName("place_in_room_button");
         if(_loc1_ != null)
         {
            _loc1_.addEventListener("WME_CLICK",onPlaceInRoom);
            _loc1_.visible = !_placedInRoom;
            if(_loc4_)
            {
               _loc1_.disable();
            }
            if(_loc4_ || _loc7_)
            {
               _loc1_.visible = false;
            }
         }
         var _loc2_:_SafeCls_5959 = _window.findChildByName("put_in_inventory_button");
         if(_loc2_ != null)
         {
            _loc2_.addEventListener("WME_CLICK",onPutInInventory);
            _loc2_.enable();
            if(_loc4_ || _loc7_)
            {
               _loc2_.visible = false;
            }
         }
         var _loc8_:_SafeCls_5959 = _window.findChildByName("separator");
         if(_loc8_ != null)
         {
            _loc8_.visible = isUnknownSender();
         }
         var _loc5_:_SafeCls_5959 = _window.findChildByName("give_container") as _SafeCls_5959;
         if(_loc5_ != null)
         {
            _loc5_.visible = !isUnknownSender();
         }
         var _loc6_:IItemListWindow = _window.findChildByName("button_list") as IItemListWindow;
         if(_loc6_ != null)
         {
            _loc6_.arrangeListItems();
         }
         var _loc3_:IItemListWindow = _window.findChildByName("give_element_list") as IItemListWindow;
         if(_loc3_ != null)
         {
            _loc3_.arrangeListItems();
         }
         var _loc9_:IItemListWindow = _window.findChildByName("element_list") as IItemListWindow;
         if(_loc9_ != null)
         {
            _loc9_.arrangeListItems();
         }
         _window.resizeToFitContent();
      }
      
      private function resetAndHideInterface() : void
      {
         _SafeStr_6880 = false;
         _SafeStr_3611 = -1;
         _placedInRoom = false;
         hideInterface();
      }
      
      private function onKeepInRoom(param1:_SafeCls_5966) : void
      {
         resetAndHideInterface();
      }
      
      private function onPlaceInRoom(param1:_SafeCls_5966) : void
      {
         var _loc3_:_SafeCls_6011 = null;
         var _loc2_:_SafeCls_5959 = param1.target;
         _loc2_.disable();
         if(_SafeStr_3611 > 0 && !_placedInRoom)
         {
            _loc3_ = null;
            switch(_SafeStr_3707)
            {
               case "s":
                  _loc3_ = _inventory.getFloorItemById(-_SafeStr_3611);
                  if(requestSelectedFurniPlacement(_loc3_))
                  {
                     _inventory.removeUnseenFurniCounter(_SafeStr_3611);
                  }
                  break;
               case "i":
                  _loc3_ = _inventory.getWallItemById(_SafeStr_3611);
                  if(requestSelectedFurniPlacement(_loc3_))
                  {
                     _inventory.removeUnseenFurniCounter(_SafeStr_3611);
                  }
                  break;
               case "p":
                  if(_inventory.placePetToRoom(_SafeStr_3611,false))
                  {
                     _inventory.removeUnseenPetCounter(_SafeStr_3611);
                  }
            }
         }
         resetAndHideInterface();
      }
      
      public function requestSelectedFurniPlacement(param1:_SafeCls_6011) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         var _loc2_:Boolean = false;
         if(param1.category == 3 || param1.category == 2 || param1.category == 4)
         {
            _loc2_ = false;
         }
         else
         {
            _loc2_ = _inventory.requestSelectedFurniToMover(param1);
         }
         return _loc2_;
      }
      
      private function onPutInInventory(param1:_SafeCls_5966) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:IRoomObject = null;
         var _loc2_:_SafeCls_5959 = param1.target;
         _loc2_.disable();
         if(_SafeStr_3611 > 0 && _placedInRoom)
         {
            if(_SafeStr_3707 == "p")
            {
               (_SafeStr_6562 as FurniturePresentWidgetHandler).container.roomSession.pickUpPet(_SafeStr_3611);
            }
            else
            {
               _loc4_ = (_SafeStr_6562 as FurniturePresentWidgetHandler).container.roomSession.roomId;
               _loc5_ = 10;
               _loc3_ = _roomEngine.getRoomObject(_loc4_,_SafeStr_3611,_loc5_);
               if(_loc3_ != null)
               {
                  _roomEngine.modifyRoomObject(_loc3_.getId(),_loc5_,"OBJECT_PICKUP");
               }
            }
         }
         resetAndHideInterface();
      }
      
      private function showInterface() : void
      {
         if(_SafeStr_2599 < 0)
         {
            return;
         }
         if(_window != null)
         {
            _window.dispose();
         }
         var _loc12_:XmlAsset = assets.getAssetByName("packagecard_new") as XmlAsset;
         _window = windowManager.buildFromXML(_loc12_.content as XML) as _SafeCls_6138;
         _window.center();
         if(!isUnknownSender())
         {
            var _loc7_:String = "widget.furni.present.window.title_from";
            _SafeStr_2157.registerParameter(null,"name",_senderName);
            _window.caption = _SafeStr_2157.getLocalization(null,_senderName);
         }
         var _loc11_:_SafeCls_5959 = _window.findChildByName("header_button_close");
         if(_loc11_ != null)
         {
            _loc11_.addEventListener("WME_CLICK",onClose);
         }
         var _loc6_:IStaticBitmapWrapperWindow = _window.findChildByName("gift_card") as IStaticBitmapWrapperWindow;
         if(_loc6_)
         {
            var _loc15_:String = _SafeStr_9023.getProperty("catalog.gift_wrapping_new.gift_card");
            if(_loc15_ != "")
            {
               _loc6_.assetUri = "${image.library.url}Giftcards/" + null + ".png";
            }
         }
         prepareAvatarImageContainer();
         if(isUnknownSender())
         {
            updateUnknownSenderAvatarImage();
         }
         else
         {
            updateGiftDialogAvatarImage(_SafeStr_3360);
         }
         if(!_SafeStr_3166)
         {
            var _loc9_:_SafeCls_6057 = _window.findChildByName("warning_foreground_border") as _SafeCls_6057;
            if(_loc9_ != null)
            {
               null.color = 11599948;
            }
            var _loc14_:IStaticBitmapWrapperWindow = _window.findChildByName("warning_icon") as IStaticBitmapWrapperWindow;
            if(_loc14_ != null)
            {
               null.assetUri = "catalogue_icon_alert_s";
               null.width = 26;
               null.height = 26;
               null.x = 22;
               null.y = 12;
            }
            var _loc13_:String = "gift.untrusted.banner.text";
            _SafeStr_2157.registerParameter(null,"name","not trusted gift sender");
            var _loc16_:ITextWindow = _window.findChildByName("warning_text") as ITextWindow;
            if(_loc16_ != null)
            {
               null.text = _SafeStr_2157.getLocalization(null,_senderName);
            }
         }
         else
         {
            var _loc3_:IStaticBitmapWrapperWindow = _window.findChildByName("gift_card") as IStaticBitmapWrapperWindow;
            null.assetUri = "catalogue_giftcard_staff";
         }
         var _loc1_:ITextWindow = _window.findChildByName("message_text") as ITextWindow;
         if(_loc1_ != null)
         {
            _loc1_.text = _text;
         }
         var _loc18_:ITextWindow = _window.findChildByName("message_from") as ITextWindow;
         if(_loc18_ != null)
         {
            _loc18_.text = "";
            if(!isUnknownSender())
            {
               var _loc2_:String = "widget.furni.present.message_from";
               _SafeStr_2157.registerParameter(null,"name",_senderName);
               _loc18_.text = _SafeStr_2157.getLocalization(null,_senderName);
               _loc18_.addEventListener("WME_CLICK",onSenderNameClick);
            }
            else
            {
               _loc18_.visible = false;
            }
         }
         var _loc5_:IItemListWindow = _window.findChildByName("button_list") as IItemListWindow;
         if(_loc5_ != null)
         {
            var _loc4_:_SafeCls_5959 = _loc5_.getListItemByName("give_gift_button");
            if(_loc4_ != null)
            {
               if(!isUnknownSender())
               {
                  var _loc10_:String = "widget.furni.present.give_gift";
                  _SafeStr_2157.registerParameter(null,"name",_senderName);
                  null.caption = _SafeStr_2157.getLocalization(null,_senderName);
               }
               if(_SafeStr_2452)
               {
                  null.addEventListener("WME_CLICK",onGiveGift);
               }
               if(!_SafeStr_2452 || isUnknownSender())
               {
                  null.visible = false;
               }
            }
            var _loc8_:_SafeCls_5959 = _window.findChildByName("open_gift_button");
            if(_loc8_ != null)
            {
               if(_SafeStr_2452)
               {
                  null.addEventListener("WME_CLICK",onOpenGift);
               }
               else
               {
                  null.visible = false;
               }
            }
            _loc5_.arrangeListItems();
         }
         var _loc17_:IItemListWindow = _window.findChildByName("element_list") as IItemListWindow;
         _loc17_.x = _loc17_.spacing;
         _window.resizeToFitContent();
         _loc17_.parent.height = _loc17_.x + _loc17_.height;
      }
      
      private function isUnknownSender() : Boolean
      {
         return _senderName == null || _senderName.length == 0;
      }
      
      private function onClose(param1:_SafeCls_5966) : void
      {
         _SafeStr_6880 = false;
         hideInterface();
      }
      
      private function onGiveGift(param1:_SafeCls_5966) : void
      {
         openGiftShop();
         HabboTracking.getInstance().trackEventLog("Catalog","click","client.return_gift_from_open_giftcard.clicked");
      }
      
      private function onGiveGiftOpened(param1:_SafeCls_5966) : void
      {
         openGiftShop();
         HabboTracking.getInstance().trackEventLog("Catalog","click","client.return_gift_from_opened_present.clicked");
      }
      
      private function openGiftShop() : void
      {
         if(!isUnknownSender())
         {
            _catalog.giftReceiver = _senderName;
         }
         _catalog.openCatalogPage("gift_shop");
      }
      
      private function send(param1:IMessageComposer) : void
      {
         var _loc2_:IConnection = null;
         if(_catalog != null)
         {
            _loc2_ = _catalog.connection;
            if(_loc2_ != null)
            {
               _loc2_.send(param1);
            }
         }
      }
      
      private function getExtendedProfile() : void
      {
         if(!isUnknownSender())
         {
            send(new _SafeCls_1260(_senderName));
         }
      }
      
      private function onSenderImageClick(param1:_SafeCls_5966) : void
      {
         getExtendedProfile();
      }
      
      private function onSenderNameClick(param1:_SafeCls_5966) : void
      {
         getExtendedProfile();
      }
      
      private function onOpenGift(param1:_SafeCls_5966) : void
      {
         sendOpen();
      }
      
      public function getAvatarFaceBitmap(param1:String) : BitmapData
      {
         var _loc3_:_SafeCls_4301 = (_SafeStr_6562 as FurniturePresentWidgetHandler).container.avatarRenderManager;
         if(_loc3_ == null || param1 == null || param1.length == 0)
         {
            return null;
         }
         var _loc2_:BitmapData = null;
         var _loc4_:_SafeCls_5991 = _loc3_.createAvatarImage(param1,"h",null,this);
         if(_loc4_ != null)
         {
            _loc2_ = _loc4_.getCroppedImage("head");
            _loc4_.dispose();
         }
         return _loc2_;
      }
      
      public function avatarImageReady(param1:String) : void
      {
         if(_window == null || Boolean(_window.disposed))
         {
            return;
         }
         if(param1 == _SafeStr_3360)
         {
            updateGiftDialogAvatarImage(param1);
         }
      }
      
      private function prepareAvatarImageContainer() : void
      {
         var _loc1_:IRegionWindow = _window.findChildByName("avatar_image_region") as IRegionWindow;
         if(_loc1_ != null)
         {
            if(!isUnknownSender())
            {
               _loc1_.addEventListener("WME_CLICK",onSenderImageClick);
            }
            else
            {
               _loc1_.disable();
            }
         }
      }
      
      private function updateGiftDialogAvatarImage(param1:String) : void
      {
         var _loc2_:BitmapData = getAvatarFaceBitmap(param1);
         if(_loc2_ != null)
         {
            updateAvatarImageContainer(_loc2_);
         }
      }
      
      private function updateUnknownSenderAvatarImage() : void
      {
         var _loc1_:BitmapData = null;
         var _loc2_:BitmapDataAsset = _assets.getAssetByName("gift_incognito") as BitmapDataAsset;
         if(_loc2_ != null)
         {
            _loc1_ = _loc2_.content as BitmapData;
            if(_loc1_ != null)
            {
               updateAvatarImageContainer(_loc1_.clone());
            }
         }
      }
      
      private function updateAvatarImageContainer(param1:BitmapData) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc3_:_SafeCls_6139 = _window.findChildByName("avatar_image") as _SafeCls_6139;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_5986 = _window.findChildByName("staff_image") as _SafeCls_5986;
         var _loc4_:_SafeCls_5986 = _window.findChildByName("avatar_image_container") as _SafeCls_5986;
         if(_SafeStr_3166 && isUnknownSender())
         {
            _loc3_.disable();
            if(_loc2_ != null)
            {
               _loc2_.y = _loc4_.height / 2 - _loc3_.height / 2;
            }
         }
         else
         {
            _loc3_.bitmap = param1;
            _loc3_.width = param1.width;
            _loc3_.height = param1.height;
            _loc3_.x = _loc4_.width / 2 - _loc3_.width / 2;
            _loc3_.y = _loc4_.height / (_SafeStr_3166 ? 1.5 : 2) - _loc3_.height / 2;
         }
         if(!_SafeStr_3166)
         {
            if(_loc2_ != null)
            {
               (_loc2_.parent as _SafeCls_5986).removeChild(_loc2_);
            }
         }
      }
      
      private function hideInterface() : void
      {
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
         if(!_SafeStr_6880)
         {
            _SafeStr_2599 = -1;
         }
         _text = "";
         _SafeStr_2452 = false;
      }
      
      private function sendOpen() : void
      {
         if(_SafeStr_6880 || _SafeStr_2599 == -1 || !_SafeStr_2452)
         {
            return;
         }
         _SafeStr_6880 = true;
         hideInterface();
         if(messageListener != null)
         {
            var _loc1_:RoomWidgetPresentOpenMessage = new RoomWidgetPresentOpenMessage("RWPOM_OPEN_PRESENT",_SafeStr_2599);
            messageListener.processWidgetMessage(null);
         }
      }
      
      private function selectGiftedObject() : void
      {
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:IRoomObject = null;
         var _loc1_:_SafeCls_6113 = null;
         if(_SafeStr_3611 > 0 && _placedInRoom)
         {
            _loc5_ = _roomEngine.activeRoomId;
            if(_SafeStr_3707 == "p")
            {
               _loc3_ = _roomEngine.getRoomObjectCount(_loc5_,100);
               _loc4_ = 0;
               while(_loc4_ < _loc3_)
               {
                  _loc2_ = _roomEngine.getRoomObjectWithIndex(_loc5_,_loc4_,100);
                  _loc1_ = (_SafeStr_6562 as FurniturePresentWidgetHandler).container.roomSession.userDataManager.getUserDataByIndex(_loc2_.getId());
                  if(_loc1_ != null && _loc1_.webID == _SafeStr_3611)
                  {
                     _roomEngine.selectRoomObject(_loc5_,_loc1_.roomObjectId,100);
                     break;
                  }
                  _loc4_++;
               }
            }
            else
            {
               _roomEngine.selectRoomObject(_loc5_,_SafeStr_3611,10);
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_53 = "_-pa"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_1260 = "_-OU"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4301 = "_-82z"
 * @identifier _SafeCls_4308 = "_-l1r"
 * @identifier _SafeCls_4502 = "_-MO"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5982 = "_-111"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5991 = "_-Ag"
 * @identifier _SafeCls_6011 = "_-zr"
 * @identifier _SafeCls_6057 = "_-P1v"
 * @identifier _SafeCls_6113 = "_-62m"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafePkg_166 = "_-71J"
 * @identifier _SafeStr_2157 = "_-01s"
 * @identifier _SafeStr_2250 = "_-E1Q"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_2592 = "_-P5"
 * @identifier _SafeStr_2599 = "_-b1d"
 * @identifier _SafeStr_3166 = "_-A10"
 * @identifier _SafeStr_3360 = "_-W1o"
 * @identifier _SafeStr_3611 = "_-F2l"
 * @identifier _SafeStr_3707 = "_-B1e"
 * @identifier _SafeStr_6562 = "_-61m"
 * @identifier _SafeStr_6880 = "_-l1y"
 * @identifier _SafeStr_9023 = "_-51s"
 * @identifier _SafeStr_10180 = "_-O2F"
 */
