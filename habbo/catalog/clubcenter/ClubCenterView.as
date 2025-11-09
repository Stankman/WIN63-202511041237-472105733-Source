package com.sulake.habbo.catalog.clubcenter
{
   import _SafePkg_162._SafeCls_2065;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.avatar._SafeCls_5991;
   import com.sulake.habbo.avatar._SafeCls_4502;
   import com.sulake.habbo.catalog.purse._SafeCls_5994;
   import com.sulake.habbo.utils.FriendlyTime;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.habbo.window.widgets.IRoomPreviewerWidget;
   import flash.display.BitmapData;
   
   public class ClubCenterView implements _SafeCls_4502
   {
      
      private var _SafeStr_2452:HabboClubCenter;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_6541:IRoomPreviewerWidget;
      
      private var _SafeStr_2519:String;
      
      public function ClubCenterView(param1:HabboClubCenter, param2:_SafeCls_4295, param3:String)
      {
         super();
         _SafeStr_2452 = param1;
         _window = param2.buildFromXML(XML(_SafeStr_2452.assets.getAssetByName("club_center_xml").content)) as _SafeCls_5986;
         if(!container)
         {
            return;
         }
         if(!_SafeStr_2452.isKickbackEnabled())
         {
            removeElement("special_breakdown_link");
            removeElement("special_content");
            removeElement("special_content_postit");
            container.invalidate();
         }
         else
         {
            setElementVisibility("special_amount_icon",false);
            setElementVisibility("special_amount_title",false);
            setElementVisibility("special_amount_content",false);
            setElementVisibility("special_breakdown_link",false);
            setElementVisibility("special_time_content",false);
         }
         setElementVisibility("btn_earn",false);
         _SafeStr_2452.getOffers();
         _window.center();
         _window.addEventListener("WE_RELOCATE",onRelocate);
         _SafeStr_2519 = param3;
         _SafeStr_6541 = _SafeCls_6062(_window.findChildByName("avatar")).widget as IRoomPreviewerWidget;
         var _loc4_:_SafeCls_5991 = _SafeStr_2452.avatarRenderManager.createAvatarImage(param3,"h",null,this);
         if(_loc4_)
         {
            _loc4_.setDirection("full",4);
            _SafeStr_6541.showPreview(_loc4_.getCroppedImage("full"));
         }
         container.procedure = onInput;
      }
      
      public function dispose() : void
      {
         if(_window)
         {
            _window.removeEventListener("WE_RELOCATE",onRelocate);
            _window.dispose();
            _window = null;
         }
         _SafeStr_2452 = null;
      }
      
      public function dataReceived(param1:_SafeCls_2065, param2:_SafeCls_5994, param3:int, param4:BitmapData) : void
      {
         var _loc7_:int = 0;
         var _loc6_:_SafeCls_5973 = null;
         var _loc9_:String = _SafeStr_2452.resolveClubStatus();
         setElementText("status_title","${hccenter.status." + _loc9_ + "}");
         if(!param1 || !param2)
         {
            setElementVisibility("gift_content",false);
            setElementVisibility("special_container",false);
            return;
         }
         setElementVisibility("gift_content",true);
         var _loc5_:String = getLocalization("hccenter.status." + _loc9_ + ".info");
         _loc5_ = _loc5_.replace("%timeleft%",formatMinutes(param2.minutesUntilExpiration));
         _loc5_ = _loc5_.replace("%joindate%",param1.firstSubscriptionDate);
         _loc5_ = _loc5_.replace("%streakduration%",formatDays(param1.currentHcStreak));
         setElementText("status_info",_loc5_);
         var _loc8_:_SafeCls_6139 = container.findChildByName("hc_badge") as _SafeCls_6139;
         if(_loc8_ && param4)
         {
            _loc8_.bitmap = param4;
         }
         if(_SafeStr_2452.isKickbackEnabled())
         {
            if(param1.timeUntilPayday < 60)
            {
               setElementText("special_time_content",getLocalization("hccenter.special.time.soon"));
            }
            else
            {
               setElementText("special_time_content",formatMinutes(param1.timeUntilPayday));
            }
            setElementVisibility("special_time_content",true);
            _loc7_ = param1.creditRewardForMonthlySpent + param1.creditRewardForStreakBonus;
            if(_loc7_ > 0)
            {
               setElementVisibility("special_amount_icon",true);
               setElementVisibility("special_amount_title",true);
               setElementVisibility("special_amount_content",true);
               setElementVisibility("special_breakdown_link",true);
               setElementText("special_amount_content",getLocalization("hccenter.special.sum").replace("%credits%",_loc7_));
            }
         }
         _loc6_ = container.findChildByName("btn_gift") as _SafeCls_5973;
         if(_loc9_ == "active" && param3 > 0)
         {
            if(_loc6_)
            {
               _loc6_.caption = "${hccenter.btn.gifts.redeem}";
            }
            setElementText("gift_info",getLocalization("hccenter.unclaimedgifts").replace("%unclaimedgifts%",param3));
         }
         else
         {
            if(_loc6_)
            {
               _loc6_.caption = "${hccenter.btn.gifts.view}";
            }
            setElementText("gift_info",getLocalization("hccenter.gift.info"));
         }
         _loc6_ = container.findChildByName("btn_buy") as _SafeCls_5973;
         if(_loc9_ == "active")
         {
            if(_loc6_)
            {
               _loc6_.caption = "${hccenter.btn.extend}";
            }
         }
         else if(_loc6_)
         {
            _loc6_.caption = "${hccenter.btn.buy}";
         }
      }
      
      public function avatarImageReady(param1:String) : void
      {
         var _loc2_:_SafeCls_5991 = null;
         if(param1 == _SafeStr_2519)
         {
            _loc2_ = _SafeStr_2452.avatarRenderManager.createAvatarImage(_SafeStr_2519,"h",null,this);
            _loc2_.setDirection("full",4);
            _SafeStr_6541.showPreview(_loc2_.getCroppedImage("full"));
         }
      }
      
      private function onInput(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_DOWN" || !_SafeStr_2452)
         {
            return;
         }
         param1.stopImmediatePropagation();
         param1.stopPropagation();
         switch(param2.name)
         {
            case "header_button_close":
               _SafeStr_2452.removeView();
               return;
            case "special_infolink":
               _SafeStr_2452.openPaydayHelpPage();
               break;
            case "special_breakdown_link":
               _SafeStr_2452.showPaydayBreakdownView();
               break;
            case "general_infolink":
               _SafeStr_2452.openHelpPage();
               break;
            case "btn_gift":
               _SafeStr_2452.openClubGiftPage();
               _SafeStr_2452.removeView();
               break;
            case "btn_buy":
               _SafeStr_2452.openPurchasePage();
               _SafeStr_2452.removeView();
               break;
            case "btn_earn":
               if(_SafeStr_2452.offerCenter)
               {
                  _SafeStr_2452.offerCenter.showVideo();
               }
               break;
            default:
               return;
         }
      }
      
      private function onRelocate(param1:_SafeCls_5966) : void
      {
         _SafeStr_2452.removeBreakdown();
      }
      
      private function get container() : _SafeCls_5986
      {
         return _window;
      }
      
      private function setElementText(param1:String, param2:String) : void
      {
         if(!container)
         {
            return;
         }
         var _loc3_:ITextWindow = container.findChildByName(param1) as ITextWindow;
         if(_loc3_)
         {
            _loc3_.text = param2;
         }
      }
      
      private function setElementVisibility(param1:String, param2:Boolean) : void
      {
         if(!container)
         {
            return;
         }
         var _loc3_:_SafeCls_5959 = container.findChildByName(param1);
         if(_loc3_)
         {
            _loc3_.visible = param2;
         }
      }
      
      public function getSpecialCalloutAnchor() : _SafeCls_5959
      {
         return container ? container.findChildByName("special_content_postit") : null;
      }
      
      private function removeElement(param1:*) : void
      {
         if(!container)
         {
            return;
         }
         var _loc3_:_SafeCls_5959 = container.findChildByName(param1);
         if(!_loc3_)
         {
            return;
         }
         var _loc2_:_SafeCls_5986 = _loc3_.parent as _SafeCls_5986;
         _loc2_.removeChild(_loc3_);
      }
      
      private function getLocalization(param1:String) : String
      {
         if(!_SafeStr_2452 || !_SafeStr_2452.localization)
         {
            return "";
         }
         return _SafeStr_2452.localization.getLocalization(param1,param1);
      }
      
      public function formatMinutes(param1:int) : String
      {
         return FriendlyTime.getShortFriendlyTime(_SafeStr_2452.localization,param1 * 60);
      }
      
      public function formatDays(param1:int) : String
      {
         return FriendlyTime.getShortFriendlyTime(_SafeStr_2452.localization,param1 * 86400);
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2452 == null;
      }
      
      public function setVideoOfferButtonVisibility(param1:Boolean, param2:Boolean) : void
      {
         var _loc3_:_SafeCls_5959 = _window.findChildByName("btn_earn");
         if(_loc3_)
         {
            _loc3_.visible = param1;
            if(param2)
            {
               _loc3_.enable();
               _loc3_.alpha = 0;
            }
            else
            {
               _loc3_.disable();
               _loc3_.alpha = 51;
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2065 = "_-qK"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4502 = "_-MO"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5991 = "_-Ag"
 * @identifier _SafeCls_5994 = "_-pO"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafePkg_162 = "_-529"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_2519 = "_-81N"
 * @identifier _SafeStr_6541 = "_-c1n"
 */
