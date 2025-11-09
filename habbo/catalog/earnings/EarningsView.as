package com.sulake.habbo.catalog.earnings
{
   import _SafePkg_1557._SafeCls_2037;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_6061;
   import com.sulake.habbo.window._SafeCls_4295;
   
   public class EarningsView implements _SafeCls_47
   {
      
      private const ALL_CATEGORIES:int = -1;
      
      private var _SafeStr_2452:EarningsController;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_7403:Array = ["tutorial","dailygift","achievements","marketplace","habboclub","levelprogression","roombundlesales","bonusbag","donation","surprise","snowstorm"];
      
      public function EarningsView(param1:EarningsController, param2:_SafeCls_4295)
      {
         super();
         _SafeStr_2452 = param1;
         _window = param2.buildFromXML(XML(_SafeStr_2452.assets.getAssetByName("vault_view_xml").content)) as _SafeCls_5986;
         _window.procedure = windowProcedure;
         _window.center();
         var _loc3_:IItemListWindow = _window.findChildByName("scrolling_earnings_list") as IItemListWindow;
         if(!_SafeStr_2452.getBoolean("games_icon_enabled"))
         {
            _loc3_.removeListItem(_loc3_.findChildByName("snowstorm_container"));
         }
      }
      
      private static function getDistinctRewardCategories(param1:Array) : Array
      {
         var _loc2_:Boolean = false;
         var _loc4_:Array = [];
         for each(var _loc3_ in param1)
         {
            _loc2_ = false;
            for each(var _loc5_ in _loc4_)
            {
               if(_loc3_.rewardCategory == _loc5_)
               {
                  _loc2_ = true;
                  break;
               }
            }
            if(!_loc2_)
            {
               _loc4_.push(_loc3_.rewardCategory);
            }
         }
         return _loc4_;
      }
      
      public function onIncomeRewardClaimResponse(param1:int, param2:Boolean) : void
      {
         var _loc3_:int = 0;
         if(param2)
         {
            if(param1 == -1)
            {
               _loc3_ = 0;
               while(_loc3_ < _SafeStr_7403.length)
               {
                  updateRewardsForCategory(_loc3_,0,0);
                  setElementEnabled(_SafeStr_7403[_loc3_] + "_claim_button",false);
                  _loc3_ += 1;
               }
            }
            else
            {
               updateRewardsForCategory(param1,0,0);
            }
         }
         else if(param1 != -1)
         {
            setElementEnabled(_SafeStr_7403[param1] + "_claim_button",true);
         }
         else
         {
            setElementEnabled("claim_all_btn",true);
         }
      }
      
      public function onIncomeRewardDataReceived(param1:Array) : void
      {
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc8_:int = 0;
         var _loc5_:Boolean = false;
         var _loc6_:Array = [];
         for each(var _loc3_ in getDistinctRewardCategories(param1))
         {
            _loc7_ = 0;
            _loc4_ = 0;
            _loc8_ = 0;
            for each(var _loc9_ in param1)
            {
               if(_loc3_ == _loc9_.rewardCategory)
               {
                  if(_loc9_.rewardType == 0)
                  {
                     _loc7_ += _loc9_.amount;
                  }
                  if(_loc9_.rewardType === 1)
                  {
                     _loc4_ += _loc9_.amount;
                  }
                  if(_loc9_.productCode)
                  {
                     _loc8_++;
                  }
               }
            }
            updateRewardsForCategory(_loc3_,_loc4_,_loc7_,_loc8_);
            if(_loc4_ > 0 || _loc7_ > 0 || _loc8_ > 0)
            {
               _loc6_.push(_SafeStr_7403[_loc3_]);
            }
         }
         var _loc2_:Boolean = false;
         for each(var _loc10_ in _SafeStr_7403)
         {
            _loc5_ = false;
            for each(var _loc11_ in _loc6_)
            {
               if(_loc10_ == _loc11_)
               {
                  _loc5_ = true;
                  _loc2_ = true;
                  break;
               }
            }
            setElementEnabled(_loc10_ + "_claim_button",_loc5_);
         }
         setElementEnabled("claim_all_btn",_loc2_);
      }
      
      private function getTotalDucketsToClaim() : int
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _SafeStr_7403.length)
         {
            _loc1_ += ducketValueForCategory(_loc2_);
            _loc2_ += 1;
         }
         return _loc1_;
      }
      
      private function ducketValueForCategory(param1:int) : int
      {
         if(param1 == -1)
         {
            return getTotalDucketsToClaim();
         }
         var _loc3_:String = _SafeStr_7403[param1];
         var _loc2_:_SafeCls_5959 = _window.findChildByName(_loc3_ + "DucketValue");
         if(_loc2_ != null)
         {
            return int(_loc2_.caption);
         }
         return 0;
      }
      
      private function updateRewardsForCategory(param1:int, param2:int, param3:int, param4:int = 0) : void
      {
         var _loc8_:String = _SafeStr_7403[param1];
         var _loc7_:_SafeCls_5959 = _window.findChildByName(_loc8_ + "CreditValue");
         if(_loc7_ != null)
         {
            _loc7_.caption = param2.toString();
         }
         var _loc5_:_SafeCls_5959 = _window.findChildByName(_loc8_ + "DucketValue");
         if(_loc5_ != null)
         {
            _loc5_.caption = param3.toString();
         }
         if(param4 > 0)
         {
            var _loc6_:_SafeCls_5959 = _window.findChildByName(_loc8_ + "ProductValue");
            if(_loc6_ != null)
            {
               null.caption = param4.toString();
            }
         }
      }
      
      private function setElementEnabled(param1:String, param2:Boolean) : void
      {
         var _loc3_:_SafeCls_5959 = _window.findChildByName(param1);
         if(_loc3_ != null)
         {
            param2 ? _loc3_.enable() : _loc3_.disable();
         }
      }
      
      private function windowProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var claiming:Boolean;
         var claimCategory:int;
         var newAmountOfDuckets:int;
         var currentDuckets:int;
         var softLimit:int;
         var event:_SafeCls_5966 = param1;
         var target:_SafeCls_5959 = param2;
         if(event.type != "WME_CLICK")
         {
            return;
         }
         claiming = false;
         claimCategory = 0;
         switch(target.name)
         {
            case "vaultWithdraw_button":
            case "vaultWithdrawAll_button":
               _SafeStr_2452.withdrawVaultCredits();
               break;
            case "vaultOpenShop_button":
               _SafeStr_2452.openCatalogue();
               break;
            case "header_button_close":
               dispose();
               break;
            case "dailygift_claim_button":
               claiming = true;
               claimCategory = 1;
               break;
            case "achievements_claim_button":
               claiming = true;
               claimCategory = 2;
               break;
            case "marketplace_claim_button":
               claiming = true;
               claimCategory = 3;
               break;
            case "habboclub_claim_button":
               claiming = true;
               claimCategory = 4;
               break;
            case "levelprogression_claim_button":
               claiming = true;
               claimCategory = 5;
               break;
            case "bonusbag_claim_button":
               claiming = true;
               claimCategory = 7;
               break;
            case "donation_claim_button":
               claiming = true;
               claimCategory = 8;
               break;
            case "surprise_claim_button":
               claiming = true;
               claimCategory = 9;
               break;
            case "snowstorm_claim_button":
               claiming = true;
               claimCategory = 10;
               break;
            case "claim_all_btn":
               claiming = true;
               claimCategory = -1;
         }
         if(claiming)
         {
            newAmountOfDuckets = ducketValueForCategory(claimCategory);
            currentDuckets = _SafeStr_2452.catalog.getPurse().getActivityPointsForType(0);
            softLimit = _SafeStr_2452.getInteger("duckets.soft_limit",2147483647);
            if(newAmountOfDuckets > 0 && newAmountOfDuckets + currentDuckets > softLimit)
            {
               _SafeStr_2452.windowManager.confirm("${generic.alert.title}","${earning.exceeding_limit}",0,function(param1:_SafeCls_6061, param2:_SafeCls_5966):void
               {
                  param1.dispose();
                  if(param2.type == "WE_OK")
                  {
                     performClaim(target.name,claimCategory);
                  }
               });
            }
            else
            {
               performClaim(target.name,claimCategory);
            }
         }
      }
      
      private function performClaim(param1:String, param2:int) : void
      {
         setElementEnabled(param1,false);
         _SafeStr_2452.claimReward(param2);
      }
      
      public function dispose() : void
      {
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         _SafeStr_2452 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2452 == null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_2037 = "_-61K"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6061 = "_-82X"
 * @identifier _SafePkg_1557 = "_-525"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_7403 = "_-P1z"
 */
