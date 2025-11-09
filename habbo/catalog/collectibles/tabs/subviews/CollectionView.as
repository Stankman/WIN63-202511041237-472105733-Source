package com.sulake.habbo.catalog.collectibles.tabs.subviews
{
   import _SafePkg_309._SafeCls_1079;
   import _SafePkg_309._SafeCls_1022;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6057;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.catalog.collectibles.IRenderableCollectibleItem;
   import com.sulake.habbo.catalog.collectibles.renderer.collections.CollectibleItemRenderer;
   import com.sulake.habbo.catalog.collectibles.renderer.collections._SafeCls_6504;
   import com.sulake.habbo.catalog.collectibles.renderer.model.CollectionItemWrapper;
   import com.sulake.habbo.catalog.collectibles.tabs.CollectionsTab;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_2014;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_2120;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.utils.FriendlyTime;
   
   public class CollectionView implements _SafeCls_47
   {
      
      private static var PREVIEW_STATUS_NONE:int = 0;
      
      private static var PREVIEW_STATUS_BONUS:int = 1;
      
      private static var PREVIEW_STATUS_REWARD:int = 2;
      
      private static var PREVIEW_STATUS_COLLECTION:int = 3;
      
      private static var PREVIEW_STATUS_ITEM:int = 4;
      
      private static var PROGRESS_BAR_UPDATE_THRESHOLD:int = 1000;
      
      private var _SafeStr_2472:Boolean;
      
      private var _SafeStr_6778:CollectionsTab;
      
      private var _container:_SafeCls_5986;
      
      private var _SafeStr_6659:_SafeCls_2014;
      
      private var _previewStatus:int;
      
      private var _SafeStr_8484:Number;
      
      private var _gridItems:Vector.<CollectibleItemRenderer>;
      
      private var _SafeStr_6660:CollectibleItemRenderer;
      
      private var _SafeStr_8230:CollectibleProductPreviewer;
      
      public function CollectionView(param1:CollectionsTab, param2:_SafeCls_5986, param3:_SafeCls_2014)
      {
         super();
         _SafeStr_6778 = param1;
         _container = param2;
         _SafeStr_6659 = param3;
         _gridItems = new Vector.<CollectibleItemRenderer>();
         _previewStatus = PREVIEW_STATUS_NONE;
         _SafeStr_8230 = new CollectibleProductPreviewer(productPreviewBitmap,badgeImageWidget,petImageWidget,unknownImageWindow,avatarImageWidget,placeholderImage,effectImageWidget,param1.controller.avatarRenderManager);
         initHeader();
         initCollectionPreview();
         populateGridItems();
         productNameContainer.addEventListener("WME_OVER",onProductNameHover);
         productNameContainer.addEventListener("WME_OUT",onProductNameUnhover);
         claimButton.addEventListener("WME_CLICK",onClickClaim);
      }
      
      private function initHeader() : void
      {
         titleText.caption = localization.getLocalization("collectibles.set." + _SafeStr_6659.collectionId,_SafeStr_6659.collectionName);
         var _loc1_:int = _SafeStr_6659.collectedItemCount;
         var _loc2_:int = _SafeStr_6659.totalItemCount;
         progressText.caption = _loc1_ + "/" + _loc2_;
         var _loc3_:uint = _SafeCls_6504.getColor(_loc1_,_loc2_);
         progressColorContainer.color = _loc3_;
      }
      
      private function initCollectionPreview() : void
      {
         var _loc2_:_SafeCls_2120 = initRewardClaim();
         var _loc1_:* = _SafeStr_6659.collectedItemCount == _SafeStr_6659.totalItemCount;
         collectionProgressContainer.visible = true;
         collectionProgressScoreText.caption = localization.getLocalizationWithParams("collectibles.preview.score","","progress","<font color=\"#00FF12\">" + _SafeStr_6659.collectionScore + "</font>","goal",_SafeStr_6659.collectionTotalScore + "");
         collectionProgressRewardText.caption = localization.getLocalizationWithParams(_loc1_ ? "collectibles.preview.reward_collected" : "collectibles.preview.reward","","amount","<font color=\"#FFC800\">" + _SafeStr_6659.collectionBoostScore + "</font>");
         productNameContainer.visible = false;
         productProgressContainer.visible = false;
         setProductInfoVisible(false);
         if(_loc2_ == null)
         {
            _SafeStr_8230.setPlaceholder();
         }
         else
         {
            _SafeStr_6778.controller.previewImage(new CollectionItemWrapper(_loc2_),_SafeStr_8230);
         }
      }
      
      private function initRewardClaim() : _SafeCls_2120
      {
         var _loc5_:Boolean = nftCollection.hasRewardItem;
         var _loc4_:Boolean = nftCollection.hasBonusItem;
         var _loc3_:Boolean = nftCollection.rewardClaimed;
         var _loc2_:Boolean = nftCollection.canClaimReward;
         var _loc1_:Boolean = nftCollection.bonusClaimed;
         var _loc6_:Boolean = nftCollection.canClaimBonus;
         if(_loc6_)
         {
            initRewardItem(_SafeStr_6659.bonusItem,true,true);
            return _SafeStr_6659.bonusItem;
         }
         if(_loc2_)
         {
            initRewardItem(_SafeStr_6659.rewardItem,true,false);
            return _SafeStr_6659.rewardItem;
         }
         if(_loc4_ && !_loc1_)
         {
            initRewardItem(_SafeStr_6659.bonusItem,_loc6_,true);
            return _SafeStr_6659.bonusItem;
         }
         if(_loc5_ && !_loc3_)
         {
            initRewardItem(_SafeStr_6659.rewardItem,_loc2_,false);
            return _SafeStr_6659.rewardItem;
         }
         _previewStatus = PREVIEW_STATUS_COLLECTION;
         completionContainer.visible = false;
         return null;
      }
      
      private function initRewardItem(param1:_SafeCls_2120, param2:Boolean, param3:Boolean) : void
      {
         _previewStatus = param3 ? PREVIEW_STATUS_BONUS : PREVIEW_STATUS_REWARD;
         completionContainer.visible = true;
         completionRewardNameText.caption = _SafeStr_6778.controller.getProductName(new CollectionItemWrapper(param1));
         completionProgressBar.visible = param3;
         completionHeaderContainer.height = param3 ? 60 : 38;
         if(param3)
         {
            updateBonusProgressBar();
         }
         var _loc4_:int = param3 ? nftCollection.claimingBonusStatus : nftCollection.claimingRewardStatus;
         if(_loc4_ == _SafeCls_2014._SafeStr_2339)
         {
            claimButton.enable();
         }
         else
         {
            claimButton.disable();
         }
         claimButton.visible = param2;
      }
      
      private function onClickClaim(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_6778.activeWallet == null)
         {
            return;
         }
         if(_previewStatus == PREVIEW_STATUS_BONUS)
         {
            _SafeStr_6659.claimBonusAwaiting();
            _SafeStr_6778.controller.send(new _SafeCls_1022(nftCollection.collectionId,_SafeStr_6778.activeWallet));
            _SafeStr_6778.sendClaimWaitNotification();
         }
         else
         {
            if(_previewStatus != PREVIEW_STATUS_REWARD)
            {
               return;
            }
            _SafeStr_6659.claimRewardAwaiting();
            _SafeStr_6778.controller.send(new _SafeCls_1079(nftCollection.collectionId,_SafeStr_6778.activeWallet));
            _SafeStr_6778.sendClaimWaitNotification();
         }
         claimButton.disable();
      }
      
      public function claimingFinished(param1:Boolean, param2:Boolean) : void
      {
         if(_previewStatus == PREVIEW_STATUS_REWARD || _previewStatus == PREVIEW_STATUS_BONUS)
         {
            initCollectionPreview();
         }
      }
      
      public function updateBonusProgressBar(param1:Boolean = true, param2:uint = 0) : void
      {
         var _loc4_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc6_:Number = NaN;
         _SafeStr_8484 += param2;
         if(_previewStatus != PREVIEW_STATUS_BONUS)
         {
            return;
         }
         var _loc8_:Boolean = param1 || _SafeStr_8484 >= PROGRESS_BAR_UPDATE_THRESHOLD;
         if(!_loc8_)
         {
            return;
         }
         _SafeStr_8484 = 0;
         if(_SafeStr_6659.isBonusSnapshotPassed())
         {
            completionProgressBarTop.width = 0;
            completionProgressBarBottom.width = 0;
            completionProgressBarText.caption = localization.getLocalization("shop.minting.time_ended");
            return;
         }
         var _loc5_:Number = _SafeStr_6659.releasedTime;
         var _loc7_:Number = _SafeStr_6659.snapshotTime;
         if(_loc5_ > 0 && _loc7_ > 0)
         {
            _loc4_ = new Date().time;
            _loc9_ = Math.max(0,_loc7_ - _loc4_);
            _loc3_ = _loc7_ - _loc5_;
            _loc6_ = Math.min(1,Math.max(0,_loc9_ / _loc3_));
            var _loc10_:int = int(completionProgressBarPadded.width);
            var _loc11_:int = _loc10_ * _loc6_;
            completionProgressBarTop.width = 0;
            completionProgressBarBottom.width = 0;
            var _loc12_:String = FriendlyTime.getFriendlyTime(localization,_loc9_ / 1000);
            completionProgressBarText.caption = localization.getLocalizationWithParams("shop.minting.time_left","") + ": " + null;
         }
      }
      
      private function initMintedItemPreview(param1:_SafeCls_2120) : void
      {
         _previewStatus = PREVIEW_STATUS_ITEM;
         completionContainer.visible = false;
         collectionProgressContainer.visible = false;
         _SafeStr_8230.clearPreviewer();
         var _loc2_:IRenderableCollectibleItem = new CollectionItemWrapper(param1);
         _SafeStr_6778.controller.previewImage(_loc2_,_SafeStr_8230);
         productNameContainer.visible = true;
         productNameText.caption = _SafeStr_6778.controller.getProductName(_loc2_);
         productProgressContainer.visible = true;
         productProgressScoreText.caption = localization.getLocalizationWithParams(param1.amount > 0 ? "collectibles.preview.product.complete" : "collectibles.preview.product.incomplete","","amount","<font color=\"#FFC800\">" + param1.score + "</font>");
         initInfoEntries(param1);
      }
      
      private function initInfoEntries(param1:_SafeCls_2120) : void
      {
         clearInfoEntries();
         var _loc3_:String = localization.getLocalization("collectibles.item.type");
         var _loc6_:String = localization.getLocalization("collectibles.item.rarity");
         var _loc7_:String = localization.getLocalization("collectibles.item.xp");
         var _loc5_:String = _SafeStr_6778.controller.getProductType(new CollectionItemWrapper(param1));
         var _loc2_:String = param1.rarity;
         var _loc4_:String = String(param1.score);
         addInfoEntry(_loc3_,_loc5_);
         addInfoEntry(_loc6_,_loc2_);
         addInfoEntry(_loc7_,_loc4_);
      }
      
      private function addInfoEntry(param1:String, param2:String) : void
      {
         var _loc3_:_SafeCls_5986 = _SafeStr_6778.productInfoEntryTemplate.clone() as _SafeCls_5986;
         _loc3_.findChildByName("product_info_key").caption = param1;
         _loc3_.findChildByName("product_info_value").caption = param2;
         productInfoList.addListItem(_loc3_);
      }
      
      private function clearInfoEntries() : void
      {
         productInfoList.removeListItems();
      }
      
      private function setProductInfoVisible(param1:Boolean) : void
      {
         productInfoContainer.visible = param1;
      }
      
      private function onProductNameUnhover(param1:WindowMouseEvent) : void
      {
         setProductInfoVisible(false);
      }
      
      private function onProductNameHover(param1:WindowMouseEvent) : void
      {
         setProductInfoVisible(true);
      }
      
      public function populateGridItems() : void
      {
         var _loc4_:_SafeCls_5986 = null;
         var _loc3_:CollectibleItemRenderer = null;
         clearGridItems();
         var _loc1_:_SafeCls_5986 = _SafeStr_6778.gridItemTemplate;
         for each(var _loc2_ in _SafeStr_6659.items)
         {
            _loc4_ = _loc1_.clone() as _SafeCls_5986;
            _loc3_ = new CollectibleItemRenderer(_SafeStr_6778.controller,_loc2_,_loc4_,this);
            itemGrid.addGridItem(_loc4_);
            _gridItems.push(_loc3_);
         }
      }
      
      public function clearGridItems() : void
      {
         if(_gridItems)
         {
            for each(var _loc1_ in _gridItems)
            {
               _loc1_.dispose();
            }
            _gridItems.length = 0;
         }
         if(itemGrid)
         {
            itemGrid.destroyGridItems();
         }
      }
      
      public function get nftCollection() : _SafeCls_2014
      {
         return _SafeStr_6659;
      }
      
      public function selectItem(param1:CollectibleItemRenderer) : void
      {
         if(_SafeStr_6660 == param1)
         {
            _SafeStr_6660.deactivate();
            _SafeStr_6660 = null;
            initCollectionPreview();
            return;
         }
         if(_SafeStr_6660 != null)
         {
            _SafeStr_6660.deactivate();
            _SafeStr_6660 = null;
         }
         if(param1 != null)
         {
            _SafeStr_6660 = param1;
            _SafeStr_6660.activate();
            initMintedItemPreview(param1.item);
         }
         else
         {
            _SafeStr_6660 = null;
            initCollectionPreview();
         }
      }
      
      public function dispose() : void
      {
         if(_SafeStr_2472)
         {
            return;
         }
         _SafeStr_8230.clearPreviewer();
         clearInfoEntries();
         clearGridItems();
         productNameContainer.removeEventListener("WME_OVER",onProductNameHover);
         productNameContainer.removeEventListener("WME_OUT",onProductNameUnhover);
         claimButton.removeEventListener("WME_CLICK",onClickClaim);
         _SafeStr_2472 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      private function get localization() : _SafeCls_52
      {
         return _SafeStr_6778.controller.localizationManager;
      }
      
      private function get titleText() : ITextWindow
      {
         return _container.findChildByName("collection_name") as ITextWindow;
      }
      
      private function get progressColorContainer() : _SafeCls_6057
      {
         return _container.findChildByName("progress_color") as _SafeCls_6057;
      }
      
      private function get progressText() : ITextWindow
      {
         return _container.findChildByName("progress_text") as ITextWindow;
      }
      
      private function get completionContainer() : _SafeCls_5986
      {
         return _container.findChildByName("bonus_or_reward_container") as _SafeCls_5986;
      }
      
      private function get completionHeaderContainer() : _SafeCls_5986
      {
         return _container.findChildByName("completion_header_container") as _SafeCls_5986;
      }
      
      private function get completionRewardNameText() : ITextWindow
      {
         return _container.findChildByName("reward_furni_name") as ITextWindow;
      }
      
      private function get completionProgressBar() : _SafeCls_5986
      {
         return _container.findChildByName("progress_bar") as _SafeCls_5986;
      }
      
      private function get completionProgressBarPadded() : _SafeCls_5986
      {
         return _container.findChildByName("progress_padded_bar") as _SafeCls_5986;
      }
      
      private function get completionProgressBarTop() : _SafeCls_5986
      {
         return _container.findChildByName("progress_bar_top") as _SafeCls_5986;
      }
      
      private function get completionProgressBarBottom() : _SafeCls_5986
      {
         return _container.findChildByName("progress_bar_bottom") as _SafeCls_5986;
      }
      
      private function get completionProgressBarText() : ITextWindow
      {
         return _container.findChildByName("progress_bar_text") as ITextWindow;
      }
      
      private function get claimButton() : _SafeCls_5973
      {
         return _container.findChildByName("claim_button") as _SafeCls_5973;
      }
      
      private function get collectionProgressContainer() : _SafeCls_5986
      {
         return _container.findChildByName("collection_progress_container") as _SafeCls_5986;
      }
      
      private function get collectionProgressScoreText() : ITextWindow
      {
         return _container.findChildByName("preview_score_text") as ITextWindow;
      }
      
      private function get collectionProgressRewardText() : ITextWindow
      {
         return _container.findChildByName("preview_reward_text") as ITextWindow;
      }
      
      private function get placeholderImage() : IStaticBitmapWrapperWindow
      {
         return _container.findChildByName("placeholder_image") as IStaticBitmapWrapperWindow;
      }
      
      private function get productPreviewBitmap() : _SafeCls_6139
      {
         return _container.findChildByName("product_preview") as _SafeCls_6139;
      }
      
      private function get productNameContainer() : _SafeCls_5986
      {
         return _container.findChildByName("product_name_container") as _SafeCls_5986;
      }
      
      private function get productNameText() : ITextWindow
      {
         return _container.findChildByName("preview_furni_name") as ITextWindow;
      }
      
      private function get productInfoContainer() : _SafeCls_5986
      {
         return _container.findChildByName("product_info_container") as _SafeCls_5986;
      }
      
      private function get productInfoList() : IItemListWindow
      {
         return _container.findChildByName("product_info_list") as IItemListWindow;
      }
      
      private function get productProgressContainer() : _SafeCls_5986
      {
         return _container.findChildByName("product_progress_container") as _SafeCls_5986;
      }
      
      private function get productProgressScoreText() : ITextWindow
      {
         return _container.findChildByName("procuct_score_text") as ITextWindow;
      }
      
      private function get itemGrid() : IItemGridWindow
      {
         return _container.findChildByName("itemgrid_collection") as IItemGridWindow;
      }
      
      private function get avatarImageWidget() : _SafeCls_6062
      {
         return _container.findChildByName("avatar_image_widget") as _SafeCls_6062;
      }
      
      private function get badgeImageWidget() : _SafeCls_6062
      {
         return _container.findChildByName("badge_image_widget") as _SafeCls_6062;
      }
      
      private function get petImageWidget() : _SafeCls_6062
      {
         return _container.findChildByName("pet_image_widget") as _SafeCls_6062;
      }
      
      private function get effectImageWidget() : _SafeCls_6062
      {
         return _container.findChildByName("effect_image_widget") as _SafeCls_6062;
      }
      
      private function get unknownImageWindow() : IStaticBitmapWrapperWindow
      {
         return _container.findChildByName("unknown_image") as IStaticBitmapWrapperWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_1022 = "_-y1O"
 * @identifier _SafeCls_1079 = "_-J2v"
 * @identifier _SafeCls_2014 = "_-DT"
 * @identifier _SafeCls_2120 = "_-o1z"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6057 = "_-P1v"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6504 = "_-O1F"
 * @identifier _SafePkg_309 = "_-N1Y"
 * @identifier _SafeStr_2339 = "_-L2j"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_6659 = "_-A1B"
 * @identifier _SafeStr_6660 = "_-jt"
 * @identifier _SafeStr_6778 = "_-j1p"
 * @identifier _SafeStr_8230 = "_-n1P"
 * @identifier _SafeStr_8484 = "_-N28"
 */
