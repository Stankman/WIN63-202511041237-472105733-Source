package com.sulake.habbo.catalog.targetedoffers
{
   import _SafePkg_215._SafeCls_1108;
   import _SafePkg_215._SafeCls_659;
   import _SafePkg_215._SafeCls_890;
   import _SafePkg_215._SafeCls_1100;
   import _SafePkg_168._SafeCls_961;
   import _SafePkg_168._SafeCls_167;
   import _SafePkg_1351._SafeCls_1701;
   import _SafePkg_296._SafeCls_1158;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog.purse.PurseUpdateEvent;
   import com.sulake.habbo.catalog.targetedoffers.data.HabboMallOffer;
   import com.sulake.habbo.catalog.targetedoffers.data.TargetedOffer;
   import com.sulake.habbo.catalog.targetedoffers.util.MallOfferExternalInterfaceHelper;
   import com.sulake.habbo.session.product._SafeCls_4306;
   
   public class OfferController implements _SafeCls_4306
   {
      
      private var _offerDialog:TargetedOfferDialogView;
      
      private var _SafeStr_8097:MallOfferDialogView;
      
      private var _SafeStr_7930:_SafeCls_47;
      
      private var _SafeStr_8081:TargetedOfferPurchaseConfirmationView;
      
      private var _SafeStr_8464:MallOfferExternalInterfaceHelper;
      
      private var _catalog:HabboCatalog;
      
      private var _disposed:Boolean;
      
      public function OfferController(param1:HabboCatalog)
      {
         super();
         _catalog = param1;
         _catalog.connection.addMessageEvent(new _SafeCls_167(onTargetedOffer));
         _catalog.connection.addMessageEvent(new _SafeCls_961(onTargetedOfferNotFound));
         _catalog.events.addEventListener("catalog_purse_update",onPurseUpdate);
         _catalog.sessionDataManager.addProductsReadyEventListener(this);
      }
      
      public function get catalog() : HabboCatalog
      {
         return _catalog;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         destroyView();
         if(_SafeStr_8464)
         {
            _SafeStr_8464.dispose();
            _SafeStr_8464 = null;
         }
      }
      
      public function productDataReady() : void
      {
         _catalog.connection.send(new _SafeCls_1100());
      }
      
      private function onTargetedOffer(param1:_SafeCls_167) : void
      {
         var _loc3_:_SafeCls_1701 = param1.getParser();
         var _loc2_:TargetedOffer = new TargetedOffer(_loc3_.data);
         if(_loc2_.trackingState == 4)
         {
            minimizeOffer(_loc2_);
         }
         else
         {
            maximizeOffer(_loc2_);
         }
      }
      
      private function onTargetedOfferNotFound(param1:_SafeCls_961) : void
      {
         _SafeStr_8464 = new MallOfferExternalInterfaceHelper(this);
      }
      
      public function onHabboMallOffer(param1:HabboMallOffer) : void
      {
         if(param1.trackingState == 2)
         {
            return;
         }
         switch(param1.trackingState)
         {
            case 0:
            case 5:
            case 6:
               maximizeMallOffer(param1);
               break;
            case 2:
               return;
            default:
               minimizeMallOffer(param1);
         }
      }
      
      public function maximizeMallOffer(param1:HabboMallOffer) : void
      {
         if(_SafeStr_8097)
         {
            return;
         }
         destroyView();
         _SafeStr_8097 = new MallOfferDialogView(this,param1);
         _catalog.connection.send(new _SafeCls_659(param1.targetedOfferId,6));
      }
      
      public function minimizeMallOffer(param1:HabboMallOffer, param2:Boolean = false) : void
      {
         destroyView();
         _SafeStr_7930 = new MallOfferMinimizedView(this,param1);
      }
      
      public function onHabboMallOfferOpened(param1:HabboMallOffer) : void
      {
         _catalog.connection.send(new _SafeCls_659(param1.targetedOfferId,1));
         _catalog.openCreditsHabblet();
         minimizeMallOffer(param1);
      }
      
      public function onHabboMallOfferClosed(param1:HabboMallOffer) : void
      {
         _catalog.connection.send(new _SafeCls_659(param1.targetedOfferId,4));
         minimizeMallOffer(param1);
      }
      
      public function minimizeOffer(param1:TargetedOffer) : void
      {
         destroyView();
         _SafeStr_7930 = new TargetedOfferMinimizedView(this,param1);
         _catalog.connection.send(new _SafeCls_890(param1.id,4));
      }
      
      public function maximizeOffer(param1:TargetedOffer) : void
      {
         if(_offerDialog)
         {
            return;
         }
         destroyView();
         if(!param1.isExpired())
         {
            var _loc2_:String = getLayoutOverride(param1);
            _offerDialog = new TargetedOfferDialogView(this,param1);
            if(null != null)
            {
               _offerDialog.buildWindow(null);
            }
            else
            {
               _offerDialog.buildWindow("targeted_offer_dialog_xml");
            }
            _catalog.connection.send(new _SafeCls_890(param1.id,1));
         }
      }
      
      public function purchaseTargetedOffer(param1:TargetedOffer, param2:int) : void
      {
         _catalog.connection.send(new _SafeCls_1108(param1.id,param2));
         param1.purchased(param2);
         if(param1.purchaseLimit > 0)
         {
            minimizeOffer(param1);
         }
         else
         {
            destroyView();
         }
      }
      
      public function sendLogEvent(param1:String, param2:String = "") : void
      {
         if(!_catalog || !_catalog.connection)
         {
            return;
         }
         _catalog.connection.send(new _SafeCls_1158("TargetedOffers","FLASH.UNKNOWN",param1,param2));
      }
      
      public function purchaseCredits(param1:TargetedOffer) : void
      {
         sendLogEvent("targeted.offer.open.credits.page.clicked",param1.identifier);
         _catalog.openCreditsHabblet();
      }
      
      public function attachExtension(param1:_SafeCls_5959) : void
      {
         _catalog.toolbar.extensionView.attachExtension("targeted_offer",param1,13);
      }
      
      public function showConfirmation(param1:TargetedOffer, param2:int) : void
      {
         if(_SafeStr_8081)
         {
            return;
         }
         destroyView();
         _SafeStr_8081 = new TargetedOfferPurchaseConfirmationView(this,param1,param2);
      }
      
      private function onPurseUpdate(param1:PurseUpdateEvent) : void
      {
         if(_offerDialog)
         {
            _offerDialog.updateButtonStates();
         }
      }
      
      public function destroyView() : void
      {
         if(_offerDialog)
         {
            _offerDialog.dispose();
            _offerDialog = null;
         }
         if(_SafeStr_8097)
         {
            _SafeStr_8097.dispose();
            _SafeStr_8097 = null;
         }
         if(_SafeStr_7930)
         {
            _catalog.toolbar.extensionView.detachExtension("targeted_offer");
            _SafeStr_7930.dispose();
            _SafeStr_7930 = null;
         }
         if(_SafeStr_8081)
         {
            _SafeStr_8081.dispose();
            _SafeStr_8081 = null;
         }
      }
      
      private function getLayoutOverride(param1:TargetedOffer) : String
      {
         return _catalog.getProperty("targeted.offer.override.layout." + param1.id);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_167 = "_-a1L"
 * @identifier _SafeCls_659 = "_-IF"
 * @identifier _SafeCls_890 = "_-U1X"
 * @identifier _SafeCls_961 = "_-J2Y"
 * @identifier _SafeCls_1100 = "_-m1E"
 * @identifier _SafeCls_1108 = "_-H1R"
 * @identifier _SafeCls_1158 = "_-q1Q"
 * @identifier _SafeCls_1701 = "_-O1h"
 * @identifier _SafeCls_4306 = "_-yy"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafePkg_168 = "_-41m"
 * @identifier _SafePkg_215 = "_-2u"
 * @identifier _SafePkg_296 = "_-x1E"
 * @identifier _SafePkg_1351 = "_-VT"
 * @identifier _SafeStr_7930 = "_-kt"
 * @identifier _SafeStr_8081 = "_-a1q"
 * @identifier _SafeStr_8097 = "_-I1k"
 * @identifier _SafeStr_8464 = "_-k1a"
 */
