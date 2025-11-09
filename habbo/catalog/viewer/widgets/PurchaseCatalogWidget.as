package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_5964;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_5979;
   import com.sulake.habbo.catalog.viewer._SafeCls_6006;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetInitPurchaseEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetPurchaseOverrideEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetSpinnerEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetToggleEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.SelectProductEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.SetExtraPurchaseParameterEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.SetRoomPreviewerStuffDataEvent;
   import com.sulake.habbo.catalog.viewer.widgets.utils.RentUtils;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.habbo.tracking.HabboTracking;
   
   public class PurchaseCatalogWidget extends CatalogWidget implements _SafeCls_6184
   {
      
      private var _stubPurchaseVipXML:XML;
      
      private var _SafeStr_8212:_SafeCls_5986;
      
      private var _offer:_SafeCls_5979;
      
      private var _additionalParameters:String = "";
      
      private var _SafeStr_9158:IStuffData = null;
      
      private var _SafeStr_7483:int = 1;
      
      private var _purchaseCallback:Function;
      
      private var _catalog:HabboCatalog;
      
      private var _SafeStr_8746:Boolean;
      
      private var _SafeStr_9684:Boolean = false;
      
      private var _SafeStr_2628:Boolean = true;
      
      public function PurchaseCatalogWidget(param1:_SafeCls_5986, param2:HabboCatalog)
      {
         super(param1);
         _catalog = param2;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         events.removeEventListener("SELECT_PRODUCT",onSelectProduct);
         events.removeEventListener("CWE_SET_EXTRA_PARM",onSetParameter);
         events.removeEventListener("PURCHASE_OVERRIDE",onPurchaseOverride);
         events.removeEventListener("CWE_SET_PREVIEWER_STUFFDATA",onSetPreviewerStuffData);
         events.removeEventListener("CWE_TOGGLE",onToggleWidget);
         super.dispose();
      }
      
      private function onToggleWidget(param1:CatalogWidgetToggleEvent) : void
      {
         if(param1.widgetId == "purchaseWidget")
         {
            _SafeStr_2628 = param1.enabled;
            window.visible = _SafeStr_2628;
         }
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         if(_catalog.catalogType == "BUILDERS_CLUB")
         {
            _window.visible = false;
            return true;
         }
         attachWidgetView("purchaseWidget");
         _window.findChildByName("selection_information").visible = true;
         _window.findChildByName("default_buttons").visible = false;
         _SafeStr_8746 = false;
         if(window.tags.indexOf("ROOM_INITIATE_PURCHASE") > -1)
         {
            _catalog.sendRoomAdPurchaseInitiatedEvent();
         }
         _window.findChildByName("buy_button").addEventListener("WME_CLICK",onPurchase);
         var _loc2_:_SafeCls_5973 = _window.findChildByName("gift_button") as _SafeCls_5973;
         if(window.tags.indexOf("NO_GIFT_OPTION") > -1)
         {
            _SafeStr_8746 = true;
            _loc2_.visible = false;
         }
         _loc2_.addEventListener("WME_CLICK",onGift);
         _loc2_.disable();
         var _loc1_:XmlAsset = _catalog.assets.getAssetByName("purchaseWidgetBuyVipStub") as XmlAsset;
         if(_loc1_ != null)
         {
            _stubPurchaseVipXML = _loc1_.content as XML;
         }
         events.addEventListener("SELECT_PRODUCT",onSelectProduct);
         events.addEventListener("CWE_SET_EXTRA_PARM",onSetParameter);
         events.addEventListener("PURCHASE_OVERRIDE",onPurchaseOverride);
         events.addEventListener("INIT_PURCHASE",initPurchase);
         events.addEventListener("CWE_SET_PREVIEWER_STUFFDATA",onSetPreviewerStuffData);
         events.addEventListener("CWSE_VALUE_CHANGED",onSpinnerValueChanged);
         events.addEventListener("CWE_EXTRA_PARAM_REQUIRED_FOR_BUY",onExtraParamRequired);
         events.addEventListener("CWE_TOGGLE",onToggleWidget);
         return true;
      }
      
      private function onPurchaseOverride(param1:CatalogWidgetPurchaseOverrideEvent) : void
      {
         _purchaseCallback = param1.callback;
      }
      
      private function attachStub(param1:_SafeCls_5979) : void
      {
         if(_SafeStr_8212 != null)
         {
            _SafeStr_8212.visible = false;
            _window.removeChild(_SafeStr_8212);
            _SafeStr_8212.dispose();
            _SafeStr_8212 = null;
         }
      }
      
      private function get extraParamRequirementsMet() : Boolean
      {
         return !(_SafeStr_9684 && _additionalParameters == "");
      }
      
      private function onSelectProduct(param1:SelectProductEvent) : void
      {
         _SafeStr_7483 = 1;
         _offer = param1.offer;
         _window.findChildByName("selection_information").visible = false;
         _window.findChildByName("default_buttons").visible = true;
         attachStub(_offer);
         _catalog.purchaseWillBeGift(false);
         if(_SafeStr_8212 == null)
         {
            enableBuyButton(extraParamRequirementsMet);
            enableGiftButton(extraParamRequirementsMet);
            RentUtils.updateBuyCaption(_offer,_window.findChildByName("purchase_label"));
            var _loc2_:_SafeCls_5959 = _window.findChildByName("gift_button");
            if(!_offer.giftable)
            {
               enableGiftButton(false);
            }
            var _loc3_:Boolean = isSoldOut(_offer);
            window.visible = _SafeStr_2628;
         }
         else
         {
            enableBuyButton(false);
            enableGiftButton(false);
         }
      }
      
      private function isSoldOut(param1:_SafeCls_5979) : Boolean
      {
         var _loc2_:_SafeCls_6006 = null;
         var _loc3_:Boolean = false;
         if(param1 != null)
         {
            if(param1.pricingModel == "pricing_model_single")
            {
               _loc2_ = _offer.product;
               if(_loc2_ != null && _loc2_.isUniqueLimitedItem)
               {
                  return _loc2_.uniqueLimitedItemsLeft == 0;
               }
            }
         }
         return false;
      }
      
      private function enableBuyButton(param1:Boolean) : void
      {
         if(_catalog.sessionDataManager.isAccountSafetyLocked())
         {
            param1 = false;
         }
         enableButton("buy_button",param1);
      }
      
      private function enableGiftButton(param1:Boolean) : void
      {
         if(_catalog.sessionDataManager.isAccountSafetyLocked())
         {
            param1 = false;
         }
         enableButton("gift_button",param1);
      }
      
      private function enableButton(param1:String, param2:Boolean) : void
      {
         if(_window == null)
         {
            return;
         }
         var _loc3_:_SafeCls_5959 = _window.findChildByName(param1);
         if(_loc3_ == null)
         {
            return;
         }
         if(param2)
         {
            _loc3_.enable();
            _loc3_.blend = 1;
         }
         else
         {
            _loc3_.disable();
            _loc3_.blend = 0.5;
         }
      }
      
      private function onSetParameter(param1:SetExtraPurchaseParameterEvent) : void
      {
         _additionalParameters = param1.parameter;
         enableBuyButton(extraParamRequirementsMet);
         enableGiftButton(_offer != null && _offer.giftable && extraParamRequirementsMet && _SafeStr_7483 == 1);
      }
      
      private function onPurchase(param1:WindowMouseEvent, param2:Boolean = false) : void
      {
         var event:WindowMouseEvent = param1;
         var isGift:Boolean = param2;
         if(!_catalog.verifyClubLevel(_offer.clubLevel))
         {
            _catalog.openClubCenter();
            return;
         }
         _catalog.purchaseWillBeGift(isGift);
         if(_purchaseCallback == null)
         {
            if(_offer != null)
            {
               if(_catalog.roomAdPurchaseData != null && _catalog.roomAdPurchaseData.offerId == _offer.offerId)
               {
                  if(_catalog.roomAdPurchaseData.flatId == 0)
                  {
                     _catalog.windowManager.alert("${roomad.error.title}","${roomad.alert.no.available.room}",0,function(param1:_SafeCls_5964, param2:_SafeCls_5966):void
                     {
                        param1.dispose();
                     });
                     return;
                  }
                  if(_catalog.roomAdPurchaseData.name == null || _catalog.roomAdPurchaseData.name.length < 5 || _catalog.roomAdPurchaseData.name.substr(0,1) == " ")
                  {
                     _catalog.windowManager.alert("${roomad.error.title}","${roomad.alert.name.empty}",0,function(param1:_SafeCls_5964, param2:_SafeCls_5966):void
                     {
                        param1.dispose();
                     });
                     return;
                  }
               }
               _catalog.showPurchaseConfirmation(_offer,page.pageId,_additionalParameters,_SafeStr_7483,_SafeStr_9158,null,true,null);
            }
         }
         else
         {
            _purchaseCallback(event);
         }
      }
      
      private function onGift(param1:WindowMouseEvent) : void
      {
         onPurchase(param1,true);
         HabboTracking.getInstance().trackEventLog("Catalog","click","client.buy_as_gift.clicked");
      }
      
      private function initPurchase(param1:CatalogWidgetInitPurchaseEvent) : void
      {
         if(_offer != null)
         {
            _catalog.showPurchaseConfirmation(_offer,page.pageId,_additionalParameters,_SafeStr_7483,_SafeStr_9158,null,true,null);
         }
      }
      
      private function onBuyClub(param1:WindowMouseEvent) : void
      {
         _catalog.rememberPageDuringVipPurchase(page.pageId);
         _catalog.openClubCenter();
         HabboTracking.getInstance().trackEventLog("Catalog","click","BUY_CLUB");
      }
      
      private function onSetPreviewerStuffData(param1:SetRoomPreviewerStuffDataEvent) : void
      {
         _SafeStr_9158 = param1.stuffData;
      }
      
      private function onSpinnerValueChanged(param1:CatalogWidgetSpinnerEvent) : void
      {
         _SafeStr_7483 = param1.value;
         if(_SafeStr_7483 > 1)
         {
            enableGiftButton(false);
         }
         else if(_offer != null && extraParamRequirementsMet)
         {
            enableGiftButton(_offer.giftable);
         }
      }
      
      private function onExtraParamRequired(param1:CatalogWidgetEvent) : void
      {
         _SafeStr_9684 = true;
         enableBuyButton(extraParamRequirementsMet);
         enableGiftButton(_offer != null && extraParamRequirementsMet && _SafeStr_7483 == 1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5964 = "_-H1p"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5979 = "_-s1F"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6006 = "_-Gs"
 * @identifier _SafeCls_6184 = "_-HU"
 * @identifier _SafeStr_2628 = "_-51a"
 * @identifier _SafeStr_7483 = "_-A17"
 * @identifier _SafeStr_8212 = "_-2L"
 * @identifier _SafeStr_8746 = "_-L2N"
 * @identifier _SafeStr_9158 = "_-D2Q"
 * @identifier _SafeStr_9684 = "_-92T"
 */
