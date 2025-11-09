package com.sulake.habbo.catalog.purchase
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.localization.ILocalization;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6016;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils.IIterable;
   import com.sulake.core.window.utils.IIterator;
   import com.sulake.core.window.utils._SafeCls_5964;
   import com.sulake.habbo.avatar._SafeCls_5991;
   import com.sulake.habbo.avatar._SafeCls_4502;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog.HabboCatalogUtils;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_5979;
   import com.sulake.habbo.catalog.club.ClubBuyOfferData;
   import com.sulake.habbo.catalog.collectibles.CollectiblesController;
   import com.sulake.habbo.catalog.collectibles.CollectiblesView;
   import com.sulake.habbo.catalog.collectibles.RenderableShopNftItem;
   import com.sulake.habbo.catalog.collectibles.tabs.MintTokenPurchaseOffer;
   import com.sulake.habbo.catalog.collectibles.tabs.NftStorePurchaseOffer;
   import com.sulake.habbo.catalog.viewer.GameTokensOffer;
   import com.sulake.habbo.catalog.viewer.Offer;
   import com.sulake.habbo.catalog.viewer._SafeCls_6006;
   import com.sulake.habbo.catalog.viewer._SafeCls_6075;
   import com.sulake.habbo.catalog.viewer._SafeCls_6253;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetEvent;
   import com.sulake.habbo.catalog.viewer.widgets.utils.RentUtils;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_2088;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_2006;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.habbo.room._SafeCls_6123;
   import com.sulake.habbo.room._SafeCls_5993;
   import com.sulake.habbo.session.furniture._SafeCls_5982;
   import com.sulake.habbo.session.product._SafeCls_6043;
   import com.sulake.habbo.tracking.HabboTracking;
   import com.sulake.habbo.window.widgets._SafeCls_6025;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   import flash.events.TimerEvent;
   import flash.geom.Matrix;
   import flash.text.TextFormat;
   import flash.utils.Timer;
   
   public class PurchaseConfirmationDialog implements _SafeCls_4502, _SafeCls_5993
   {
      
      private var _catalog:HabboCatalog;
      
      private var _roomEngine:IRoomEngine;
      
      private var _localization:_SafeCls_52;
      
      private var _SafeStr_6677:CollectiblesController;
      
      private var _collectibles:CollectiblesView;
      
      private var _assets:_SafeCls_55;
      
      private var _offerId:int;
      
      private var _SafeStr_2550:String = "";
      
      private var _SafeStr_2521:int;
      
      private var _SafeStr_7690:String;
      
      private var _SafeStr_3054:IStuffData = null;
      
      private var _SafeStr_3559:Array;
      
      private var _userName:String;
      
      private var _SafeStr_6836:_SafeCls_5986;
      
      private var _SafeStr_7611:_SafeCls_5986;
      
      private var _highlightIndex:int = -1;
      
      private var _SafeStr_7483:int;
      
      private var _SafeStr_10093:Boolean = false;
      
      private var _SafeStr_9755:String;
      
      private const MAX_SUGGESTIONS:int = 10;
      
      private var _receiverName:String = "";
      
      private var _SafeStr_8299:int;
      
      private var _SafeStr_8575:int = 0;
      
      private var _SafeStr_2867:Array = [];
      
      private var _SafeStr_2901:Array = [];
      
      private var _SafeStr_2857:Array = [];
      
      private var _SafeStr_6697:int;
      
      private var _SafeStr_6692:int;
      
      private var _SafeStr_8026:int;
      
      private var _SafeStr_7661:int;
      
      private var _SafeStr_6958:Timer = null;
      
      private const COLOR_EVEN:uint = 4293848814;
      
      private const COLOR_ODD:uint = 4294967295;
      
      private const COLOR_HIGHLIGHT:uint = 4291613146;
      
      private var _window:_SafeCls_6138;
      
      private var _disposed:Boolean = false;
      
      public function PurchaseConfirmationDialog(param1:_SafeCls_52, param2:_SafeCls_55)
      {
         super();
         _localization = param1;
         _assets = param2;
      }
      
      private static function isValentinesBox(param1:int) : Boolean
      {
         return param1 == 8;
      }
      
      public function showOffer(param1:IHabboCatalog, param2:IRoomEngine, param3:_SafeCls_5979, param4:int, param5:String, param6:int, param7:IStuffData, param8:Array, param9:String, param10:BitmapData) : void
      {
         _catalog = param1 as HabboCatalog;
         _roomEngine = param2;
         _offerId = param3.offerId;
         _SafeStr_2521 = param4;
         _SafeStr_7690 = param5;
         _SafeStr_3054 = param7;
         _SafeStr_3559 = param8;
         _userName = param9;
         _SafeStr_7483 = param6;
         _SafeStr_10093 = _catalog.bundleDiscountEnabled ? param3.bundlePurchaseAllowed : false;
         if(param3 is Offer && param3.product != null)
         {
            _SafeStr_2550 = param3.product.productType;
         }
         else if(param3 is ClubBuyOfferData || HabboCatalogUtils.buildersClub(param3.localizationId))
         {
            _SafeStr_2550 = "h";
         }
         else if(param3 is GameTokensOffer)
         {
            _SafeStr_2550 = "GAME_TOKEN";
         }
         else if(param3 is MintTokenPurchaseOffer)
         {
            _SafeStr_2550 = "MINT_TOKEN";
         }
         else
         {
            if(!(param3 is NftStorePurchaseOffer))
            {
               return;
            }
            var _loc11_:NftStorePurchaseOffer = param3 as NftStorePurchaseOffer;
            _SafeStr_2550 = "n";
            _SafeStr_9755 = null.productCode;
         }
         showConfirmationDialog(param3,param10);
         _catalog.syncPlacedOfferWithPurchase(param3);
      }
      
      private function hideRaffle() : void
      {
         var _loc1_:_SafeCls_5959 = _window.findChildByName("raffle_container");
         if(_loc1_ != null && _loc1_.visible)
         {
            _loc1_.visible = false;
            if(_SafeStr_6958 != null)
            {
               _catalog.notifications.addItem("${notification.raffle.ongoing}","ltd");
            }
         }
      }
      
      public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         hideRaffle();
         _disposed = true;
         _catalog = null;
         _roomEngine = null;
         _offerId = -1;
         _SafeStr_2521 = -1;
         _SafeStr_7690 = "";
         _SafeStr_3559 = null;
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_6958 != null && _SafeStr_6958.running)
         {
            _SafeStr_6958.stop();
         }
         _SafeStr_6958 = null;
         _SafeStr_6836 = null;
         if(_SafeStr_7611 != null)
         {
            _SafeStr_7611.dispose();
            _SafeStr_7611 = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get productType() : String
      {
         return _SafeStr_2550;
      }
      
      public function getIconWrapper() : _SafeCls_6139
      {
         return _window ? _window.findChildByName("product_image") as _SafeCls_6139 : null;
      }
      
      public function getNftImage() : _SafeCls_6025
      {
         var _loc1_:_SafeCls_6062 = _window.findChildByName("nft_image") as _SafeCls_6062;
         return _loc1_.widget as _SafeCls_6025;
      }
      
      public function isGiftPurchase() : Boolean
      {
         return _receiverName != null && _receiverName != "";
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         if(param1 == _SafeStr_8299)
         {
            _SafeStr_8299 = 0;
            setImage(param2,true);
         }
      }
      
      public function imageFailed(param1:int) : void
      {
      }
      
      private function setImage(param1:BitmapData, param2:Boolean) : void
      {
         if(_window == null || param1 == null || disposed)
         {
            return;
         }
         var _loc5_:_SafeCls_6139 = getIconWrapper();
         if(_loc5_ == null)
         {
            return;
         }
         if(_loc5_.bitmap != null)
         {
            _loc5_.bitmap.dispose();
            _loc5_.bitmap = null;
         }
         if(_loc5_.bitmap == null)
         {
            _loc5_.bitmap = new BitmapData(_loc5_.width,_loc5_.height,true,0);
         }
         var _loc3_:int = (_loc5_.width - param1.width) * 0.5;
         var _loc4_:int = (_loc5_.height - param1.height) * 0.5;
         _loc5_.bitmap.draw(param1,new Matrix(1,0,0,1,_loc3_,_loc4_));
         if(param2)
         {
            param1.dispose();
         }
      }
      
      private function showConfirmationDialog(param1:_SafeCls_5979, param2:BitmapData) : void
      {
         if(_catalog == null)
         {
            return;
         }
         if(_window != null)
         {
            _window.dispose();
         }
         _window = _catalog.utils.createWindow("purchase_confirmation",2) as _SafeCls_6138;
         if(_window == null)
         {
            return;
         }
         _window.color = param1 is MintTokenPurchaseOffer || param1 is NftStorePurchaseOffer ? 2763306 : 4296112;
         updateLocalizations(param1);
         var _loc18_:_SafeCls_5986 = _window.findChildByName("purchase_cost_box") as _SafeCls_5986;
         _catalog.utils.showPriceInContainer(_loc18_,param1,_SafeStr_7483);
         addClickListener("buy_button",onBuyButtonClick);
         addClickListener("cancel_button",onClose);
         addClickListener("header_button_close",onClose);
         hideRaffle();
         _window.center();
         if(_catalog.getBoolean("disclaimer.credit_spending.enabled"))
         {
            _window.findChildByName("spending_disclaimer").addEventListener("WME_CLICK",onSpendingDisclaimerClicked);
            _window.findChildByName("spending_disclaimer").addEventListener("WME_DOUBLE_CLICK",onSpendingDisclaimerClicked);
            setDisclaimerAccepted(false);
         }
         else
         {
            _window.findChildByName("disclaimer").dispose();
            setDisclaimerAccepted(true);
         }
         var _loc14_:ITextWindow = _window.findChildByName("product_name") as ITextWindow;
         if(_loc14_ != null)
         {
            var _loc20_:_SafeCls_6043 = _catalog.getProductData(param1.localizationId);
            _loc14_.text = param1.localizationId;
         }
         var _loc4_:ITextWindow = _window.findChildByName("quantity") as ITextWindow;
         if(_loc4_ != null)
         {
            if(_catalog.multiplePurchaseEnabled && _SafeStr_7483 > 1)
            {
               _loc4_.text = "X " + _SafeStr_7483;
            }
            else
            {
               var _loc21_:IItemListWindow = IItemListWindow(_window.findChildByName("properties_itemlist"));
               if(_loc21_ != null)
               {
                  null.removeListItem(_loc4_);
               }
            }
         }
         _window.findChildByName("freeQuantity").visible = false;
         if(_catalog.bundleDiscountEnabled)
         {
            var _loc8_:int = _catalog.utils.getDiscountItemsCount(_SafeStr_7483);
            _window.findChildByName("freeQuantity").visible = 0 > 0;
            _catalog.localization.registerParameter("shop.bonus.items.count","amount",(0).toString());
         }
         var _loc16_:_SafeCls_6062 = _window.findChildByName("nft_image") as _SafeCls_6062;
         var _loc23_:_SafeCls_6025 = _loc16_.widget as _SafeCls_6025;
         if(param1 is NftStorePurchaseOffer)
         {
            var _loc15_:NftStorePurchaseOffer = param1 as NftStorePurchaseOffer;
            var _loc10_:_SafeCls_2006 = _loc15_.productInfo;
            _loc23_.productInfo = new RenderableShopNftItem(null);
            return;
         }
         _loc16_.visible = false;
         _loc23_.clearPreviewer();
         var _loc9_:_SafeCls_6139 = getIconWrapper();
         if(_loc9_ != null)
         {
            var _loc11_:Boolean = false;
            if(_SafeCls_6253.hasProductImage(param1.localizationId))
            {
               var _loc17_:String = _SafeCls_6253.PRODUCT_IMAGES[param1.localizationId];
               var _loc22_:BitmapDataAsset = _assets.getAssetByName(null) as BitmapDataAsset;
               if(_loc22_)
               {
                  setImage(null.content as BitmapData,false);
                  _loc11_ = true;
               }
            }
            if(param1.product || param1 is MintTokenPurchaseOffer)
            {
               var _loc19_:IRoomEngine = _catalog.roomEngine;
               var _loc5_:int = 0;
               var _loc7_:String = "";
               if(param1 is Offer)
               {
                  var _loc3_:_SafeCls_6006 = param1.product;
               }
               if(param2 == null)
               {
                  switch(productType)
                  {
                     case "s":
                        var _loc6_:_SafeCls_6123 = null.getFurnitureImage(0,new Vector3d(90,0,0),64,this,0,null,-1,-1,_SafeStr_3054);
                        break;
                     case "i":
                        _loc6_ = null.getWallItemImage(0,new Vector3d(90,0,0),64,this,0,null);
                        break;
                     case "e":
                        var _loc13_:* = _catalog.getPixelEffectIcon(0);
                        break;
                     case "h":
                        _loc13_ = _catalog.getSubscriptionProductIcon(0);
                        break;
                     case "MINT_TOKEN":
                        _loc13_ = _catalog.getMintTokenProductIcon();
                        break;
                     case "chat_style":
                        _loc13_ = _catalog.freeFlowChat.chatStyleLibrary.getStyle(int(null.extraParam)).selectorPreview.clone();
                        break;
                     case "r":
                        var _loc12_:_SafeCls_5991 = _catalog.avatarRenderManager.createAvatarImage(null,"h",null,this);
                        _loc12_.setDirection("full",3);
                        null.appendAction("wave");
                        null.appendAction("gest","sml");
                        _loc13_ = null.getImage("full",true);
                        null.dispose();
                  }
               }
               else
               {
                  _loc13_ = param2;
               }
               setImage(null,true);
               RentUtils.updateBuyCaption(param1,_window.findChildByName("buy_button") as _SafeCls_5973);
            }
         }
      }
      
      private function showNftConfirmationDialog(param1:_SafeCls_2088) : void
      {
      }
      
      private function onSpendingDisclaimerClicked(param1:WindowMouseEvent) : void
      {
         var _loc2_:_SafeCls_6016 = param1.target as _SafeCls_6016;
         if(_loc2_ != null)
         {
            setDisclaimerAccepted(_loc2_.isSelected);
         }
      }
      
      private function setDisclaimerAccepted(param1:Boolean) : void
      {
         if(_window == null)
         {
            return;
         }
         var _loc2_:_SafeCls_5959 = _window.findChildByName("buy_button");
         if(_loc2_ == null)
         {
            return;
         }
         if(param1)
         {
            _loc2_.enable();
         }
         else
         {
            _loc2_.disable();
         }
      }
      
      private function updateLocalizations(param1:_SafeCls_5979) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc2_:_SafeCls_6043 = _catalog.getProductData(param1.localizationId);
         var _loc3_:String = _loc2_?.name;
         _catalog.windowManager.registerLocalizationParameter("catalog.purchase.confirmation.dialog.costs","offer_name",_loc3_);
      }
      
      private function addClickListener(param1:String, param2:Function) : void
      {
         var _loc3_:_SafeCls_5959 = _window.findChildByName(param1);
         if(_loc3_ != null)
         {
            _loc3_.addEventListener("WME_CLICK",param2);
         }
      }
      
      public function getAvatarFaceBitmap(param1:String) : BitmapData
      {
         if(_catalog == null || _catalog.avatarRenderManager == null)
         {
            return null;
         }
         var _loc2_:BitmapData = null;
         var _loc3_:_SafeCls_5991 = _catalog.avatarRenderManager.createAvatarImage(param1,"h",null,this);
         if(_loc3_ != null)
         {
            _loc2_ = _loc3_.getCroppedImage("head");
            _loc3_.dispose();
         }
         return _loc2_;
      }
      
      public function avatarImageReady(param1:String) : void
      {
         if(_catalog == null || _window == null || Boolean(_window.disposed) || disposed)
         {
            return;
         }
         if(param1 == _catalog.sessionDataManager.figure)
         {
            updateGiftDialogAvatarImage();
         }
         var _loc2_:_SafeCls_5991 = _catalog.avatarRenderManager.createAvatarImage(param1,"h",null,this);
         _loc2_.setDirection("full",3);
         _loc2_.appendAction("wave");
         _loc2_.appendAction("gest","sml");
         var _loc3_:BitmapData = _loc2_.getImage("full",true);
         _loc2_.dispose();
         setImage(_loc3_,true);
      }
      
      private function enableGiftDialogAvatarImage(param1:Boolean) : void
      {
         var _loc2_:_SafeCls_6139 = _window.findChildByName("avatar_image") as _SafeCls_6139;
         if(_loc2_ != null)
         {
            if(param1)
            {
               updateGiftDialogAvatarImage();
            }
            else
            {
               updateUnknownSenderAvatarImage();
            }
         }
         var _loc3_:ITextWindow = _window.findChildByName("message_from") as ITextWindow;
         if(_loc3_ != null)
         {
            _loc3_.visible = param1;
         }
      }
      
      private function updateGiftDialogAvatarImage() : void
      {
         var _loc1_:BitmapData = getAvatarFaceBitmap(_catalog.sessionDataManager.figure);
         if(_loc1_ != null)
         {
            updateAvatarImage(_loc1_);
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
               updateAvatarImage(_loc1_.clone());
            }
         }
      }
      
      private function updateAvatarImage(param1:BitmapData) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc2_:_SafeCls_6139 = _window.findChildByName("avatar_image") as _SafeCls_6139;
         if(_loc2_ == null)
         {
            return;
         }
         _loc2_.bitmap = param1;
         _loc2_.width = param1.width;
         _loc2_.height = param1.height;
      }
      
      private function onShowFaceSelected(param1:_SafeCls_5966) : void
      {
         enableGiftDialogAvatarImage(true);
         updateGiftDialogAvatarImage();
      }
      
      private function onShowFaceUnselected(param1:_SafeCls_5966) : void
      {
         enableGiftDialogAvatarImage(false);
      }
      
      private function isShowPurchaserName() : Boolean
      {
         var _loc1_:_SafeCls_6016 = null;
         if(isModerator())
         {
            if(_window != null)
            {
               _loc1_ = _window.findChildByName("show_face_checkbox") as _SafeCls_6016;
               if(_loc1_ != null)
               {
                  return _loc1_.isSelected;
               }
            }
            return false;
         }
         return true;
      }
      
      private function updateGiftDialogLabels() : void
      {
         var _loc9_:_SafeCls_5959 = null;
         if(_window == null || Boolean(_window.disposed))
         {
            return;
         }
         var _loc3_:Boolean = isDefaultBoxSelected();
         var _loc6_:* = "";
         var _loc7_:String = "";
         var _loc1_:ILocalization = null;
         var _loc2_:ITextWindow = _window.findChildByName("pick_box_title") as ITextWindow;
         if(_loc2_ != null)
         {
            _loc7_ = _loc3_ ? "catalog.gift_wrapping_new.box.default" : "catalog.gift_wrapping_new.box." + _SafeStr_2857[_SafeStr_6692];
            _loc1_ = _localization.getLocalizationRaw(_loc7_);
            _loc6_ = _loc7_;
            if(_loc1_ != null)
            {
               _loc6_ = _loc1_.value;
            }
            _loc2_.text = _loc6_;
         }
         var _loc5_:ITextWindow = _window.findChildByName("pick_box_price_title") as ITextWindow;
         if(_loc5_ != null)
         {
            _loc7_ = _loc3_ ? "catalog.gift_wrapping_new.freeprice" : "catalog.gift_wrapping_new.price";
            _loc1_ = _localization.getLocalizationRaw(_loc7_);
            _loc6_ = _loc7_;
            if(_loc1_ != null)
            {
               _loc6_ = _loc1_.value;
            }
            _loc5_.text = _loc6_;
         }
         var _loc8_:IItemListWindow = _window.findChildByName("price_box_container") as IItemListWindow;
         if(_loc8_ != null)
         {
            _loc9_ = _loc8_.getListItemByName("small_coin");
            if(_loc9_ != null)
            {
               _loc9_.visible = !_loc3_;
               _loc8_.arrangeListItems();
            }
         }
         var _loc4_:ITextWindow = _window.findChildByName("pick_ribbon_title") as ITextWindow;
         if(_loc4_ != null)
         {
            _loc7_ = "catalog.gift_wrapping_new.ribbon." + _SafeStr_6697;
            _loc1_ = _localization.getLocalizationRaw(_loc7_);
            _loc6_ = _loc7_;
            if(_loc1_ != null)
            {
               _loc6_ = _loc1_.value;
            }
            _loc4_.text = _loc6_;
         }
      }
      
      public function showGiftDialog() : void
      {
         var _loc3_:Number = NaN;
         if(_window != null)
         {
            _window.dispose();
         }
         var _loc7_:GiftWrappingConfiguration = _catalog.giftWrappingConfiguration;
         _window = _catalog.utils.createWindow("gift_wrapping") as _SafeCls_6138;
         if(_window == null)
         {
            return;
         }
         _window.center();
         addClickListener("give_gift_button",onGiveGiftButtonClick);
         addClickListener("cancel_link_region",onCancelGift);
         addClickListener("header_button_close",onCancelGift);
         var _loc8_:_SafeCls_5959 = _window.findChildByName("name_input");
         if(_loc8_ != null)
         {
            if(_userName != null)
            {
               setReceiverName(_userName);
            }
            else
            {
               focusNameField();
            }
            updateNameHint();
            _loc8_.addEventListener("WE_CHANGE",onNameInputChange);
            _loc8_.addEventListener("WME_DOWN",onNameInputMouseDown);
            _loc8_.addEventListener("WKE_KEY_UP",onNameInputKeyUp);
            _loc8_.addEventListener("WE_FOCUSED",onNameInputFocus);
            _loc8_.addEventListener("WE_UNFOCUSED",onNameInputUnfocus);
         }
         var _loc9_:IStaticBitmapWrapperWindow = _window.findChildByName("gift_card") as IStaticBitmapWrapperWindow;
         if(_loc9_)
         {
            var _loc4_:String = _catalog.getProperty("catalog.gift_wrapping_new.gift_card");
            if(_loc4_ != "")
            {
               _loc9_.assetUri = "${image.library.url}Giftcards/" + null + ".png";
            }
         }
         var _loc2_:_SafeCls_6016 = _window.findChildByName("show_face_checkbox") as _SafeCls_6016;
         if(_loc2_)
         {
            if(isModerator())
            {
               _loc2_.visible = true;
               _loc2_.select();
               _loc2_.addEventListener("WE_SELECT",onShowFaceSelected);
               _loc2_.addEventListener("WE_UNSELECT",onShowFaceUnselected);
            }
            else
            {
               _loc2_.visible = false;
            }
         }
         var _loc1_:_SafeCls_5959 = _window.findChildByName("show_face_checkbox_title");
         if(_loc1_ != null && !isModerator())
         {
            _loc1_.visible = false;
         }
         updateGiftDialogAvatarImage();
         var _loc5_:_SafeCls_5959 = _window.findChildByName("message_input");
         if(_loc5_ != null)
         {
            updateMessageHint();
            _loc5_.addEventListener("WE_CHANGE",onMessageInputChange);
            _loc5_.addEventListener("WE_FOCUSED",onMessageInputFocus);
            _loc5_.addEventListener("WE_UNFOCUSED",onMessageInputUnfocus);
         }
         var _loc10_:_SafeCls_5959 = _window.findChildByName("message_from");
         if(_loc10_ != null)
         {
            var _loc6_:String = _catalog.sessionDataManager.userName;
            var _loc11_:String = "catalog.gift_wrapping_new.message_from";
            _localization.registerParameter(null,"name",null);
            _loc10_.caption = _localization.getLocalization(null,null);
         }
         addClickListener("ribbon_prev",onPreviousGiftWrap);
         addClickListener("ribbon_next",onNextGiftWrap);
         addClickListener("box_prev",onPreviousGiftBox);
         addClickListener("box_next",onNextGiftBox);
         _localization.registerParameter("catalog.gift_wrapping_new.price","price",_loc7_.price.toString());
         if(_loc7_.defaultStuffTypes.length > 0)
         {
            _loc3_ = Math.floor(Math.random() * _loc7_.defaultStuffTypes.length);
            _SafeStr_8575 = _loc7_.defaultStuffTypes[_loc3_];
         }
         _SafeStr_2867 = _loc7_.stuffTypes;
         _SafeStr_2857 = _SafeStr_2857.concat(_loc7_.boxTypes);
         _SafeStr_2857.push(_SafeStr_8575);
         _SafeStr_2901 = _loc7_.ribbonTypes;
         _SafeStr_8026 = _SafeStr_2867[0];
         _SafeStr_6697 = _SafeStr_2901[0];
         _SafeStr_6692 = _catalog.getInteger("catalog.purchase.gift_wrapping.default_box_index",0);
         if(_SafeStr_6692 < 0 || _SafeStr_6692 > _SafeStr_2857.length - 1)
         {
            _SafeStr_6692 = 0;
         }
         initColorGrid();
         updateColorGrid();
         updatePreview();
      }
      
      private function isModerator() : Boolean
      {
         return _catalog.sessionDataManager.hasSecurity(5);
      }
      
      private function isDefaultBoxSelected() : Boolean
      {
         return _SafeStr_2857[_SafeStr_6692] == _SafeStr_8575;
      }
      
      private function updatePreview() : void
      {
         if(_SafeStr_6697 < 0)
         {
            _SafeStr_6697 = _SafeStr_2901.length - 1;
         }
         if(_SafeStr_6697 > _SafeStr_2901.length - 1)
         {
            _SafeStr_6697 = 0;
         }
         if(_SafeStr_6692 < 0)
         {
            _SafeStr_6692 = _SafeStr_2857.length - 1;
         }
         if(_SafeStr_6692 > _SafeStr_2857.length - 1)
         {
            _SafeStr_6692 = 0;
         }
         var _loc5_:int = int(_SafeStr_2857[_SafeStr_6692]);
         if(isValentinesBox(_loc5_))
         {
            _SafeStr_6697 = 10;
            if(_SafeStr_6697 > _SafeStr_2901.length - 1)
            {
               _SafeStr_6697 = 0;
            }
         }
         var _loc2_:int = _loc5_ * 1000 + _SafeStr_2901[_SafeStr_6697];
         if(_window == null)
         {
            return;
         }
         if(_roomEngine == null)
         {
            return;
         }
         var _loc3_:String = _loc2_.toString();
         var _loc6_:int = _SafeStr_8026;
         var _loc1_:Boolean = isDefaultBoxSelected();
         if(_loc1_)
         {
            enableBoxColorAndRibbonSelectors(false);
            _loc6_ = _SafeStr_8575;
            _loc3_ = "";
         }
         else if(isValentinesBox(_loc5_))
         {
            enableBoxColorAndRibbonSelectors(false);
         }
         else
         {
            enableBoxColorAndRibbonSelectors(true);
            if(_loc5_ >= 3 && _loc5_ <= 6)
            {
               enableBoxColorSelectors(false);
            }
         }
         var _loc4_:_SafeCls_6123 = _roomEngine.getFurnitureImage(_loc6_,new Vector3d(180),64,this,0,_loc3_);
         if(_loc4_ == null)
         {
            return;
         }
         _SafeStr_8299 = _loc4_.id;
         setImage(_loc4_.data,true);
         showSuggestions(false);
         updateGiftDialogLabels();
      }
      
      private function initColorGrid() : void
      {
         var _loc3_:_SafeCls_5982 = null;
         var _loc2_:_SafeCls_5986 = null;
         if(_window == null)
         {
            return;
         }
         var _loc1_:IItemGridWindow = _window.findChildByName("color_grid") as IItemGridWindow;
         _loc1_.destroyGridItems();
         var _loc5_:_SafeCls_5986 = _catalog.utils.createWindow("gift_palette_item") as _SafeCls_5986;
         for each(var _loc4_ in _SafeStr_2867)
         {
            _loc3_ = _catalog.getFurnitureData(_loc4_,"s");
            _loc2_ = _loc5_.clone() as _SafeCls_5986;
            if(!(!_loc3_ || !_loc2_))
            {
               _loc2_.addEventListener("WME_CLICK",onColorItemClick);
               _loc2_.findChildByName("color").color = _loc3_.colours[0];
               _loc2_.id = _loc4_;
               _loc1_.addGridItem(_loc2_);
            }
         }
      }
      
      private function giveGift() : void
      {
         var _loc3_:_SafeCls_5959 = _window.findChildByName("name_input");
         if(_loc3_ == null)
         {
            return;
         }
         var _loc4_:String = _loc3_.caption;
         var _loc1_:_SafeCls_5959 = _window.findChildByName("message_input");
         var _loc8_:String = _loc1_?.caption;
         var _loc9_:Boolean = isDefaultBoxSelected();
         var _loc7_:int = _loc9_ ? _SafeStr_8575 : _SafeStr_8026;
         var _loc5_:int = int(_loc9_ ? 0 : _SafeStr_2857[_SafeStr_6692]);
         var _loc6_:int = int(_loc9_ ? 0 : _SafeStr_2901[_SafeStr_6697]);
         var _loc2_:Boolean = isShowPurchaserName();
         _catalog.purchaseProductAsGift(_SafeStr_2521,_offerId,_SafeStr_7690,_loc4_,_loc8_,_loc7_,_loc5_,_loc6_,_loc2_);
      }
      
      private function safeDisable(param1:String) : void
      {
         var _loc2_:_SafeCls_5959 = _window.findChildByName(param1);
         if(_loc2_ != null)
         {
            _loc2_.disable();
         }
      }
      
      private function safeEnable(param1:String) : void
      {
         var _loc2_:_SafeCls_5959 = _window.findChildByName(param1);
         if(_loc2_ != null)
         {
            _loc2_.enable();
         }
      }
      
      private function onBuyButtonClick(param1:_SafeCls_5966) : void
      {
         var _loc2_:_SafeCls_6075 = null;
         safeDisable("buy_button");
         safeDisable("cancel_button");
         safeDisable("publish_check");
         if(_SafeStr_2550 == "GAME_TOKEN")
         {
            _catalog.purchaseGameTokensOffer(_SafeStr_7690);
         }
         else if(_SafeStr_2550 == "MINT_TOKEN")
         {
            _catalog.purchaseMintTokens(_offerId,_SafeStr_7690);
         }
         else if(_SafeStr_2550 == "n")
         {
            _catalog.purchaseNftOffer(_SafeStr_9755,_SafeStr_7690);
         }
         else
         {
            _catalog.purchaseProduct(_SafeStr_2521,_offerId,_SafeStr_7690,_SafeStr_7483);
            _loc2_ = _catalog.currentPage;
            if(_loc2_ != null)
            {
               _loc2_.dispatchWidgetEvent(new CatalogWidgetEvent("PURCHASE"));
            }
         }
      }
      
      private function onGiftButtonClick(param1:_SafeCls_5966) : void
      {
         showGiftDialog();
         HabboTracking.getInstance().trackEventLog("Catalog","clickConfirm","client.buy_as_gift.clicked");
      }
      
      private function onClose(param1:_SafeCls_5966) : void
      {
         _catalog.resetPlacedOfferData();
         dispose();
      }
      
      private function onGiveGiftButtonClick(param1:_SafeCls_5966) : void
      {
         giveGift();
         enableGiftButton(false);
         _catalog.giftReceiver = null;
         _catalog.resetPlacedOfferData();
      }
      
      private function onCancelGift(param1:_SafeCls_5966) : void
      {
         _catalog.resetPlacedOfferData();
         dispose();
      }
      
      private function onPreviousGiftWrap(param1:_SafeCls_5966) : void
      {
         _SafeStr_6697 = _SafeStr_6697 - 1;
         updatePreview();
      }
      
      private function onNextGiftWrap(param1:_SafeCls_5966) : void
      {
         _SafeStr_6697 = _SafeStr_6697 + 1;
         updatePreview();
      }
      
      private function onPreviousGiftBox(param1:_SafeCls_5966) : void
      {
         _SafeStr_6692 = _SafeStr_6692 - 1;
         updatePreview();
      }
      
      private function onNextGiftBox(param1:_SafeCls_5966) : void
      {
         _SafeStr_6692 = _SafeStr_6692 + 1;
         updatePreview();
      }
      
      private function onNameInputChange(param1:_SafeCls_5966) : void
      {
         var _loc2_:_SafeCls_5959 = param1.target;
         if(_loc2_ == null)
         {
            return;
         }
         updateNameHint();
         if(_receiverName == _loc2_.caption)
         {
            return;
         }
         var _loc3_:String = _loc2_.caption.toLowerCase();
         var _loc5_:Array = [];
         for each(var _loc4_ in _SafeStr_3559)
         {
            if(_loc4_.toLowerCase().search(_loc3_) != -1)
            {
               _loc5_.push(_loc4_);
            }
            if(_loc5_.length >= 10)
            {
               break;
            }
         }
         _receiverName = _loc2_.caption;
         updateSuggestions(_loc5_);
      }
      
      private function onNameInputMouseDown(param1:_SafeCls_5966) : void
      {
         var _loc2_:_SafeCls_5959 = param1.target;
         if(_loc2_ == null)
         {
            return;
         }
         showSuggestions(false);
      }
      
      private function onNameInputKeyUp(param1:_SafeCls_5966) : void
      {
         var _loc4_:WindowKeyboardEvent = param1 as WindowKeyboardEvent;
         var _loc2_:_SafeCls_5959 = param1.target;
         switch(_loc4_.keyCode)
         {
            case 38:
               highlightSuggestion(_highlightIndex - 1);
               break;
            case 40:
               highlightSuggestion(_highlightIndex + 1);
               if(_loc2_ != null)
               {
                  if(_loc2_.caption.length == 0)
                  {
                     if(_SafeStr_6836 == null || !_SafeStr_6836.visible)
                     {
                        var _loc3_:Boolean = showAllFriendSuggestions();
                     }
                  }
               }
               break;
            case 13:
               selectHighlighted();
               break;
            case 9:
               focusMessageField();
         }
      }
      
      private function showAllFriendSuggestions() : Boolean
      {
         var _loc2_:Array = null;
         if(_SafeStr_3559 != null && _SafeStr_3559.length > 0)
         {
            _loc2_ = [];
            for each(var _loc1_ in _SafeStr_3559)
            {
               _loc2_.push(_loc1_);
               if(_loc2_.length >= 10)
               {
                  break;
               }
            }
            updateSuggestions(_loc2_);
            showSuggestions(true);
            return true;
         }
         return false;
      }
      
      private function focusNameField() : void
      {
         if(_window == null)
         {
            return;
         }
         var _loc1_:ITextFieldWindow = _window.findChildByName("name_input") as ITextFieldWindow;
         if(_loc1_ == null)
         {
            return;
         }
         _loc1_.visible = true;
         _loc1_.focus();
      }
      
      private function focusMessageField() : void
      {
         if(_window == null)
         {
            return;
         }
         var _loc1_:ITextFieldWindow = _window.findChildByName("message_input") as ITextFieldWindow;
         if(_loc1_ == null)
         {
            return;
         }
         _loc1_.visible = true;
         _loc1_.focus();
      }
      
      private function selectHighlighted() : void
      {
         if(_SafeStr_6836 == null || !_SafeStr_6836.visible)
         {
            return;
         }
         var _loc3_:IItemListWindow = _SafeStr_6836.findChildByName("suggestion_list") as IItemListWindow;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc1_:_SafeCls_5986 = _loc3_.getListItemAt(_highlightIndex) as _SafeCls_5986;
         if(_loc1_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_5959 = _loc1_.findChildByName("name_text");
         if(_loc2_ == null)
         {
            return;
         }
         setReceiverName(_loc2_.caption);
         showSuggestions(false);
      }
      
      private function showSuggestions(param1:Boolean) : void
      {
         if(_SafeStr_6836 == null)
         {
            return;
         }
         _SafeStr_6836.visible = param1;
         if(!param1)
         {
            showMessageInput(true);
         }
      }
      
      private function showMessageInput(param1:Boolean) : void
      {
         var _loc2_:_SafeCls_5959 = _window.findChildByName("message_input");
         if(_loc2_ != null)
         {
            _loc2_.visible = param1;
         }
      }
      
      private function onMessageInputChange(param1:_SafeCls_5966) : void
      {
         var _loc2_:_SafeCls_5959 = param1.target;
         if(_loc2_ == null)
         {
            return;
         }
         updateMessageHint();
      }
      
      private function onNameInputFocus(param1:_SafeCls_5966) : void
      {
         var _loc2_:_SafeCls_5959 = param1.target;
         if(_loc2_ == null)
         {
            return;
         }
         updateNameHint();
      }
      
      private function onNameInputUnfocus(param1:_SafeCls_5966) : void
      {
         var _loc2_:_SafeCls_5959 = param1.target;
         if(_loc2_ == null)
         {
            return;
         }
         updateNameHint();
      }
      
      private function onMessageInputFocus(param1:_SafeCls_5966) : void
      {
         updateMessageHint();
         showSuggestions(false);
      }
      
      private function onMessageInputUnfocus(param1:_SafeCls_5966) : void
      {
         updateMessageHint();
      }
      
      private function updateNameHint() : void
      {
         if(_window == null)
         {
            return;
         }
         var _loc1_:_SafeCls_5959 = _window.findChildByName("name_input");
         if(_loc1_ == null)
         {
            return;
         }
         var _loc2_:String = _loc1_.caption;
         if(_loc2_ == null || _loc2_.length == 0)
         {
            enableHint(true,"name_input_hint","catalog.gift_wrapping_new.name_hint");
         }
         else
         {
            enableHint(false,"name_input_hint","catalog.gift_wrapping_new.name_hint");
         }
      }
      
      private function updateMessageHint() : void
      {
         if(_window == null)
         {
            return;
         }
         var _loc1_:_SafeCls_5959 = _window.findChildByName("message_input");
         if(_loc1_ == null)
         {
            return;
         }
         var _loc2_:String = _loc1_.caption;
         if(_loc2_ == null || _loc2_.length == 0)
         {
            enableHint(true,"message_input_hint","catalog.gift_wrapping_new.message_hint");
         }
         else
         {
            enableHint(false,"message_input_hint","catalog.gift_wrapping_new.message_hint");
         }
      }
      
      private function enableHint(param1:Boolean, param2:String, param3:String) : void
      {
         var _loc4_:ITextWindow = _window.findChildByName(param2) as ITextWindow;
         if(_loc4_ != null)
         {
            _loc4_.text = _localization.getLocalization(param3);
            _loc4_.visible = param1;
         }
      }
      
      private function enableRibbonSelectors(param1:Boolean) : void
      {
         if(_window == null)
         {
            return;
         }
         var _loc2_:_SafeCls_5959 = _window.findChildByName("ribbon_prev");
         enableWindow(_loc2_,param1);
         var _loc3_:_SafeCls_5959 = _window.findChildByName("ribbon_next");
         enableWindow(_loc3_,param1);
         var _loc4_:_SafeCls_5959 = _window.findChildByName("pick_ribbon_title");
         enableWindow(_loc4_,param1);
      }
      
      private function enableBoxColorAndRibbonSelectors(param1:Boolean) : void
      {
         enableBoxColorSelectors(param1);
         enableRibbonSelectors(param1);
      }
      
      private function enableBoxColorSelectors(param1:Boolean) : void
      {
         if(_window == null)
         {
            return;
         }
         var _loc3_:_SafeCls_5959 = _window.findChildByName("box_color_title");
         enableWindow(_loc3_,param1);
         var _loc2_:_SafeCls_5986 = _window.findChildByName("color_picker_container") as _SafeCls_5986;
         if(_loc2_ != null)
         {
            enableWindow(_loc2_,param1);
         }
      }
      
      private function enableWindow(param1:_SafeCls_5959, param2:Boolean) : void
      {
         enableElement(param1,param2);
         if(param1 is IIterable)
         {
            var _loc3_:IIterator = IIterable(param1).iterator;
            var _loc4_:int = int(null.length);
            if(_loc4_ > 0)
            {
               var _loc5_:int = 0;
            }
         }
      }
      
      private function enableElement(param1:_SafeCls_5959, param2:Boolean) : void
      {
         if(param2)
         {
            param1.blend = 1;
            param1.enable();
         }
         else
         {
            param1.blend = 0.5;
            param1.disable();
         }
      }
      
      private function updateSuggestions(param1:Array) : void
      {
         var _loc5_:_SafeCls_5986 = null;
         var _loc7_:ITextWindow = null;
         var _loc2_:int = 0;
         var _loc8_:int = 0;
         var _loc10_:TextFormat = null;
         var _loc3_:int = 0;
         if(_SafeStr_6836 == null)
         {
            _SafeStr_6836 = _window.findChildByName("suggestion_container") as _SafeCls_5986;
         }
         if(_SafeStr_7611 == null)
         {
            _SafeStr_7611 = _catalog.utils.createWindow("suggestion_list_item_new") as _SafeCls_5986;
         }
         if(_SafeStr_6836 == null || _SafeStr_7611 == null)
         {
            return;
         }
         var _loc9_:IItemListWindow = _SafeStr_6836.findChildByName("suggestion_list") as IItemListWindow;
         if(_loc9_ == null)
         {
            return;
         }
         _loc9_.removeListItems();
         if(param1.length == 0)
         {
            showSuggestions(false);
            return;
         }
         showSuggestions(true);
         var _loc6_:int = 0;
         for each(var _loc4_ in param1)
         {
            _loc5_ = _SafeStr_7611.clone() as _SafeCls_5986;
            if(_loc5_ != null)
            {
               _loc5_.addEventListener("WME_CLICK",onSuggestionsClick);
               _loc5_.addEventListener("WME_OVER",onSuggestionsMouseOver);
               _loc7_ = _loc5_.findChildByName("name_text") as ITextWindow;
               if(_loc7_ != null)
               {
                  _loc7_.text = _loc4_;
                  if(_receiverName != null)
                  {
                     _loc2_ = _receiverName.length;
                     if(_loc2_ > 0)
                     {
                        _loc8_ = int(_loc4_.toLowerCase().search(_receiverName.toLowerCase()));
                        if(_loc8_ != -1)
                        {
                           _loc10_ = _loc7_.getTextFormat();
                           _loc10_.bold = true;
                           _loc3_ = _loc8_ + _loc2_;
                           if(_loc3_ > _loc4_.length)
                           {
                              _loc3_ = _loc4_.length;
                           }
                           _loc7_.setTextFormat(_loc10_,_loc8_,_loc3_);
                        }
                     }
                  }
                  _loc9_.addListItem(_loc5_);
               }
               _loc5_.color = getColor(_loc6_);
               _loc6_++;
            }
         }
         showMessageInput(param1.length < 2);
         highlightSuggestion(0);
      }
      
      private function onSuggestionsClick(param1:_SafeCls_5966) : void
      {
         var _loc2_:_SafeCls_5986 = param1.target as _SafeCls_5986;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:ITextWindow = _loc2_.findChildByName("name_text") as ITextWindow;
         if(_loc3_ == null)
         {
            return;
         }
         setReceiverName(_loc3_.text);
         showSuggestions(false);
      }
      
      private function onSuggestionsMouseOver(param1:_SafeCls_5966) : void
      {
         var _loc2_:_SafeCls_5986 = param1.target as _SafeCls_5986;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:IItemListWindow = _SafeStr_6836.findChildByName("suggestion_list") as IItemListWindow;
         if(_loc3_ == null)
         {
            return;
         }
         highlightSuggestion(_loc3_.getListItemIndex(_loc2_));
      }
      
      private function highlightSuggestion(param1:int) : void
      {
         var _loc2_:_SafeCls_5986 = null;
         if(_SafeStr_6836 == null)
         {
            return;
         }
         var _loc3_:IItemListWindow = _SafeStr_6836.findChildByName("suggestion_list") as IItemListWindow;
         if(_loc3_ == null)
         {
            return;
         }
         _loc2_ = _loc3_.getListItemAt(_highlightIndex) as _SafeCls_5986;
         if(_loc2_ != null)
         {
            _loc2_.color = getColor(_highlightIndex);
         }
         _highlightIndex = param1;
         if(_highlightIndex < 0)
         {
            _highlightIndex = _loc3_.numListItems - 1;
         }
         if(_highlightIndex >= _loc3_.numListItems)
         {
            _highlightIndex = 0;
         }
         _loc2_ = _loc3_.getListItemAt(_highlightIndex) as _SafeCls_5986;
         if(_loc2_ != null)
         {
            _loc2_.color = 4291613146;
         }
      }
      
      private function getColor(param1:int) : uint
      {
         return param1 % 2 == 0 ? 4293848814 : 4294967295;
      }
      
      private function setReceiverName(param1:String) : void
      {
         if(_window == null)
         {
            return;
         }
         var _loc2_:_SafeCls_5959 = _window.findChildByName("name_input");
         if(_loc2_ == null)
         {
            return;
         }
         _loc2_.caption = param1;
         updateNameHint();
         focusMessageField();
      }
      
      private function onColorItemClick(param1:_SafeCls_5966) : void
      {
         _SafeStr_8026 = param1.target.id;
         updateColorGrid();
         updatePreview();
      }
      
      private function updateColorGrid() : void
      {
         var _loc1_:_SafeCls_5986 = null;
         var _loc2_:_SafeCls_5959 = null;
         var _loc4_:int = 0;
         if(_window == null)
         {
            return;
         }
         var _loc3_:IItemGridWindow = _window.findChildByName("color_grid") as IItemGridWindow;
         if(_loc3_ == null)
         {
            return;
         }
         _loc4_ = 0;
         while(_loc4_ < _loc3_.numGridItems)
         {
            _loc1_ = _loc3_.getGridItemAt(_loc4_) as _SafeCls_5986;
            if(_loc1_ != null)
            {
               _loc2_ = _loc1_.findChildByName("selection");
               if(_loc2_ != null)
               {
                  _loc2_.visible = _loc1_.id == _SafeStr_8026;
               }
            }
            _loc4_++;
         }
      }
      
      public function receiverNotFound() : void
      {
         if(disposed)
         {
            return;
         }
         enableGiftButton(true);
         if(!_catalog || !_catalog.windowManager)
         {
            return;
         }
         _catalog.windowManager.alert("${catalog.gift_wrapping.receiver_not_found.title}","${catalog.gift_wrapping.receiver_not_found.info}",0,alertHandler);
      }
      
      private function alertHandler(param1:_SafeCls_5964, param2:_SafeCls_5966) : void
      {
         param1.dispose();
         enableGiftButton(true);
      }
      
      private function enableGiftButton(param1:Boolean) : void
      {
         if(_window == null)
         {
            return;
         }
         var _loc2_:_SafeCls_5973 = _window.findChildByName("give_gift_button") as _SafeCls_5973;
         if(_loc2_ != null)
         {
            param1 ? _loc2_.enable() : Boolean(_loc2_.disable());
         }
      }
      
      public function notEnoughCredits() : void
      {
         if(disposed)
         {
            return;
         }
         if(_window == null)
         {
            return;
         }
         enableGiftButton(true);
         safeEnable("header_button_close");
         var _loc1_:_SafeCls_6016 = _window.findChildByName("use_free_checkbox") as _SafeCls_6016;
         if(_loc1_ != null)
         {
            _loc1_.select();
         }
      }
      
      public function ltdRaffleStarted() : void
      {
         var _loc1_:_SafeCls_5959 = _window.findChildByName("raffle_container");
         if(_loc1_ != null)
         {
            _loc1_.visible = true;
         }
         _SafeStr_7661 = 1;
         updateDots();
         _SafeStr_6958 = new Timer(150);
         _SafeStr_6958.addEventListener("timer",onRaffleTimerTick);
         _SafeStr_6958.start();
      }
      
      public function ltdRaffleEnded() : void
      {
         var _loc1_:_SafeCls_5959 = null;
         if(!_disposed)
         {
            _loc1_ = _window.findChildByName("raffle_container");
            if(_loc1_ != null)
            {
               _loc1_.visible = false;
            }
            if(_SafeStr_6958 != null && _SafeStr_6958.running)
            {
               _SafeStr_6958.stop();
            }
            _SafeStr_6958 = null;
         }
      }
      
      private function onRaffleTimerTick(param1:TimerEvent) : void
      {
         _SafeStr_7661 += 1;
         if(_SafeStr_7661 > 14)
         {
            _SafeStr_7661 = 1;
         }
         updateDots();
      }
      
      private function updateDots() : void
      {
         var _loc1_:int = 0;
         var _loc2_:ITextWindow = _window.findChildByName("raffle_text") as ITextWindow;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:String = _localization.getLocalization("catalog.purchase.confirmation.dialog.raffling");
         _loc1_ = 0;
         while(_loc1_ < _SafeStr_7661)
         {
            _loc3_ += ".";
            _loc1_ += 1;
         }
         _loc2_.text = _loc3_;
      }
      
      public function turnIntoGifting() : void
      {
         var _loc1_:_SafeCls_5959 = _window.findChildByName("buy_button");
         _loc1_.removeEventListener("WME_CLICK",onBuyButtonClick);
         _loc1_.addEventListener("WME_CLICK",onGiftButtonClick);
         _loc1_.caption = "${catalog.purchase_confirmation.gift}";
         _window.caption = "${catalog.purchase_confirmation.gift.title}";
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_2006 = "_-Vx"
 * @identifier _SafeCls_2088 = "_-N1t"
 * @identifier _SafeCls_4502 = "_-MO"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5964 = "_-H1p"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5979 = "_-s1F"
 * @identifier _SafeCls_5982 = "_-111"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5991 = "_-Ag"
 * @identifier _SafeCls_5993 = "_-y1q"
 * @identifier _SafeCls_6006 = "_-Gs"
 * @identifier _SafeCls_6016 = "_-U1v"
 * @identifier _SafeCls_6025 = "_-32z"
 * @identifier _SafeCls_6043 = "_-iC"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6075 = "_-K1x"
 * @identifier _SafeCls_6123 = "_-d1X"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6253 = "_-Z1C"
 * @identifier _SafeStr_2521 = "_-72p"
 * @identifier _SafeStr_2550 = "_-V1U"
 * @identifier _SafeStr_2857 = "_-M13"
 * @identifier _SafeStr_2867 = "_-DB"
 * @identifier _SafeStr_2901 = "_-ed"
 * @identifier _SafeStr_3054 = "_-l1z"
 * @identifier _SafeStr_3559 = "_-sa"
 * @identifier _SafeStr_6677 = "_-7v"
 * @identifier _SafeStr_6692 = "_-61H"
 * @identifier _SafeStr_6697 = "_-v1q"
 * @identifier _SafeStr_6836 = "_-H2V"
 * @identifier _SafeStr_6958 = "_-eM"
 * @identifier _SafeStr_7483 = "_-A17"
 * @identifier _SafeStr_7611 = "_-EQ"
 * @identifier _SafeStr_7661 = "_-11J"
 * @identifier _SafeStr_7690 = "_-E1d"
 * @identifier _SafeStr_8026 = "_-C11"
 * @identifier _SafeStr_8299 = "_-O18"
 * @identifier _SafeStr_8575 = "_-N2h"
 * @identifier _SafeStr_9755 = "_-8v"
 * @identifier _SafeStr_10093 = "_-Uc"
 */
