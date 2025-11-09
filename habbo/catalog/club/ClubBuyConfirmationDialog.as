package com.sulake.habbo.catalog.club
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6016;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.catalog.purse._SafeCls_5994;
   import com.sulake.habbo.localization._SafeCls_52;
   
   public class ClubBuyConfirmationDialog
   {
      
      private var _offer:ClubBuyOfferData;
      
      private var _SafeStr_2452:ClubBuyController;
      
      private var _SafeStr_6543:_SafeCls_6138;
      
      private var _SafeStr_2521:int;
      
      public function ClubBuyConfirmationDialog(param1:ClubBuyController, param2:ClubBuyOfferData, param3:int)
      {
         super();
         _offer = param2;
         _SafeStr_2452 = param1;
         _SafeStr_2521 = param3;
         showConfirmation();
      }
      
      public function dispose() : void
      {
         _SafeStr_2452 = null;
         _offer = null;
         if(_SafeStr_6543)
         {
            _SafeStr_6543.dispose();
            _SafeStr_6543 = null;
         }
      }
      
      public function showConfirmation() : void
      {
         if(!_offer || !_SafeStr_2452)
         {
            return;
         }
         _SafeStr_6543 = _SafeStr_2452.catalog.utils.createWindow("club_buy_confirmation") as _SafeCls_6138;
         if(!_SafeStr_6543)
         {
            return;
         }
         _SafeStr_6543.procedure = windowEventHandler;
         _SafeStr_6543.center();
         if(_SafeStr_2452.catalog.getBoolean("disclaimer.credit_spending.enabled"))
         {
            setDisclaimerAccepted(false);
         }
         else
         {
            _SafeStr_6543.findChildByName("disclaimer").dispose();
            setDisclaimerAccepted(true);
         }
         var _loc1_:_SafeCls_52 = _SafeStr_2452.localization;
         var _loc4_:_SafeCls_5994 = _SafeStr_2452.getPurse();
         var _loc5_:String = _loc4_.hasClubLeft && _loc4_.isVIP ? "extension." : "subscription.";
         var _loc3_:String = _offer.months == 0 ? "days" : "months";
         var _loc2_:String = "catalog.vip.buy.confirm." + _loc5_ + _loc3_;
         _loc1_.registerParameter(_loc2_,"num_" + _loc3_,String(_offer.months == 0 ? _offer.extraDays : _offer.months));
         _SafeStr_6543.findChildByName("subscription_name").caption = _loc1_.getLocalization(_loc2_);
         _loc1_.registerParameter("catalog.vip.buy.confirm.end_date","day",String(_offer.day));
         _loc1_.registerParameter("catalog.vip.buy.confirm.end_date","month",String(_offer.month));
         _loc1_.registerParameter("catalog.vip.buy.confirm.end_date","year",String(_offer.year));
         _SafeStr_2452.catalog.utils.showPriceInContainer(_SafeStr_6543.findChildByName("purchase_cost_box") as _SafeCls_5986,_offer);
      }
      
      private function setDisclaimerAccepted(param1:Boolean) : void
      {
         if(_SafeStr_6543 == null)
         {
            return;
         }
         var _loc2_:_SafeCls_5959 = _SafeStr_6543.findChildByName("select_button");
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
      
      private function windowEventHandler(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(!param1 || !param2 || !_SafeStr_2452 || !_offer)
         {
            return;
         }
         if(param1.type != "WME_CLICK" && param1.type != "WME_DOUBLE_CLICK")
         {
            return;
         }
         switch(param2.name)
         {
            case "spending_disclaimer":
               setDisclaimerAccepted(_SafeCls_6016(param2).isSelected);
               break;
            case "select_button":
               _SafeStr_2452.catalog.doNotCloseAfterVipPurchase();
               _SafeStr_2452.confirmSelection(_offer,_SafeStr_2521);
               break;
            case "header_button_close":
            case "cancel_button":
               _SafeStr_2452.catalog.forgetPageDuringVipPurchase();
               _SafeStr_2452.closeConfirmation();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5994 = "_-pO"
 * @identifier _SafeCls_6016 = "_-U1v"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_2521 = "_-72p"
 * @identifier _SafeStr_6543 = "_-B2W"
 */
