package com.sulake.habbo.quest.seasonalcalendar
{
   import _SafePkg_215._SafeCls_400;
   import _SafePkg_168._SafeCls_898;
   import _SafePkg_168._SafeCls_982;
   import _SafePkg_168._SafeCls_2042;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.quest.HabboQuestEngine;
   import com.sulake.habbo.room._SafeCls_6123;
   import com.sulake.habbo.room._SafeCls_5993;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.session.product._SafeCls_6043;
   import com.sulake.habbo.session.product._SafeCls_4306;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class CatalogPromo implements _SafeCls_47, _SafeCls_5993, _SafeCls_4306
   {
      
      private var _questEngine:HabboQuestEngine;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_2139:IConnection;
      
      private var _SafeStr_6552:MainWindow;
      
      private var _SafeStr_3737:_SafeCls_2042 = null;
      
      private var _offerId:int = -1;
      
      private var _SafeStr_2521:int = -1;
      
      private var _SafeStr_9414:_SafeCls_898 = null;
      
      private var _SafeStr_8313:IMessageEvent = null;
      
      private var _SafeStr_8078:IMessageEvent = null;
      
      public function CatalogPromo(param1:HabboQuestEngine, param2:MainWindow)
      {
         super();
         _questEngine = param1;
         _SafeStr_6552 = param2;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_2139)
         {
            if(_SafeStr_8313)
            {
               _SafeStr_2139.removeMessageEvent(_SafeStr_8313);
               _SafeStr_8313 = null;
            }
            if(_SafeStr_8078)
            {
               _SafeStr_2139.removeMessageEvent(_SafeStr_8078);
               _SafeStr_8078 = null;
            }
            _SafeStr_2139 = null;
         }
         _questEngine = null;
      }
      
      public function get disposed() : Boolean
      {
         return _questEngine == null;
      }
      
      public function onActivityPoints(param1:int, param2:int) : void
      {
         if(param1 == getActivityPointType())
         {
            _questEngine.localization.registerParameter("quests.seasonalcalendar.promo.balance","amount","" + param2);
            if(_window != null)
            {
               refresh();
            }
         }
      }
      
      private function getActivityPointType() : int
      {
         var _loc1_:String = _questEngine.configuration.getProperty("seasonalQuestCalendar.currency");
         return isNaN(Number(_loc1_)) ? 0 : int(_loc1_);
      }
      
      public function prepare(param1:_SafeCls_6138) : void
      {
         _window = _SafeCls_5986(param1.findChildByName("catalog_promo_cont"));
         _window.findChildByName("buy_button").disable();
         _window.findChildByName("buy_button").procedure = onBuyButton;
         _SafeStr_2139 = _questEngine.communication.connection;
         if(_SafeStr_2139 != null)
         {
            _SafeStr_8313 = new _SafeCls_898(onDailyOfferMessage);
            _SafeStr_8078 = new _SafeCls_982(onCatalogPublished);
            _SafeStr_2139.addMessageEvent(_SafeStr_8313);
            _SafeStr_2139.addMessageEvent(_SafeStr_8078);
            _SafeStr_2139.send(new _SafeCls_400());
         }
      }
      
      public function refresh() : void
      {
         var _loc5_:String = null;
         var _loc2_:_SafeCls_6123 = null;
         var _loc4_:ITextWindow = ITextWindow(_window.findChildByName("your_balance_txt"));
         var _loc1_:_SafeCls_5986 = _SafeCls_5986(_window.findChildByName("currency_icon_cont"));
         _loc1_.x = _loc4_.x + _loc4_.width;
         Util.hideChildren(_loc1_);
         var _loc3_:_SafeCls_5959 = _loc1_.findChildByName("currency_icon_" + getActivityPointType());
         if(_loc3_ != null)
         {
            _loc3_.visible = true;
         }
         if(_SafeStr_3737 != null)
         {
            _loc5_ = null;
            _loc2_ = null;
            if(_SafeStr_3737.productType == "i")
            {
               _loc2_ = _questEngine.roomEngine.getWallItemImage(_SafeStr_3737.furniClassId,new Vector3d(90,0,0),64,this,0,_SafeStr_3737.extraParam);
            }
            else if(_SafeStr_3737.productType == "s")
            {
               _loc2_ = _questEngine.roomEngine.getFurnitureImage(_SafeStr_3737.furniClassId,new Vector3d(90,0,0),64,this);
            }
            if(_loc2_ != null && _loc2_.data != null)
            {
               setPromoFurniImage(_loc2_.data);
            }
         }
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         setPromoFurniImage(param2);
      }
      
      public function imageFailed(param1:int) : void
      {
      }
      
      private function onBuyButton(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _SafeCls_48.log("Buy button clicked");
            if(_offerId != -1)
            {
               _questEngine.catalog.openCatalogPageById(_SafeStr_2521,_offerId,"NORMAL");
            }
         }
      }
      
      private function onDailyOfferMessage(param1:_SafeCls_898) : void
      {
         _window.findChildByName("buy_button").enable();
         var _loc2_:_SafeCls_6043 = _questEngine.sessionDataManager.getProductData(param1.offer.localizationId);
         if(_loc2_ != null)
         {
            ITextWindow(_window.findChildByName("promo_info")).text = _loc2_.name;
            _SafeStr_2521 = param1.pageId;
            _offerId = param1.offer.offerId;
            if(param1.offer.products.length > 0)
            {
               _SafeStr_3737 = _SafeCls_2042(param1.offer.products[0]);
               refresh();
            }
         }
         else if(_SafeStr_9414 == null)
         {
            _SafeStr_9414 = param1;
            _questEngine.sessionDataManager.addProductsReadyEventListener(this);
         }
      }
      
      public function productDataReady() : void
      {
         onDailyOfferMessage(_SafeStr_9414);
      }
      
      private function setPromoFurniImage(param1:BitmapData) : void
      {
         var _loc5_:_SafeCls_6139 = _SafeCls_6139(_window.findChildByName("furni_preview"));
         var _loc2_:BitmapData = new BitmapData(_loc5_.width,_loc5_.height,true,0);
         var _loc3_:Rectangle = param1.rect;
         if(_loc3_.width > _loc2_.rect.width)
         {
            _loc3_.x = (_loc3_.width - _loc2_.rect.width) / 2;
            _loc3_.width = _loc2_.rect.width;
         }
         if(_loc3_.height > _loc2_.rect.height)
         {
            _loc3_.y = (_loc3_.height - _loc2_.rect.height) / 2;
            _loc3_.height = _loc2_.rect.height;
         }
         var _loc4_:Point = new Point(0,0);
         if(_loc2_.rect.width > _loc3_.width)
         {
            _loc4_.x = (_loc2_.rect.width - _loc3_.width) / 2;
         }
         if(_loc2_.rect.height > _loc3_.height)
         {
            _loc4_.y = (_loc2_.rect.height - _loc3_.height) / 2;
         }
         _loc2_.copyPixels(param1,_loc3_,_loc4_);
         _loc5_.bitmap = _loc2_;
      }
      
      private function onCatalogPublished(param1:IMessageEvent) : void
      {
         if(_SafeStr_2139 != null)
         {
            _SafeStr_2139.send(new _SafeCls_400());
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_400 = "_-n1Q"
 * @identifier _SafeCls_898 = "_-51G"
 * @identifier _SafeCls_982 = "_-Gz"
 * @identifier _SafeCls_2042 = "_-k1E"
 * @identifier _SafeCls_4306 = "_-yy"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5993 = "_-y1q"
 * @identifier _SafeCls_6043 = "_-iC"
 * @identifier _SafeCls_6123 = "_-d1X"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafePkg_168 = "_-41m"
 * @identifier _SafePkg_215 = "_-2u"
 * @identifier _SafeStr_2139 = "_-2R"
 * @identifier _SafeStr_2521 = "_-72p"
 * @identifier _SafeStr_3737 = "_-I1N"
 * @identifier _SafeStr_6552 = "_-wO"
 * @identifier _SafeStr_8078 = "_-5l"
 * @identifier _SafeStr_8313 = "_-Jg"
 * @identifier _SafeStr_9414 = "_-K2f"
 */
