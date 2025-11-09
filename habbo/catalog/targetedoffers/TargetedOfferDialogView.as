package com.sulake.habbo.catalog.targetedoffers
{
   import com.sulake.core.runtime._SafeCls_53;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.catalog.purse._SafeCls_6093;
   import com.sulake.habbo.catalog.targetedoffers.data.TargetedOffer;
   import flash.text.StyleSheet;
   
   public class TargetedOfferDialogView extends OfferView
   {
      
      private static const IMAGE_DEFAULT_URL:String = "targetedoffers/offer_default.png";
      
      private var _SafeStr_7483:int = 1;
      
      public function TargetedOfferDialogView(param1:OfferController, param2:TargetedOffer)
      {
         super(param1,param2);
      }
      
      public function buildWindow(param1:String) : void
      {
         if(!_SafeStr_2452.catalog || !_SafeStr_2452.catalog.windowManager)
         {
            return;
         }
         _window = _SafeCls_5986(_SafeStr_2452.catalog.windowManager.buildFromXML(XML(_SafeStr_2452.catalog.assets.getAssetByName(param1).content)));
         if(_SafeCls_6138(_window))
         {
            _SafeCls_6138(_window).title.text = getLocalization(_offer.title);
         }
         var _loc5_:ITextWindow = ITextWindow(_window.findChildByName("txt_title"));
         if(_loc5_)
         {
            _loc5_.text = getLocalization(_offer.title);
         }
         _loc5_ = ITextWindow(_window.findChildByName("txt_description"));
         if(_loc5_)
         {
            _loc5_.text = getLocalization(_offer.description);
            setLinkStyle(_loc5_);
         }
         _loc5_ = ITextWindow(_window.findChildByName("txt_price_label"));
         if(_loc5_)
         {
            _loc5_.text = getLocalization("targeted.offer.price.label");
         }
         var _loc6_:_SafeCls_58 = _SafeStr_2452.catalog.utils.getPriceMap(_offer,_SafeStr_7483);
         renderPrice(_window,_loc6_);
         var _loc3_:IStaticBitmapWrapperWindow = IStaticBitmapWrapperWindow(_window.findChildByName("bmp_illustration"));
         if(_loc3_)
         {
            var _loc2_:String = (_SafeStr_2452.catalog as _SafeCls_53).getProperty("image.library.url");
            var _loc4_:String = getPreviewImageOverride(_offer);
            if(_loc4_ == null || null.length == 0)
            {
               _loc4_ = _offer.imageUrl && _offer.imageUrl.length > 0 ? _offer.imageUrl : "targetedoffers/offer_default.png";
            }
            _loc3_.assetUri = null + null;
         }
         _SafeStr_7346 = getLocalization("targeted.offer.timeleft","");
         if(_offer.expirationTime == 0)
         {
            if(_window.findChildByName("cnt_time_left"))
            {
               _window.findChildByName("cnt_time_left").visible = false;
            }
         }
         else
         {
            startUpdateTimer();
         }
         var _loc7_:ITextFieldWindow = _window.findChildByName("quantity_input") as ITextFieldWindow;
         if(_loc7_)
         {
            _loc7_.addEventListener("WKE_KEY_UP",onQuantityInputEvent);
         }
         _window.procedure = onInput;
         _window.center();
         updatePriceText();
         updateButtonStates();
      }
      
      private function renderPrice(param1:_SafeCls_5986, param2:_SafeCls_58) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc3_:* = param2.getValue("credit");
         param1.findChildByName("txt_price_credits").caption = _loc3_.amount;
         var _loc4_:* = param2.getValue("activityPoint");
         if(_loc4_ != null)
         {
            param1.findChildByName("txt_price_activityPoints").caption = _loc4_.amount;
            setActivityPointIconStyle("activityPoints_icon",param1,_loc4_.activityPointType);
         }
         else
         {
            param1.findChildByName("txt_price_activityPoints").caption = "0";
            setActivityPointIconStyle("activityPoints_icon",param1,5);
         }
      }
      
      private function setActivityPointIconStyle(param1:String, param2:_SafeCls_5986, param3:int) : void
      {
         var _loc4_:_SafeCls_5959 = param2.findChildByName(param1);
         _loc4_.style = _SafeCls_6093.getIconStyleFor(param3,_SafeStr_2452.catalog,true);
      }
      
      override protected function setTimeLeft(param1:String) : void
      {
         var _loc3_:ITextWindow = ITextWindow(_window.findChildByName("txt_time_left"));
         if(!_loc3_)
         {
            return;
         }
         _loc3_.text = param1;
         if(!_SafeStr_7346)
         {
            return;
         }
         var _loc4_:int = Math.max(_SafeStr_7346.indexOf("%timeleft%"),0);
         var _loc2_:ITextWindow = ITextWindow(_window.findChildByName("txt_time_left_label_1"));
         if(_loc2_)
         {
            _loc2_.text = _SafeStr_7346.substr(0,_loc4_ - 1);
         }
         _loc2_ = ITextWindow(_window.findChildByName("txt_time_left_label_2"));
         if(_loc2_)
         {
            _loc2_.text = _SafeStr_7346.substr(_loc4_ + 10,_SafeStr_7346.length);
         }
      }
      
      public function updateButtonStates() : void
      {
         var _loc4_:ITextWindow = ITextWindow(_window.findChildByName("txt_status"));
         if(!_loc4_)
         {
            return;
         }
         var _loc1_:Boolean = _offer.checkPurseBalance(_SafeStr_2452.catalog.getPurse(),_SafeStr_7483);
         if(_loc1_)
         {
            _loc4_.text = "";
         }
         else if(_window.findChildByName("btn_buy"))
         {
            _window.findChildByName("btn_buy").disable();
         }
         if(_window.findChildByName("cnt_quantity"))
         {
            _window.findChildByName("cnt_quantity").visible = _offer.purchaseLimit > 1;
         }
         if(_window.findChildByName("btn_get_credits"))
         {
            _window.findChildByName("btn_get_credits").visible = !_loc1_;
         }
         var _loc2_:_SafeCls_5959 = _window.findChildByName("btn_buy");
         if(_loc2_)
         {
            if(_loc1_ && isQuantityValid())
            {
               _loc2_.enable();
            }
            else
            {
               _loc2_.disable();
            }
         }
         var _loc3_:IItemListWindow = IItemListWindow(_window.findChildByName("itemlist_buttonbar"));
         if(_loc3_)
         {
            _loc3_.arrangeListItems();
            _loc3_.arrangeListItems();
         }
      }
      
      private function updatePriceText() : void
      {
         var _loc2_:ITextWindow = ITextWindow(_window.findChildByName("txt_price_credits"));
         if(_loc2_)
         {
            _loc2_.text = _SafeStr_7483 * _offer.priceInCredits + "";
         }
         var _loc1_:ITextWindow = ITextWindow(_window.findChildByName("txt_price_activityPoints"));
         if(_loc1_)
         {
            _loc1_.text = _SafeStr_7483 * _offer.priceInActivityPoints + "";
         }
      }
      
      private function onInput(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(!_SafeStr_2452)
         {
            return;
         }
         if(param1.type == "WME_DOWN")
         {
            switch(param2.name)
            {
               case "header_button_close":
                  _SafeStr_2452.minimizeOffer(_offer);
                  break;
               case "btn_get_credits":
                  _SafeStr_2452.purchaseCredits(_offer);
                  break;
               case "btn_buy":
                  if(!isQuantityValid())
                  {
                     return;
                  }
                  _SafeStr_2452.showConfirmation(_offer,_SafeStr_7483);
            }
         }
      }
      
      private function isQuantityValid() : Boolean
      {
         return _SafeStr_7483 >= 1 && _SafeStr_7483 <= _offer.purchaseLimit;
      }
      
      private function onQuantityInputEvent(param1:WindowKeyboardEvent) : void
      {
         var _loc2_:int = parseInt(param1.target.caption);
         if(_loc2_ == 0 && param1.target.caption != "" || _loc2_ > 999 || _loc2_ > _offer.purchaseLimit)
         {
            param1.target.caption = _SafeStr_7483.toString();
            return;
         }
         _SafeStr_7483 = _loc2_;
         updatePriceText();
         updateButtonStates();
      }
      
      private function setLinkStyle(param1:ITextWindow) : void
      {
         if(!param1)
         {
            return;
         }
         var _loc3_:StyleSheet = new StyleSheet();
         var _loc2_:Object = {};
         _loc2_.textDecoration = "underline";
         _loc3_.setStyle("a:link",_loc2_);
         param1.styleSheet = _loc3_;
      }
      
      private function getPreviewImageOverride(param1:TargetedOffer) : String
      {
         return _SafeStr_2452.catalog.getProperty("targeted.offer.override.preview_image." + param1.id);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_53 = "_-pa"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6093 = "_-z11"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_7346 = "_-A2N"
 * @identifier _SafeStr_7483 = "_-A17"
 */
