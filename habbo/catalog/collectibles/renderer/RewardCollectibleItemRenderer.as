package com.sulake.habbo.catalog.collectibles.renderer
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6057;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.catalog.collectibles.CollectiblesController;
   import com.sulake.habbo.catalog.collectibles.renderer.model.BaseItemWrapper;
   import com.sulake.habbo.catalog.collectibles.tabs.RewardClaimsTab;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_2005;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_2006;
   import com.sulake.habbo.localization._SafeCls_52;
   
   public class RewardCollectibleItemRenderer extends AbstractCollectibleItemRenderer
   {
      
      protected var _SafeStr_10151:RewardClaimsTab;
      
      protected var _SafeStr_7890:_SafeCls_2005;
      
      private var _SafeStr_9195:BaseItemWrapper;
      
      public function RewardCollectibleItemRenderer(param1:CollectiblesController, param2:_SafeCls_2005, param3:_SafeCls_5986, param4:RewardClaimsTab)
      {
         _SafeStr_10151 = param4;
         _SafeStr_7890 = param2;
         _SafeStr_9195 = new BaseItemWrapper(param2.claimItem);
         super(param1,_SafeStr_9195,param3);
      }
      
      override protected function onClick(param1:WindowMouseEvent) : void
      {
      }
      
      override public function updateVisuals() : void
      {
         nameText.caption = _SafeStr_2452.getProductName(_SafeStr_9195);
         amountText.caption = "x" + (_SafeStr_7890.claimLimit - _SafeStr_7890.claimedAmount);
         collectionText.caption = "<b>" + localization.getLocalization("collectibles.claim.collection") + "</b> " + collectionName;
         walletText.caption = _SafeStr_7890.wallet;
      }
      
      public function updateExpiresText(param1:String) : void
      {
         expiresText.caption = "<b>" + localization.getLocalization("collectibles.claim.expiration") + "</b> " + param1;
      }
      
      public function get item() : _SafeCls_2006
      {
         return (renderableItem as BaseItemWrapper).baseItem;
      }
      
      public function get rewardClaim() : _SafeCls_2005
      {
         return _SafeStr_7890;
      }
      
      override protected function get borderOutline() : _SafeCls_6057
      {
         return container.findChildByName("border_outline") as _SafeCls_6057;
      }
      
      override protected function get borderBackground() : _SafeCls_6057
      {
         return container.findChildByName("border_background") as _SafeCls_6057;
      }
      
      override protected function get amountText() : ITextWindow
      {
         return container.findChildByTag("AMOUNT_TITLE") as ITextWindow;
      }
      
      override protected function get amountTextBorder() : _SafeCls_6057
      {
         return container.findChildByName("text_border") as _SafeCls_6057;
      }
      
      override protected function get bitmapWindow() : _SafeCls_6139
      {
         return container.findChildByTag("BITMAP") as _SafeCls_6139;
      }
      
      override protected function get unknownImageWindow() : IStaticBitmapWrapperWindow
      {
         return container.findChildByName("unknown_image") as IStaticBitmapWrapperWindow;
      }
      
      override protected function get badgeImageWindow() : _SafeCls_6062
      {
         return container.findChildByName("badge_image_widget") as _SafeCls_6062;
      }
      
      override protected function get petImageWindow() : _SafeCls_6062
      {
         return container.findChildByName("pet_image_widget") as _SafeCls_6062;
      }
      
      private function get nameText() : ITextWindow
      {
         return container.findChildByTag("NAME_TITLE") as ITextWindow;
      }
      
      private function get walletText() : ITextWindow
      {
         return container.findChildByName("wallet_text") as ITextWindow;
      }
      
      private function get collectionText() : ITextWindow
      {
         return container.findChildByName("collection_text") as ITextWindow;
      }
      
      private function get expiresText() : ITextWindow
      {
         return container.findChildByName("expires_text") as ITextWindow;
      }
      
      private function get localization() : _SafeCls_52
      {
         return _SafeStr_2452.localizationManager;
      }
      
      private function get collectionName() : String
      {
         var _loc1_:String = localization.getLocalization("collectibles.set." + _SafeStr_7890.claimItem.setId);
         return _loc1_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_2005 = "_-F2s"
 * @identifier _SafeCls_2006 = "_-Vx"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6057 = "_-P1v"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_7890 = "_-eH"
 * @identifier _SafeStr_9195 = "_-Jr"
 * @identifier _SafeStr_10151 = "_-N2l"
 */
