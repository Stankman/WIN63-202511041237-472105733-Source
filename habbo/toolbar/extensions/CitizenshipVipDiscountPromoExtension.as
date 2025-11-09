package com.sulake.habbo.toolbar.extensions
{
   import _SafePkg_215._SafeCls_1132;
   import _SafePkg_296._SafeCls_1158;
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.window.components._SafeCls_6057;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.inventory.events.HabboInventoryHabboClubEvent;
   import com.sulake.habbo.toolbar.HabboToolbar;
   import com.sulake.habbo.toolbar.IExtensionView;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class CitizenshipVipDiscountPromoExtension
   {
      
      private var _toolbar:HabboToolbar;
      
      private var _SafeStr_6543:_SafeCls_6057;
      
      private var _expanded:Boolean = true;
      
      private var _SafeStr_9444:int = 216;
      
      private var _SafeStr_7396:Timer;
      
      public function CitizenshipVipDiscountPromoExtension(param1:HabboToolbar)
      {
         super();
         _toolbar = param1;
      }
      
      private function createWindow() : _SafeCls_6057
      {
         var _loc2_:IAsset = _toolbar.assets.getAssetByName("vip_discount_promotion_v2_xml");
         if(_loc2_)
         {
            var _loc1_:_SafeCls_6057 = _toolbar.windowManager.buildFromXML(_loc2_.content as XML,1) as _SafeCls_6057;
         }
         return null;
      }
      
      private function destroyWindow() : void
      {
         if(_SafeStr_6543)
         {
            _SafeStr_6543.dispose();
            _SafeStr_6543 = null;
         }
         destroyExpirationTimer();
      }
      
      private function get extensionView() : IExtensionView
      {
         return _toolbar.extensionView;
      }
      
      public function dispose() : void
      {
         if(_toolbar == null)
         {
            return;
         }
         if(extensionView != null)
         {
            extensionView.detachExtension("club_promo");
         }
         destroyWindow();
         _toolbar = null;
      }
      
      private function onButtonClicked(param1:WindowMouseEvent) : void
      {
         if(_toolbar.inventory.clubLevel == 2)
         {
            _toolbar.connection.send(new _SafeCls_1158("DiscountPromo","citizenshipdiscount","client.club.extend.discount.clicked"));
            _toolbar.connection.send(new _SafeCls_1132());
         }
      }
      
      private function assignState() : void
      {
         _SafeStr_6543.findChildByName("content_itemlist").visible = _expanded;
         _SafeStr_6543.findChildByName("promo_img").visible = _expanded;
         _SafeStr_6543.height = _expanded ? _SafeStr_9444 : 33;
      }
      
      public function onClubChanged(param1:HabboInventoryHabboClubEvent) : void
      {
         if(_toolbar.inventory.citizenshipVipIsExpiring && _SafeStr_6543 == null && isExtensionEnabled())
         {
            _SafeStr_6543 = createWindow();
            if(_SafeStr_7396 != null)
            {
               destroyExpirationTimer();
            }
            if(_toolbar.inventory.clubMinutesUntilExpiration < 1440 && _toolbar.inventory.clubMinutesUntilExpiration > 0)
            {
               _SafeStr_7396 = new Timer(_toolbar.inventory.clubMinutesUntilExpiration * 60 * 1000,1);
               _SafeStr_7396.addEventListener("timerComplete",onExtendOfferExpire);
               _SafeStr_7396.start();
            }
            assignState();
            if(!_toolbar.extensionView.hasExtension("vip_quests"))
            {
               _toolbar.extensionView.attachExtension("club_promo",_SafeStr_6543,10);
            }
         }
         else
         {
            _toolbar.extensionView.detachExtension("vip_quests");
            destroyWindow();
         }
      }
      
      private function destroyExpirationTimer() : void
      {
         if(_SafeStr_7396)
         {
            _SafeStr_7396.stop();
            _SafeStr_7396.removeEventListener("timerComplete",onExtendOfferExpire);
            _SafeStr_7396 = null;
         }
      }
      
      private function onExtendOfferExpire(param1:TimerEvent) : void
      {
         _toolbar.extensionView.detachExtension("club_promo");
         destroyWindow();
      }
      
      private function isExtensionEnabled() : Boolean
      {
         return _toolbar.inventory.clubLevel == 2 && _toolbar.getBoolean("club.membership.extend.vip.promotion.enabled");
      }
      
      private function onMinMax(param1:WindowMouseEvent) : void
      {
         _expanded = !_expanded;
         assignState();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1132 = "_-9x"
 * @identifier _SafeCls_1158 = "_-q1Q"
 * @identifier _SafeCls_6057 = "_-P1v"
 * @identifier _SafePkg_215 = "_-2u"
 * @identifier _SafePkg_296 = "_-x1E"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_7396 = "_-s1n"
 * @identifier _SafeStr_9444 = "_-cg"
 */
