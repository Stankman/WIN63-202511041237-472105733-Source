package com.sulake.habbo.catalog.viewer
{
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.habbo.avatar._SafeCls_4502;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_5979;
   import com.sulake.habbo.catalog.purse._SafeCls_6093;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.habbo.room._SafeCls_5993;
   import flash.display.BitmapData;
   
   public class ProductContainer extends ProductGridItem implements _SafeCls_5993, _SafeCls_6180, _SafeCls_6141, _SafeCls_4502
   {
      
      private static const ELEMENT_TOTAL_PRICE_CONTAINER:String = "totalprice_container";
      
      private static const _SafeStr_10771:String = "amount_text_left";
      
      private static const ELEMENT_AMOUNT_TEXT_RIGHT:String = "amount_text_right";
      
      private static const ELEMENT_CURRENCY_INDICATOR_BITMAP_RIGHT:String = "currency_indicator_bitmap_right";
      
      protected var _offer:_SafeCls_5979;
      
      protected var _SafeStr_2487:Vector.<_SafeCls_6006>;
      
      public function ProductContainer(param1:_SafeCls_5979, param2:Vector.<_SafeCls_6006>, param3:HabboCatalog)
      {
         var _loc5_:String = null;
         super(param3);
         for each(var _loc4_ in param2)
         {
            if(_loc4_.productType != "b")
            {
               _loc5_ = _loc4_.extraParam;
               break;
            }
         }
         _offer = param1;
         _SafeStr_2487 = param2;
      }
      
      public function get products() : Vector.<_SafeCls_6006>
      {
         return _SafeStr_2487;
      }
      
      public function get firstProduct() : _SafeCls_6006
      {
         if(!_SafeStr_2487 || _SafeStr_2487.length == 0)
         {
            return null;
         }
         if(_SafeStr_2487.length == 1)
         {
            return _SafeStr_2487[0];
         }
         if(_SafeStr_2487.length == 2 && (_SafeStr_2487[1].productType == "b" || _SafeStr_2487[0].productType == "b"))
         {
            return _SafeStr_2487[0].productType == "b" ? _SafeStr_2487[1] : _SafeStr_2487[0];
         }
         var _loc1_:Vector.<_SafeCls_6006> = Product.stripAddonProducts(_SafeStr_2487);
         return _loc1_.length > 0 ? _loc1_[0] : null;
      }
      
      public function get offer() : _SafeCls_5979
      {
         return _offer;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         for each(var _loc1_ in _SafeStr_2487)
         {
            _loc1_.dispose();
         }
         _SafeStr_2487 = null;
         super.dispose();
      }
      
      public function get isLazy() : Boolean
      {
         return false;
      }
      
      public function initProductIcon(param1:IRoomEngine, param2:IStuffData = null) : void
      {
      }
      
      override public function set view(param1:_SafeCls_5986) : void
      {
         super.view = param1;
         if(_SafeStr_6543 == null)
         {
            return;
         }
         if(catalog && (_offer.badgeCode && _offer.badgeCode != "" || _offer.extraChatStyleCode && _offer.extraChatStyleCode != "") && _offer.productContainer.products.length > 1)
         {
            setAddOnIcon("catalog_icon_badge_included");
         }
         else if(catalog && _offer.productContainer.products.length == 2)
         {
            var _loc3_:int = 0;
            while(true)
            {
               var _loc2_:_SafeCls_6006 = _offer.productContainer.products[0];
               if(null.productType == "e" && null.productClassId == 108)
               {
                  setAddOnIcon("catalog_icon_ninja_effect_included");
               }
               _loc3_++;
            }
         }
         setClubIconLevel(offer.clubLevel);
         if(catalog.isDraggable(offer))
         {
            setDraggable(true);
         }
      }
      
      private function setAddOnIcon(param1:String) : void
      {
         var _loc3_:_SafeCls_6139 = _SafeStr_6543.findChildByName("badge_add_on") as _SafeCls_6139;
         var _loc4_:IAsset = catalog.assets.getAssetByName(param1);
         _loc3_.bitmap = _loc4_.content as BitmapData;
         var _loc2_:BitmapData = _loc4_.content as BitmapData;
         _loc3_.width = _loc2_.width;
         _loc3_.height = _loc2_.height;
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         setIconImage(param2,true);
      }
      
      public function imageFailed(param1:int) : void
      {
      }
      
      public function setClubIconLevel(param1:int) : void
      {
         if(view == null)
         {
            return;
         }
         var _loc2_:_SafeCls_5959 = view.findChildByName("clubLevelIcon");
         if(_loc2_ == null)
         {
            return;
         }
         switch(offer.clubLevel)
         {
            case 0:
               _loc2_.visible = false;
               break;
            case 1:
               _loc2_.visible = true;
               _loc2_.style = 11;
               _loc2_.x += 3;
               break;
            case 2:
               _loc2_.visible = true;
               _loc2_.style = 12;
         }
      }
      
      public function avatarImageReady(param1:String) : void
      {
         if(!disposed)
         {
            for each(var _loc2_ in products)
            {
               if(_loc2_.productType == "r" && _loc2_.extraParam == param1)
               {
                  setIconImage(renderAvatarImage(_loc2_.extraParam,this),true);
                  return;
               }
            }
         }
      }
      
      public function createCurrencyIndicators(param1:HabboCatalog) : void
      {
         var _loc3_:ITextWindow = null;
         var _loc7_:ITextWindow = null;
         var _loc6_:_SafeCls_5959 = null;
         var _loc2_:ITextWindow = null;
         var _loc4_:_SafeCls_5959 = null;
         if(_offer.priceInCredits > 0)
         {
            if(_offer.priceInActivityPoints > 0)
            {
               _loc3_ = ITextWindow(_SafeStr_6543.findChildByName("amount_text_left"));
            }
            else
            {
               _loc3_ = ITextWindow(_SafeStr_6543.findChildByName("amount_text_right"));
            }
            if(_loc3_)
            {
               _loc3_.text = _offer.priceInCredits + "";
            }
         }
         if(_offer.priceInActivityPoints > 0)
         {
            _loc7_ = ITextWindow(_SafeStr_6543.findChildByName("amount_text_right"));
            if(_loc7_)
            {
               _loc6_ = _SafeStr_6543.findChildByName("currency_indicator_bitmap_right");
               if(_loc6_)
               {
                  _loc6_.style = _SafeCls_6093.getIconStyleFor(_offer.activityPointType,param1,false);
               }
               _loc7_.text = _offer.priceInActivityPoints + "";
            }
         }
         else if(_offer.priceInSilver > 0)
         {
            _loc2_ = ITextWindow(_SafeStr_6543.findChildByName("amount_text_right"));
            if(_loc2_)
            {
               _loc4_ = _SafeStr_6543.findChildByName("currency_indicator_bitmap_right");
               if(_loc4_)
               {
                  _loc4_.style = _SafeCls_6093.getIconStyleFor(1000,param1,false);
               }
               _loc2_.text = _offer.priceInSilver + "";
            }
         }
         var _loc5_:IItemListWindow = IItemListWindow(_SafeStr_6543.findChildByName("totalprice_container"));
         if(_loc5_)
         {
            _loc5_.arrangeListItems();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4502 = "_-MO"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5979 = "_-s1F"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5993 = "_-y1q"
 * @identifier _SafeCls_6006 = "_-Gs"
 * @identifier _SafeCls_6093 = "_-z11"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6141 = "_-z1f"
 * @identifier _SafeCls_6180 = "_-Q1w"
 * @identifier _SafeStr_2487 = "_-5R"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_10771 = "_-p0"
 */
