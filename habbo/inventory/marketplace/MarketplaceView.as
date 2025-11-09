package com.sulake.habbo.inventory.marketplace
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_6061;
   import com.sulake.core.window.utils._SafeCls_5964;
   import com.sulake.habbo.inventory.HabboInventory;
   import com.sulake.habbo.inventory.items.FurnitureItem;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room._SafeCls_6123;
   import com.sulake.habbo.room._SafeCls_5993;
   import com.sulake.habbo.utils.HabboWebTools;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   import flash.geom.Matrix;
   
   public class MarketplaceView implements _SafeCls_5993
   {
      
      private var _windowManager:_SafeCls_4295;
      
      private var _SafeStr_7240:_SafeCls_55;
      
      private var _SafeStr_6543:_SafeCls_6138;
      
      private var _SafeStr_6558:MarketplaceModel;
      
      private var _roomEngine:IRoomEngine;
      
      private var _localization:_SafeCls_52;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_9914:int;
      
      private var _SafeStr_9150:int;
      
      private var _furniName:String;
      
      private var _SafeStr_10090:HabboInventory;
      
      public function MarketplaceView(param1:MarketplaceModel, param2:_SafeCls_4295, param3:_SafeCls_55, param4:IRoomEngine, param5:_SafeCls_52, param6:HabboInventory)
      {
         super();
         _SafeStr_6558 = param1;
         _SafeStr_7240 = param3;
         _windowManager = param2;
         _roomEngine = param4;
         _localization = param5;
         _SafeStr_10090 = param6;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            _SafeStr_6558 = null;
            _SafeStr_7240 = null;
            _windowManager = null;
            _roomEngine = null;
            _localization = null;
            disposeView();
            _disposed = true;
         }
      }
      
      private function disposeView() : void
      {
         if(_SafeStr_6543 != null)
         {
            _SafeStr_6543.dispose();
            _SafeStr_6543 = null;
         }
      }
      
      public function showBuyTokens(param1:int, param2:int) : void
      {
         if(_localization)
         {
            _localization.registerParameter("inventory.marketplace.buy_tokens.info","price",param1.toString());
            _localization.registerParameter("inventory.marketplace.buy_tokens.info","count",param2.toString());
            _localization.registerParameter("inventory.marketplace.buy_tokens.info","free",(param2 - 1).toString());
            _localization.registerParameter("inventory.marketplace.buy_tokens.buy","price",param1.toString());
         }
         _SafeStr_6543 = createWindow("buy_marketplace_tokens_xml") as _SafeCls_6138;
         if(_SafeStr_6543 == null)
         {
            return;
         }
         _SafeStr_6543.procedure = clickHandler;
         _SafeStr_6543.center();
      }
      
      public function showMakeOffer(param1:FurnitureItem) : void
      {
         if(!param1 || !_localization || !_roomEngine || !_SafeStr_6558)
         {
            return;
         }
         _SafeStr_6543 = createWindow("make_marketplace_offer_xml") as _SafeCls_6138;
         if(!_SafeStr_6543)
         {
            return;
         }
         var _loc2_:ITextFieldWindow = _SafeStr_6543.findChildByName("price_input") as ITextFieldWindow;
         if(_loc2_ != null)
         {
            _loc2_.restrict = "0-9";
         }
         checkPrice();
         _localization.registerParameter("inventory.marketplace.make_offer.expiration_info","time",_SafeStr_6558.expirationHours.toString());
         _localization.registerParameter("inventory.marketplace.make_offer.min_price","minprice",_SafeStr_6558.offerMinPrice.toString());
         _localization.registerParameter("inventory.marketplace.make_offer.max_price","maxprice",_SafeStr_6558.offerMaxPrice.toString());
         var _loc6_:Number = 4293848814;
         if(!param1.isWallItem)
         {
            var _loc8_:_SafeCls_6123 = _roomEngine.getFurnitureImage(param1.type,new Vector3d(90,0,0),64,this,_loc6_,String(param1.extra));
         }
         else
         {
            _loc8_ = _roomEngine.getWallItemImage(param1.type,new Vector3d(90,0,0),64,this,_loc6_,param1.stuffData.getLegacyString());
         }
      }
      
      private function setFurniImage(param1:BitmapData) : void
      {
         if(param1 == null || _SafeStr_6543 == null)
         {
            return;
         }
         var _loc5_:_SafeCls_6139 = _SafeStr_6543.findChildByName("furni_image") as _SafeCls_6139;
         if(_loc5_ == null)
         {
            return;
         }
         var _loc2_:BitmapData = new BitmapData(_loc5_.width,_loc5_.height,true,0);
         var _loc3_:int = (_loc2_.width - param1.width) * 0.5;
         var _loc4_:int = (_loc2_.height - param1.height) * 0.5;
         _loc2_.draw(param1,new Matrix(1,0,0,1,_loc3_,_loc4_));
         _loc5_.bitmap = _loc2_;
      }
      
      private function setText(param1:String, param2:String) : void
      {
         if(_SafeStr_6543 == null)
         {
            return;
         }
         var _loc3_:ITextWindow = _SafeStr_6543.findChildByName(param1) as ITextWindow;
         if(_loc3_ == null)
         {
            return;
         }
         _loc3_.text = param2;
      }
      
      public function showNoCredits(param1:int) : void
      {
         if(_localization)
         {
            _localization.registerParameter("inventory.marketplace.no_credits.info","price",param1.toString());
         }
         _SafeStr_6543 = createWindow("marketplace_no_credits_xml") as _SafeCls_6138;
         if(_SafeStr_6543 == null)
         {
            return;
         }
         _SafeStr_6543.procedure = clickHandler;
         _SafeStr_6543.center();
      }
      
      private function showConfirmation() : void
      {
         _localization.registerParameter("inventory.marketplace.confirm_offer.info","furniname",_furniName);
         _localization.registerParameter("inventory.marketplace.confirm_offer.info","price",calculateFinalPrice(_SafeStr_9150).toString());
         _windowManager.confirm("${inventory.marketplace.confirm_offer.title}","${inventory.marketplace.confirm_offer.info}",0,confirmationCallback);
      }
      
      private function confirmationCallback(param1:_SafeCls_6061, param2:_SafeCls_5966) : void
      {
         if(param1 == null || param2 == null)
         {
            return;
         }
         param1.dispose();
         if(_SafeStr_6558 == null)
         {
            return;
         }
         if(param2.type == "WE_OK")
         {
            _SafeStr_6558.makeOffer(_SafeStr_9150);
         }
         _SafeStr_6558.releaseItem();
      }
      
      private function createWindow(param1:String) : _SafeCls_5959
      {
         if(_SafeStr_7240 == null || _windowManager == null)
         {
            return null;
         }
         var _loc2_:XmlAsset = _SafeStr_7240.getAssetByName(param1) as XmlAsset;
         if(_loc2_ == null)
         {
            return null;
         }
         return _windowManager.buildFromXML(_loc2_.content as XML);
      }
      
      private function clickHandler(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc3_:ITextFieldWindow = null;
         if(param1.type == "WME_CLICK")
         {
            switch(param2.name)
            {
               case "buy_tokens_button":
                  _SafeStr_6558.buyMarketplaceTokens();
                  disposeView();
                  break;
               case "cancel_buy_tokens_button":
               case "cancel_make_offer_button":
               case "cancel_no_credits_button":
               case "header_button_close":
                  _SafeStr_6558.releaseItem();
                  disposeView();
                  break;
               case "make_offer_button":
                  _loc3_ = _SafeStr_6543.findChildByName("price_input") as ITextFieldWindow;
                  if(_loc3_ != null)
                  {
                     _SafeStr_9150 = parseInt(_loc3_.text);
                     showConfirmation();
                  }
                  disposeView();
                  break;
               case "get_credits_button":
                  _SafeStr_6558.releaseItem();
                  openCreditsPage();
                  disposeView();
            }
         }
         if(param1.type == "WE_CHANGE")
         {
            if(param2.name == "price_input")
            {
               checkPrice();
            }
         }
      }
      
      private function openCreditsPage() : void
      {
         HabboWebTools.openWebPageAndMinimizeClient(_SafeStr_10090.getProperty("web.shop.relativeUrl"));
      }
      
      private function calculateFinalPrice(param1:int) : int
      {
         var _loc2_:int = Math.ceil(Math.round(1000 * (param1 * (_SafeStr_6558.sellingFeePercentage / 100 + 0.5 * param1 / _SafeStr_6558.halfTaxLimit))) / 1000);
         return param1 - _loc2_;
      }
      
      private function checkPrice() : void
      {
         if(_SafeStr_6543 == null)
         {
            return;
         }
         var _loc2_:ITextFieldWindow = _SafeStr_6543.findChildByName("price_input") as ITextFieldWindow;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:int = parseInt(_loc2_.text);
         if(_loc3_ > _SafeStr_6558.offerMaxPrice)
         {
            _loc2_.text = _SafeStr_6558.offerMaxPrice.toString();
            _loc3_ = _SafeStr_6558.offerMaxPrice;
         }
         var _loc4_:int = calculateFinalPrice(_loc3_);
         var _loc1_:_SafeCls_5973 = _SafeStr_6543.findChildByName("make_offer_button") as _SafeCls_5973;
         var _loc5_:ITextWindow = _SafeStr_6543.findChildByName("final_price") as ITextWindow;
         if(_loc1_ == null || _loc5_ == null)
         {
            return;
         }
         if(_loc3_ < _SafeStr_6558.offerMinPrice)
         {
            _localization.registerParameter("shop.marketplace.invalid.price","minPrice",_SafeStr_6558.offerMinPrice.toString());
            _localization.registerParameter("shop.marketplace.invalid.price","maxPrice",_SafeStr_6558.offerMaxPrice.toString());
            _loc5_.text = "${shop.marketplace.invalid.price}";
            _loc1_.disable();
         }
         else
         {
            _loc5_.text = _localization.getLocalization("sell.in.marketplace.revenue.label") + ": " + _loc4_;
            _loc1_.enable();
         }
      }
      
      public function showResult(param1:int) : void
      {
         var _loc2_:String = null;
         if(param1 == 1)
         {
            _loc2_ = "${inventory.marketplace.result.title.success}";
         }
         else
         {
            _loc2_ = "${inventory.marketplace.result.title.failure}";
         }
         var _loc3_:String = "${inventory.marketplace.result." + param1 + "}";
         _windowManager.alert(_loc2_,_loc3_,0,closeAlert);
      }
      
      private function closeAlert(param1:_SafeCls_5964, param2:_SafeCls_5966) : void
      {
         if(param1 == null)
         {
            return;
         }
         _SafeStr_6558.releaseItem();
         param1.dispose();
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         if(_SafeStr_9914 == param1)
         {
            setFurniImage(param2);
         }
      }
      
      public function imageFailed(param1:int) : void
      {
      }
      
      public function showAlert(param1:String, param2:String) : void
      {
         _windowManager.alert(param1,param2,0,closeAlert);
      }
      
      public function updateAveragePrice(param1:int, param2:int) : void
      {
         if(!_SafeStr_6543 || !_localization || !_SafeStr_6558)
         {
            return;
         }
         var _loc3_:ITextWindow = _SafeStr_6543.findChildByName("average_price") as ITextWindow;
         if(!_loc3_)
         {
            return;
         }
         var _loc6_:int = Math.floor(param1 / (1 + _SafeStr_6558.commission * 0.01));
         _localization.registerParameter("inventory.marketplace.make_offer.average_price","days",param2.toString());
         var _loc4_:String = param1 == 0 ? " - " : param1.toString();
         _localization.registerParameter("inventory.marketplace.make_offer.average_price","price",_loc4_);
         var _loc5_:String = _loc6_ == 0 ? " - " : _loc6_.toString();
         _localization.registerParameter("inventory.marketplace.make_offer.average_price","price_no_commission",_loc5_);
         _loc3_.visible = true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5964 = "_-H1p"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5993 = "_-y1q"
 * @identifier _SafeCls_6061 = "_-82X"
 * @identifier _SafeCls_6123 = "_-d1X"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_6558 = "_-b1t"
 * @identifier _SafeStr_7240 = "_-825"
 * @identifier _SafeStr_9150 = "_-f1O"
 * @identifier _SafeStr_9914 = "_-J1Y"
 * @identifier _SafeStr_10090 = "_-67"
 */
