package com.sulake.habbo.catalog.purchase
{
   import _SafePkg_226._SafeCls_588;
   import _SafePkg_1372._SafeCls_1676;
   import _SafePkg_211._SafeCls_405;
   import _SafePkg_211._SafeCls_753;
   import _SafePkg_211._SafeCls_1208;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room._SafeCls_6123;
   import com.sulake.habbo.room._SafeCls_5993;
   import com.sulake.habbo.session.furniture._SafeCls_5982;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   
   public class RentConfirmationWindow implements _SafeCls_47, _SafeCls_5993
   {
      
      private static const MODE_INFOSTAND:int = 1;
      
      private static const MODE_INVENTORY:int = 2;
      
      private static const MODE_CATALOGUE:int = 3;
      
      private var _disposed:Boolean;
      
      private var _offerMessageEvent:_SafeCls_588;
      
      private var _window:_SafeCls_5986;
      
      private var _isBuyout:Boolean;
      
      private var _SafeStr_2485:int = -1;
      
      private var _catalog:HabboCatalog;
      
      private var _SafeStr_6596:_SafeCls_5982;
      
      private var _SafeStr_3705:int;
      
      private var _SafeStr_9125:int = -1;
      
      private var _SafeStr_3226:int;
      
      public function RentConfirmationWindow(param1:HabboCatalog)
      {
         super();
         _catalog = param1;
         _offerMessageEvent = new _SafeCls_588(onFurniRentOrBuyoutOffer);
         _catalog.connection.addMessageEvent(_offerMessageEvent);
      }
      
      private function onFurniRentOrBuyoutOffer(param1:_SafeCls_588) : void
      {
         if(_SafeStr_6596 == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1676 = param1.getParser();
         if(_SafeStr_6596.fullName != _loc2_.furniTypeName)
         {
            return;
         }
         _isBuyout = _loc2_.buyout;
         if(_catalog.getPurse().credits < _loc2_.priceInCredits)
         {
            _catalog.showNotEnoughCreditsAlert();
            return;
         }
         if(_catalog.getPurse().getActivityPointsForType(_loc2_.activityPointType) < _loc2_.priceInActivityPoints)
         {
            _catalog.showNotEnoughActivityPointsAlert(_loc2_.activityPointType);
            return;
         }
         _window = _catalog.windowManager.buildFromXML(_catalog.assets.getAssetByName("rent_confirmation").content as XML) as _SafeCls_5986;
         if(_loc2_.priceInCredits > 0)
         {
            _window.findChildByName("price_amount").caption = _loc2_.priceInCredits.toString();
            IStaticBitmapWrapperWindow(_window.findChildByName("price_type")).assetUri = "toolbar_credit_icon_0";
         }
         else
         {
            _window.findChildByName("price_amount").caption = _loc2_.priceInActivityPoints.toString();
         }
         if(_isBuyout)
         {
            _window.caption = "${rent.confirmation.title.buyout}";
            _window.findChildByName("rental_description").visible = false;
            _window.findChildByName("ok_button").caption = "${catalog.purchase_confirmation.buy}";
         }
         _window.findChildByName("furni_name").caption = _SafeStr_6596.localizedName;
         IItemListWindow(_window.findChildByName("content_list")).arrangeListItems();
         _window.center();
         _window.procedure = windowProcedure;
         switch(_SafeStr_6596.type)
         {
            case "s":
               var _loc3_:_SafeCls_6123 = roomEngine.getFurnitureImage(_SafeStr_6596.id,new Vector3d(90,0,0),64,this);
               break;
            case "i":
               _loc3_ = roomEngine.getWallItemImage(_SafeStr_6596.id,new Vector3d(90,0,0),64,this);
         }
         _SafeCls_6139(_window.findChildByName("image")).bitmap = null.data;
         _SafeStr_2485 = null.id;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         close();
         if(_offerMessageEvent != null)
         {
            _catalog.connection.removeMessageEvent(_offerMessageEvent);
            _offerMessageEvent = null;
         }
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function show(param1:_SafeCls_5982, param2:Boolean, param3:int = -1, param4:int = -1, param5:Boolean = false) : void
      {
         close();
         _SafeStr_6596 = param1;
         _SafeStr_9125 = param3;
         _SafeStr_3226 = param4;
         if(param5)
         {
            _SafeStr_3705 = 3;
         }
         else if(_SafeStr_9125 > -1)
         {
            _SafeStr_3705 = 1;
         }
         else
         {
            _SafeStr_3705 = 2;
         }
         var _loc6_:* = param1.type == "i";
         _catalog.connection.send(new _SafeCls_405(_loc6_,param1.fullName,param2));
      }
      
      private function get roomEngine() : IRoomEngine
      {
         return _catalog.roomEngine;
      }
      
      private function windowProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK" || _window == null)
         {
            return;
         }
         switch(param2.name)
         {
            case "cancel_button":
            case "header_button_close":
               close();
               break;
            case "ok_button":
               switch(_SafeStr_3705 - 1)
               {
                  case 0:
                     _catalog.connection.send(new _SafeCls_1208(_SafeStr_6596.type == "i",_SafeStr_9125,_isBuyout));
                     break;
                  case 1:
                     _catalog.connection.send(new _SafeCls_753(_SafeStr_3226,_isBuyout));
                     break;
                  case 2:
                     _catalog.purchaseOffer(_SafeStr_6596.rentOfferId);
               }
               close();
         }
      }
      
      private function close() : void
      {
         if(_window == null)
         {
            return;
         }
         _window.dispose();
         _window = null;
         _SafeStr_2485 = -1;
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         if(_window != null && param1 == _SafeStr_2485)
         {
            _SafeCls_6139(_window.findChildByName("image")).bitmap = param2;
         }
      }
      
      public function imageFailed(param1:int) : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_405 = "_-02h"
 * @identifier _SafeCls_588 = "_-f1N"
 * @identifier _SafeCls_753 = "_-D1O"
 * @identifier _SafeCls_1208 = "_-Ft"
 * @identifier _SafeCls_1676 = "_-81t"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5982 = "_-111"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5993 = "_-y1q"
 * @identifier _SafeCls_6123 = "_-d1X"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafePkg_211 = "_-Q1p"
 * @identifier _SafePkg_226 = "_-K21"
 * @identifier _SafePkg_1372 = "_-N12"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_3226 = "_-F1R"
 * @identifier _SafeStr_3705 = "_-T2"
 * @identifier _SafeStr_6596 = "_-v1B"
 * @identifier _SafeStr_9125 = "_-Df"
 */
