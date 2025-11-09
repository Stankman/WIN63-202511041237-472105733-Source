package com.sulake.habbo.catalog.viewer.widgets
{
   import _SafePkg_168._SafeCls_1811;
   import _SafePkg_168._SafeCls_2042;
   import _SafePkg_168._SafeCls_1962;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IIconWindow;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_5979;
   import com.sulake.habbo.catalog.club.ClubGiftController;
   import com.sulake.habbo.catalog.viewer.Offer;
   import com.sulake.habbo.catalog.viewer.Product;
   import com.sulake.habbo.catalog.viewer._SafeCls_6006;
   import com.sulake.habbo.catalog.viewer._SafeCls_6180;
   import com.sulake.habbo.room._SafeCls_6123;
   import com.sulake.habbo.session.furniture._SafeCls_5982;
   import com.sulake.habbo.session.product._SafeCls_6043;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class ClubGiftWidget extends CatalogWidget implements _SafeCls_6184
   {
      
      private var _SafeStr_2452:ClubGiftController;
      
      private var _offers:_SafeCls_58;
      
      private var _preview:_SafeCls_5986;
      
      private var _catalog:HabboCatalog;
      
      private const DAYS_IN_MONTH:int = 31;
      
      public function ClubGiftWidget(param1:_SafeCls_5986, param2:ClubGiftController, param3:HabboCatalog)
      {
         super(param1);
         _catalog = param3;
         _SafeStr_2452 = param2;
         _offers = new _SafeCls_58();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _SafeStr_2452 = null;
         _catalog = null;
         if(_preview)
         {
            _preview.dispose();
            _preview = null;
         }
      }
      
      override public function init() : Boolean
      {
         if(!window)
         {
            return false;
         }
         if(!super.init())
         {
            return false;
         }
         _SafeStr_2452.widget = this;
         attachWidgetView("clubGiftWidget");
         _window.findChildByName("info_text").caption = "";
         _window.findChildByName("past_club_days").caption = "";
         _window.findChildByName("past_vip_days").caption = "";
         update();
         return true;
      }
      
      public function update() : void
      {
         updateInfo();
         updateList();
      }
      
      private function updateInfo() : void
      {
         var _loc6_:String = null;
         var _loc4_:int = 0;
         var _loc1_:int = 0;
         var _loc5_:int = 0;
         if(!_SafeStr_2452 || !window)
         {
            return;
         }
         var _loc7_:_SafeCls_5959 = window.findChildByName("info_text");
         if(!_loc7_)
         {
            return;
         }
         if(_SafeStr_2452.giftsAvailable > 0)
         {
            _loc6_ = "catalog.club_gift.available";
            _SafeStr_2452.localization.registerParameter(_loc6_,"amount",_SafeStr_2452.giftsAvailable.toString());
         }
         else if(_SafeStr_2452.daysUntilNextGift > 0)
         {
            _loc6_ = "catalog.club_gift.days_until_next";
            _SafeStr_2452.localization.registerParameter(_loc6_,"days",_SafeStr_2452.daysUntilNextGift.toString());
         }
         else if(_SafeStr_2452.hasClub)
         {
            _loc6_ = "catalog.club_gift.not_available";
         }
         else
         {
            _loc6_ = "catalog.club_gift.no_club";
         }
         _loc7_.caption = _SafeStr_2452.localization.getLocalization(_loc6_);
         if(!_SafeStr_2452.purse)
         {
            return;
         }
         var _loc2_:_SafeCls_5959 = window.findChildByName("past_club_days");
         if(_loc2_)
         {
            _loc5_ = _SafeStr_2452.purse.pastClubDays + _SafeStr_2452.purse.pastVipDays;
            _loc6_ = _loc5_ >= 31 ? "catalog.club_gift.past_club.long" : "catalog.club_gift.past_club";
            _loc4_ = _loc5_ % 31;
            _loc1_ = _loc5_ / 31;
            _SafeStr_2452.localization.registerParameter(_loc6_,"days",_loc4_.toString());
            _SafeStr_2452.localization.registerParameter(_loc6_,"months",_loc1_.toString());
            _loc2_.caption = _SafeStr_2452.localization.getLocalization(_loc6_);
         }
         var _loc3_:_SafeCls_5959 = window.findChildByName("past_vip_days");
         if(_loc3_)
         {
            _loc6_ = _SafeStr_2452.purse.pastVipDays >= 31 ? "catalog.club_gift.past_vip.long" : "catalog.club_gift.past_vip";
            _loc4_ = _SafeStr_2452.purse.pastVipDays % 31;
            _loc1_ = _SafeStr_2452.purse.pastVipDays / 31;
            _SafeStr_2452.localization.registerParameter(_loc6_,"days",_loc4_.toString());
            _SafeStr_2452.localization.registerParameter(_loc6_,"months",_loc1_.toString());
            _loc3_.caption = _SafeStr_2452.localization.getLocalization(_loc6_);
         }
      }
      
      private function updateList() : void
      {
         var _loc1_:_SafeCls_5979 = null;
         var _loc11_:* = undefined;
         var _loc12_:_SafeCls_6043 = null;
         var _loc9_:_SafeCls_5982 = null;
         var _loc5_:Product = null;
         if(!_SafeStr_2452 || !window || !page)
         {
            return;
         }
         for each(_loc1_ in _offers)
         {
            _loc1_.dispose();
         }
         _offers.reset();
         var _loc2_:Array = _SafeStr_2452.getOffers();
         if(!_loc2_)
         {
            return;
         }
         var _loc4_:_SafeCls_58 = _SafeStr_2452.getGiftData();
         if(!_loc4_)
         {
            return;
         }
         var _loc10_:IItemListWindow = window.findChildByName("gift_list") as IItemListWindow;
         if(!_loc10_)
         {
            return;
         }
         _loc10_.destroyListItems();
         for each(var _loc7_ in _loc2_)
         {
            _loc11_ = new Vector.<_SafeCls_6006>(0);
            _loc12_ = _SafeStr_2452.catalog.getProductData(_loc7_.localizationId);
            for each(var _loc8_ in _loc7_.products)
            {
               _loc9_ = _SafeStr_2452.catalog.getFurnitureData(_loc8_.furniClassId,_loc8_.productType);
               _loc5_ = new Product(_loc8_.productType,_loc8_.furniClassId,_loc8_.extraParam,_loc8_.productCount,_loc12_,_loc9_,_catalog);
               _loc11_.push(_loc5_);
            }
            _loc1_ = new Offer(_loc7_.offerId,_loc7_.localizationId,_loc7_.isRent,_loc7_.priceInCredits,_loc7_.priceInActivityPoints,_loc7_.activityPointType,_loc7_.priceInSilver,_loc7_.giftable,_loc7_.clubLevel,_loc11_,_loc7_.bundlePurchaseAllowed,_catalog);
            _loc1_.page = page;
            var _loc6_:_SafeCls_1962 = _loc4_.getValue(_loc1_.offerId) as _SafeCls_1962;
            var _loc3_:_SafeCls_5959 = createListItem(_loc1_,null);
         }
      }
      
      private function createListItem(param1:_SafeCls_5979, param2:_SafeCls_1962) : _SafeCls_5959
      {
         var _loc9_:int = 0;
         var _loc13_:String = null;
         var _loc8_:int = 0;
         var _loc12_:int = 0;
         if(!param1 || !param1.product || !param2)
         {
            return null;
         }
         var _loc3_:_SafeCls_5986 = createWindow("club_gift_list_item") as _SafeCls_5986;
         if(!_loc3_)
         {
            return null;
         }
         _loc3_.procedure = clickHandler;
         var _loc4_:_SafeCls_6006 = param1.product;
         if(!_loc4_)
         {
            return null;
         }
         var _loc6_:_SafeCls_6043 = _loc4_.productData;
         if(!_loc6_)
         {
            return null;
         }
         setText(_loc3_.findChildByName("gift_name"),_loc6_.name);
         setText(_loc3_.findChildByName("gift_desc"),_loc6_.description);
         if(param2.isVip)
         {
            _loc9_ = param2.daysRequired - _SafeStr_2452.purse.pastVipDays;
         }
         else
         {
            _loc9_ = param2.daysRequired - (_SafeStr_2452.purse.pastClubDays + _SafeStr_2452.purse.pastVipDays);
         }
         if(!param2.isSelectable && _loc9_ > 0)
         {
            if(param2.isVip)
            {
               _loc13_ = "catalog.club_gift.vip_missing";
            }
            else
            {
               _loc13_ = "catalog.club_gift.club_missing";
            }
            if(_loc9_ >= 31)
            {
               _loc13_ += ".long";
            }
            _loc8_ = _loc9_ % 31;
            _loc12_ = _loc9_ / 31;
            _SafeStr_2452.localization.registerParameter(_loc13_,"days",_loc8_.toString());
            _SafeStr_2452.localization.registerParameter(_loc13_,"months",_loc12_.toString());
         }
         else if(_SafeStr_2452.giftsAvailable > 0)
         {
            _loc13_ = "catalog.club_gift.selectable";
         }
         else
         {
            _loc13_ = "";
         }
         setText(_loc3_.findChildByName("months_required"),_loc13_.length > 0 ? _SafeStr_2452.localization.getLocalization(_loc13_) : "");
         var _loc10_:IIconWindow = _loc3_.findChildByName("vip_icon") as IIconWindow;
         if(_loc10_)
         {
            _loc10_.visible = param2.isVip;
         }
         var _loc11_:_SafeCls_5973 = _loc3_.findChildByName("select_button") as _SafeCls_5973;
         if(_loc11_)
         {
            if(param2.isSelectable && _SafeStr_2452.giftsAvailable > 0)
            {
               _loc11_.enable();
            }
            else
            {
               _loc11_.disable();
            }
            _loc11_.id = param1.offerId;
         }
         var _loc7_:_SafeCls_6180 = param1.productContainer;
         if(!_loc7_)
         {
            return null;
         }
         if(!page || !page.viewer || !page.viewer.roomEngine)
         {
            return null;
         }
         var _loc5_:_SafeCls_5986 = _loc3_.findChildByName("image_container") as _SafeCls_5986;
         if(_loc5_)
         {
            _loc7_.view = _loc5_;
            _loc7_.initProductIcon(page.viewer.roomEngine);
            _loc5_.procedure = mouseOverHandler;
            _loc5_.id = param1.offerId;
         }
         return _loc3_;
      }
      
      private function setText(param1:_SafeCls_5959, param2:String) : void
      {
         param1.caption = param2;
      }
      
      private function clickHandler(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(!param1 || !param2 || !_offers || !_SafeStr_2452)
         {
            return;
         }
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         if(param2.name != "select_button")
         {
            return;
         }
         var _loc3_:_SafeCls_5979 = _offers.getValue(param2.id);
         if(!_loc3_)
         {
            return;
         }
         _SafeStr_2452.selectGift(_loc3_);
      }
      
      private function mouseOverHandler(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc4_:Rectangle = null;
         if(!param1 || !param2 || !_offers)
         {
            return;
         }
         if(param2.name != "image_container")
         {
            return;
         }
         var _loc3_:_SafeCls_5979 = _offers.getValue(param2.id);
         if(!_loc3_)
         {
            return;
         }
         if(param1.type == "WME_OVER")
         {
            _loc4_ = new Rectangle();
            param2.getGlobalRectangle(_loc4_);
         }
         if(param1.type == "WME_OUT")
         {
            hidePreview();
         }
      }
      
      private function showPreview(param1:Offer, param2:Rectangle) : void
      {
         var _loc6_:_SafeCls_6123 = null;
         if(!param1 || !param1.productContainer)
         {
            return;
         }
         if(!page || !page.viewer || !page.viewer.roomEngine)
         {
            return;
         }
         var _loc4_:_SafeCls_6006 = param1.product;
         if(!_loc4_)
         {
            return;
         }
         if(!_preview)
         {
            _preview = createWindow("club_gift_preview") as _SafeCls_5986;
         }
         if(!_preview)
         {
            return;
         }
         var _loc3_:_SafeCls_6139 = _preview.findChildByName("image") as _SafeCls_6139;
         if(!_loc3_)
         {
            return;
         }
         switch(_loc4_.productType)
         {
            case "s":
               _loc6_ = page.viewer.roomEngine.getFurnitureImage(_loc4_.productClassId,new Vector3d(90),64,null,0,_loc4_.extraParam);
               break;
            case "i":
               _loc6_ = page.viewer.roomEngine.getWallItemImage(_loc4_.productClassId,new Vector3d(90),64,null,0,_loc4_.extraParam);
               break;
            default:
               return;
         }
         if(!_loc6_ || !_loc6_.data)
         {
            return;
         }
         _loc3_.width = _loc6_.data.width;
         _loc3_.height = _loc6_.data.height;
         if(_loc3_.bitmap)
         {
            _loc3_.bitmap.dispose();
         }
         _loc3_.bitmap = new BitmapData(_loc3_.width,_loc3_.height);
         _loc3_.bitmap.draw(_loc6_.data);
         _loc6_.data.dispose();
         var _loc5_:Point = Point.interpolate(param2.topLeft,param2.bottomRight,0.5);
         _preview.setGlobalPosition(_loc5_.subtract(new Point(_preview.width / 2,_preview.height / 2)));
         _preview.visible = true;
         _preview.activate();
      }
      
      private function hidePreview() : void
      {
         if(_preview)
         {
            _preview.visible = false;
         }
      }
      
      private function createWindow(param1:String) : _SafeCls_5959
      {
         if(!_SafeStr_2452 || !_SafeStr_2452.assets || !_SafeStr_2452.windowManager)
         {
            return null;
         }
         var _loc3_:XmlAsset = _SafeStr_2452.assets.getAssetByName(param1) as XmlAsset;
         if(!_loc3_ || !_loc3_.content)
         {
            return null;
         }
         var _loc2_:XML = _loc3_.content as XML;
         if(!_loc2_)
         {
            return null;
         }
         return _SafeStr_2452.windowManager.buildFromXML(_loc2_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_1811 = "_-O2E"
 * @identifier _SafeCls_1962 = "_-n1S"
 * @identifier _SafeCls_2042 = "_-k1E"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5979 = "_-s1F"
 * @identifier _SafeCls_5982 = "_-111"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6006 = "_-Gs"
 * @identifier _SafeCls_6043 = "_-iC"
 * @identifier _SafeCls_6123 = "_-d1X"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6180 = "_-Q1w"
 * @identifier _SafeCls_6184 = "_-HU"
 * @identifier _SafePkg_168 = "_-41m"
 * @identifier _SafeStr_2452 = "_-D2J"
 */
