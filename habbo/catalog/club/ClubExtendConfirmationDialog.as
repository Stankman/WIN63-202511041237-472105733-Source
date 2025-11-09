package com.sulake.habbo.catalog.club
{
   import _SafePkg_168._SafeCls_1965;
   import com.sulake.core.assets.AssetLoaderStruct;
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets.loaders.AssetLoaderEvent;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IIconWindow;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.catalog.purse._SafeCls_6093;
   import com.sulake.habbo.localization._SafeCls_52;
   import flash.display.BitmapData;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.net.URLRequest;
   import flash.utils.Timer;
   
   public class ClubExtendConfirmationDialog
   {
      
      private static const CREDIT_IMAGE_COUNT:int = 7;
      
      private static const YOUR_PRICE_ICON_BITMAP_ELEMENT_NAME:String = "your_price_icon_left";
      
      private static const _SafeStr_10572:String = "${image.library.catalogue.url}catalogue/vip_extend_tsr.png";
      
      private static const TEASER_IMAGE_MIME_TYPE:String = "image/png";
      
      private static const ANIMATION_TRIGGER_INTERVAL:int = 2000;
      
      private static const _SafeStr_10347:int = 75;
      
      private static const LINK_COLOR_DEFAULT:uint = 0;
      
      private static const LINK_COLOR_HOVER:uint = 9552639;
      
      private var _SafeStr_2452:ClubExtendController;
      
      private var _SafeStr_6543:_SafeCls_6138;
      
      private var _offer:_SafeCls_1965;
      
      private var _SafeStr_7478:IRegionWindow;
      
      private var _SafeStr_7431:ITextWindow;
      
      private var _SafeStr_7039:_SafeCls_6139;
      
      private var _SafeStr_7393:Vector.<BitmapData>;
      
      private var _SafeStr_7567:Timer;
      
      private var _SafeStr_7118:Timer;
      
      private var _animationFrame:int = 0;
      
      private var _SafeStr_8164:int = 0;
      
      private var _disposed:Boolean = false;
      
      private var _localizationKey:String = "catalog.club.extend.";
      
      public function ClubExtendConfirmationDialog(param1:ClubExtendController, param2:_SafeCls_1965)
      {
         super();
         _SafeStr_2452 = param1;
         _offer = param2;
         _SafeStr_7393 = new Vector.<BitmapData>(7);
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _offer = null;
         _SafeStr_2452 = null;
         clearAnimation();
         if(_SafeStr_7478)
         {
            _SafeStr_7478.removeEventListener("WME_OUT",onMouseOutLaterRegion);
            _SafeStr_7478.removeEventListener("WME_OVER",onMouseOverLaterRegion);
            _SafeStr_7478 = null;
         }
         if(_SafeStr_7431)
         {
            _SafeStr_7431 = null;
         }
         if(_SafeStr_7039)
         {
            _SafeStr_7039 = null;
         }
         if(!_SafeStr_7393)
         {
            if(_SafeStr_6543)
            {
               _SafeStr_6543.dispose();
               _SafeStr_6543 = null;
            }
            _disposed = true;
            return;
         }
         while(true)
         {
            _SafeStr_7393[0].dispose();
            _SafeStr_7393[0] = null;
            _loc1_++;
         }
      }
      
      public function showConfirmation() : void
      {
         if(!_offer || !_SafeStr_2452 || _disposed)
         {
            return;
         }
         _SafeStr_6543 = createWindow("club_extend_confirmation") as _SafeCls_6138;
         if(!_SafeStr_6543)
         {
            return;
         }
         _SafeStr_6543.procedure = windowEventHandler;
         _SafeStr_6543.center();
         if(!_offer.vip)
         {
            _localizationKey += "basic.";
            var _loc10_:IIconWindow = _SafeStr_6543.findChildByName("club_level_icon") as IIconWindow;
            if(_loc10_)
            {
               null.style = 17;
               null.x += 15;
            }
         }
         var _loc3_:_SafeCls_52 = _SafeStr_2452.localization;
         _SafeStr_6543.findChildByName("normal_price_price_left").caption = _offer.originalPrice.toString();
         _SafeStr_6543.findChildByName("normal_price_price_right").caption = _offer.originalActivityPointPrice.toString();
         _SafeStr_6543.findChildByName("you_save_price_left").caption = _offer.discountCreditAmount.toString();
         _SafeStr_6543.findChildByName("you_save_price_right").caption = _offer.discountActivityPointAmount.toString();
         _SafeStr_6543.findChildByName("your_price_price_left").caption = _offer.priceCredits.toString();
         _SafeStr_6543.findChildByName("your_price_price_right").caption = _offer.priceActivityPoints.toString();
         _SafeStr_6543.title.caption = _loc3_.getLocalization(_localizationKey + "confirm.caption");
         _SafeStr_6543.findChildByName("extend_title").caption = _loc3_.getLocalization(_localizationKey + "confirm.title");
         _SafeStr_6543.findChildByName("normal_price_label").caption = _loc3_.getLocalization(_localizationKey + "normal.label");
         _SafeStr_6543.findChildByName("you_save_label").caption = _loc3_.getLocalization(_localizationKey + "save.label");
         _SafeStr_6543.findChildByName("your_price_label").caption = _loc3_.getLocalization(_localizationKey + "price.label");
         _SafeStr_6543.findChildByName("buy_now_button").caption = _loc3_.getLocalization(_localizationKey + "buy.button");
         _SafeStr_6543.findChildByName("maybe_later_link").caption = _loc3_.getLocalization(_localizationKey + "later.link");
         if(_offer.subscriptionDaysLeft > 1)
         {
            _loc3_.registerParameter(_localizationKey + "expiration_days_left","day",_offer.subscriptionDaysLeft.toString());
            _loc3_.registerParameter(_localizationKey + "expiration_days_left","duration",(31 * _offer.months).toString());
            var _loc11_:String = _loc3_.getLocalization(_localizationKey + "expiration_days_left");
         }
         else
         {
            _loc11_ = _loc3_.getLocalization(_localizationKey + "expires_today");
         }
         _SafeStr_6543.findChildByName("offer_expiration").caption = null;
         _SafeStr_7478 = _SafeStr_6543.findChildByName("maybe_later_region") as IRegionWindow;
         _SafeStr_7431 = _SafeStr_6543.findChildByName("maybe_later_link") as ITextWindow;
         if(!_SafeStr_7478 || !_SafeStr_7431)
         {
            return;
         }
         _SafeStr_7478.addEventListener("WME_OUT",onMouseOutLaterRegion);
         _SafeStr_7478.addEventListener("WME_OVER",onMouseOverLaterRegion);
         var _loc5_:BitmapData = getBitmapDataFromAsset("icon_credit_0");
         setElementBitmapData("normal_price_icon_left",_loc5_);
         setElementBitmapData("you_save_icon_left",_loc5_);
         setActivityPointIconStyle("normal_price_icon_right");
         setActivityPointIconStyle("you_save_icon_right");
         setActivityPointIconStyle("your_price_icon_right");
         var _loc1_:_SafeCls_6139 = _SafeStr_6543.findChildByName("club_teaser") as _SafeCls_6139;
         _loc1_.x = 1;
         _loc1_.y = _SafeStr_6543.height - 144;
         _loc1_.height = 144;
         _loc1_.width = 133;
         var _loc7_:String = _SafeStr_2452.config.interpolate("${image.library.catalogue.url}catalogue/vip_extend_tsr.png");
         if(_SafeStr_2452.config)
         {
            _loc7_ = _SafeStr_2452.config.updateUrlProtocol(_loc7_);
         }
         loadAssetFromUrl("club_teaser","club_teaser",_loc7_,"image/png",onTeaserLoaded);
         var _loc9_:IItemListWindow = _SafeStr_6543.findChildByName("itemlist_vertical") as IItemListWindow;
         if(!_loc9_)
         {
            return;
         }
         var _loc4_:_SafeCls_5986 = _SafeStr_6543.findChildByName("total_amount_line") as _SafeCls_5986;
         if(!_loc4_)
         {
            return;
         }
         var _loc2_:_SafeCls_5986 = _SafeStr_6543.findChildByName("background_container") as _SafeCls_5986;
         if(!_loc2_)
         {
            return;
         }
         _loc2_.height = _loc9_.y + _loc4_.height + _loc4_.y;
         _SafeStr_7039 = _SafeStr_6543.findChildByName("your_price_icon_left") as _SafeCls_6139;
         if(_SafeStr_7039 == null)
         {
            return;
         }
         var _loc8_:int = 0;
         while(true)
         {
            var _loc6_:BitmapDataAsset = _SafeStr_2452.assets.getAssetByName("icon_credit_" + 0) as BitmapDataAsset;
            var _loc12_:BitmapData = _loc6_.content as BitmapData;
            _SafeStr_7393[0] = null.clone();
            _loc8_++;
         }
      }
      
      private function setActivityPointIconStyle(param1:String) : void
      {
         var _loc2_:_SafeCls_5959 = _SafeStr_6543.findChildByName(param1);
         _loc2_.style = _SafeCls_6093.getIconStyleFor(_offer.originalActivityPointType,_SafeStr_2452.config,true);
      }
      
      private function onMouseOutLaterRegion(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_7431)
         {
            _SafeStr_7431.textColor = 0;
         }
      }
      
      private function onMouseOverLaterRegion(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_7431)
         {
            _SafeStr_7431.textColor = 9552639;
         }
      }
      
      private function startAnimation() : void
      {
         if(_SafeStr_7567)
         {
            clearAnimation();
         }
         setAnimationFrame();
         _SafeStr_7567 = new Timer(2000);
         _SafeStr_7567.addEventListener("timer",onAnimationTrigger);
         _SafeStr_7567.start();
      }
      
      private function clearAnimation() : void
      {
         _animationFrame = 0;
         _SafeStr_8164 = 0;
         if(_SafeStr_7118)
         {
            _SafeStr_7118.stop();
            _SafeStr_7118 = null;
         }
         if(_SafeStr_7567)
         {
            _SafeStr_7567.stop();
            _SafeStr_7567 = null;
         }
      }
      
      private function setAnimationFrame() : void
      {
         if(!_SafeStr_7039)
         {
            return;
         }
         if(_SafeStr_7039.bitmap)
         {
            _SafeStr_7039.bitmap.dispose();
         }
         if(_animationFrame < 7)
         {
            _SafeStr_7039.bitmap = new BitmapData(_SafeStr_7039.width,_SafeStr_7039.height,true,0);
            _SafeStr_7039.bitmap.copyPixels(_SafeStr_7393[_animationFrame],_SafeStr_7393[_animationFrame].rect,new Point(0,0));
         }
         else
         {
            _SafeCls_48.log("Animation frame " + _animationFrame);
         }
      }
      
      private function startAnimationFrame() : void
      {
         _SafeStr_7118 = new Timer(75,7 - 1);
         _SafeStr_7118.addEventListener("timer",onAnimationFrame);
         _SafeStr_7118.addEventListener("timerComplete",onAnimationFrameComplete);
         _SafeStr_7118.start();
      }
      
      private function onAnimationTrigger(param1:TimerEvent) : void
      {
         startAnimationFrame();
      }
      
      private function onAnimationFrame(param1:TimerEvent) : void
      {
         _animationFrame += 1;
         setAnimationFrame();
      }
      
      private function onAnimationFrameComplete(param1:TimerEvent) : void
      {
         if(_SafeStr_7118)
         {
            _SafeStr_7118.stop();
            _SafeStr_7118 = null;
         }
         _animationFrame = 0;
         setAnimationFrame();
         if(_SafeStr_8164 == 0)
         {
            _SafeStr_8164 = 1;
            startAnimationFrame();
         }
         else
         {
            _SafeStr_8164 = 0;
         }
      }
      
      private function getBitmapDataFromAsset(param1:String) : BitmapData
      {
         var _loc2_:BitmapDataAsset = _SafeStr_2452.assets.getAssetByName(param1) as BitmapDataAsset;
         if(_loc2_ != null)
         {
            return _loc2_.content as BitmapData;
         }
         return null;
      }
      
      private function setElementBitmapData(param1:String, param2:BitmapData) : void
      {
         var _loc3_:_SafeCls_6139 = _SafeStr_6543.findChildByName(param1) as _SafeCls_6139;
         if(_loc3_.bitmap != null)
         {
            _loc3_.bitmap.dispose();
         }
         if(param2 != null && _loc3_ != null)
         {
            if(_loc3_.width != param2.width)
            {
               _loc3_.width = param2.width;
            }
            if(_loc3_.height != param2.height)
            {
               _loc3_.height = param2.height;
            }
            _loc3_.bitmap = new BitmapData(_loc3_.width,_loc3_.height,true,0);
            _loc3_.bitmap.copyPixels(param2,param2.rect,new Point(0,0));
         }
      }
      
      private function loadAssetFromUrl(param1:String, param2:String, param3:String, param4:String, param5:Function) : Boolean
      {
         var _loc8_:BitmapData = getBitmapDataFromAsset(param2);
         if(_loc8_ != null)
         {
            setElementBitmapData(param1,_loc8_);
            return true;
         }
         var _loc6_:URLRequest = new URLRequest(param3);
         var _loc7_:AssetLoaderStruct = _SafeStr_2452.assets.loadAssetFromFile(param2,_loc6_,param4);
         if(!_loc7_)
         {
            return false;
         }
         _loc7_.addEventListener("AssetLoaderEventComplete",param5);
         return true;
      }
      
      private function onTeaserLoaded(param1:AssetLoaderEvent) : void
      {
         var _loc2_:AssetLoaderStruct = null;
         var _loc3_:BitmapData = null;
         if(!_disposed)
         {
            _loc2_ = param1.target as AssetLoaderStruct;
            if(_loc2_ != null)
            {
               _loc3_ = getBitmapDataFromAsset(_loc2_.assetName);
               setElementBitmapData("club_teaser",_loc3_);
            }
         }
      }
      
      private function windowEventHandler(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(!param1 || !param2 || !_SafeStr_2452 || !_offer || _disposed)
         {
            return;
         }
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         switch(param2.name)
         {
            case "buy_now_button":
               _SafeStr_2452.confirmSelection();
               break;
            case "header_button_close":
            case "maybe_later_region":
               _SafeStr_2452.closeConfirmation();
         }
      }
      
      private function createWindow(param1:String) : _SafeCls_5959
      {
         if(!_SafeStr_2452 || !_SafeStr_2452.assets || !_SafeStr_2452.windowManager || _disposed)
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
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_1965 = "_-8s"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6093 = "_-z11"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafePkg_168 = "_-41m"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_7039 = "_-W1R"
 * @identifier _SafeStr_7118 = "_-I11"
 * @identifier _SafeStr_7393 = "_-42U"
 * @identifier _SafeStr_7431 = "_-fT"
 * @identifier _SafeStr_7478 = "_-61y"
 * @identifier _SafeStr_7567 = "_-D1y"
 * @identifier _SafeStr_8164 = "_-vz"
 * @identifier _SafeStr_10347 = "_-L1i"
 * @identifier _SafeStr_10572 = "_-e1Q"
 */
