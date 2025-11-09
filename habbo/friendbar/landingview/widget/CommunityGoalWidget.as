package com.sulake.habbo.friendbar.landingview.widget
{
   import _SafePkg_477._SafeCls_705;
   import _SafePkg_477._SafeCls_1998;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.communication.messages.outgoing.quest._SafeCls_990;
   import com.sulake.habbo.communication.messages.parser.quest._SafeCls_1382;
   import com.sulake.habbo.friendbar.landingview.*;
   import com.sulake.habbo.friendbar.landingview.interfaces.ILandingViewWidget;
   import com.sulake.habbo.friendbar.landingview.interfaces.ISettingsAwareWidget;
   import com.sulake.habbo.friendbar.landingview.layout.CommonWidgetSettings;
   import com.sulake.habbo.friendbar.landingview.layout.WidgetContainerLayout;
   
   public class CommunityGoalWidget implements _SafeCls_75, ILandingViewWidget, ISettingsAwareWidget
   {
      
      private static const METER_INITIAL_DELAY_MS:int = 1500;
      
      private static const METER_BUILDUP_TIME_MS:int = 1000;
      
      private static const CHALLENGE_LEVEL_NEEDLE_BASE_FRAMES:Array = [0,8,16,23];
      
      protected var _landingView:HabboLandingView;
      
      protected var _SafeStr_6649:_SafeCls_5986;
      
      private var _SafeStr_9819:IStaticBitmapWrapperWindow;
      
      protected var _communityProgress:_SafeCls_1998;
      
      private var _SafeStr_8957:Boolean = false;
      
      private var _SafeStr_9374:Number = 0;
      
      private var _buildupProgress:Number = 0;
      
      private var _SafeStr_4000:Boolean = false;
      
      private var _SafeStr_9229:Boolean = true;
      
      private var _SafeStr_8345:Boolean = false;
      
      public function CommunityGoalWidget(param1:HabboLandingView, param2:Boolean = false)
      {
         super();
         _landingView = param1;
         _SafeStr_8345 = param2;
      }
      
      public function get container() : _SafeCls_5959
      {
         return _SafeStr_6649;
      }
      
      public function dispose() : void
      {
         if(_landingView != null && _landingView.windowManager)
         {
            _SafeCls_54(_landingView.windowManager).removeUpdateReceiver(this);
         }
         _landingView = null;
         _SafeStr_6649 = null;
         _communityProgress = null;
      }
      
      public function get disposed() : Boolean
      {
         return _landingView == null;
      }
      
      public function initialize() : void
      {
         _landingView.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_705(onCommunityGoalProgress));
         _SafeStr_6649 = _SafeCls_5986(_SafeStr_8345 ? _landingView.getXmlWindow("community_goal_voting") : _landingView.getXmlWindow("community_goal"));
         _SafeStr_9819 = IStaticBitmapWrapperWindow(_SafeStr_6649.findChildByName("meter_needle"));
         if(!_SafeStr_8345)
         {
            var _loc1_:_SafeCls_5959 = _SafeStr_6649.findChildByName("community_catalog_button");
            _SafeStr_9229 = _landingView.getBoolean("landing.view.community.interactive");
            null.visible = _SafeStr_9229;
            null.procedure = onCommunityCatalogButtonClick;
         }
         HabboLandingView.positionAfterAndStretch(_SafeStr_6649,"community_title","hdr_line");
      }
      
      private function campaignizeMeterElementAssetUri(param1:_SafeCls_5959) : void
      {
         var _loc3_:IStaticBitmapWrapperWindow = IStaticBitmapWrapperWindow(param1);
         var _loc2_:int = int(_loc3_.assetUri.indexOf(".png"));
         _loc3_.assetUri = _loc3_.assetUri.substr(0,_loc2_) + "_" + _communityProgress.goalCode + ".png";
      }
      
      protected function setCampaignLocalization(param1:String, param2:String) : void
      {
         var _loc3_:_SafeCls_5959 = _SafeStr_6649.findChildByName(param1);
         if(_loc3_ != null)
         {
            _loc3_.caption = "${" + param2 + "." + _communityProgress.goalCode + "}";
         }
      }
      
      protected function getCurrentNeedleFrame() : int
      {
         if(_communityProgress.communityHighestAchievedLevel >= CHALLENGE_LEVEL_NEEDLE_BASE_FRAMES.length - 1)
         {
            return CHALLENGE_LEVEL_NEEDLE_BASE_FRAMES[CHALLENGE_LEVEL_NEEDLE_BASE_FRAMES.length - 1];
         }
         var _loc1_:int = int(CHALLENGE_LEVEL_NEEDLE_BASE_FRAMES[_communityProgress.communityHighestAchievedLevel]);
         var _loc2_:int = CHALLENGE_LEVEL_NEEDLE_BASE_FRAMES[_communityProgress.communityHighestAchievedLevel + 1] - _loc1_;
         return _loc1_ + Math.floor(_communityProgress.percentCompletionTowardsNextLevel * (_loc2_ + 0.001) / 100);
      }
      
      private function initializeLocalizations() : void
      {
         var _loc1_:int = 0;
         if(_communityProgress != null && _communityProgress.goalCode != null)
         {
            _loc1_ = 0;
            while(_loc1_ < CHALLENGE_LEVEL_NEEDLE_BASE_FRAMES.length)
            {
               campaignizeMeterElementAssetUri(_SafeStr_6649.findChildByName("meter_level_" + _loc1_));
               if(_loc1_ > 0)
               {
                  campaignizeMeterElementAssetUri(_SafeStr_6649.findChildByName("meter_level_" + _loc1_ + "_icon"));
                  campaignizeMeterElementAssetUri(_SafeStr_6649.findChildByName("meter_level_" + _loc1_ + "_icon_locked"));
               }
               _loc1_++;
            }
            setCampaignLocalization("community_title","landing.view.community.headline");
            setCampaignLocalization("goal_caption","landing.view.community.caption");
            setCampaignLocalization("goal_info","landing.view.community.info");
            setCampaignLocalization("community_catalog_button","landing.view.community_catalog_button.text");
            _SafeStr_4000 = true;
         }
      }
      
      private function refreshContent() : void
      {
         var _loc3_:int = 0;
         if(_communityProgress == null)
         {
            _SafeStr_6649.visible = false;
            return;
         }
         if(!_SafeStr_4000)
         {
            initializeLocalizations();
         }
         _loc3_ = 1;
         while(_loc3_ < CHALLENGE_LEVEL_NEEDLE_BASE_FRAMES.length)
         {
            _SafeStr_6649.findChildByName("meter_level_" + _loc3_).visible = false;
            _SafeStr_6649.findChildByName("meter_level_" + _loc3_ + "_icon").visible = false;
            _SafeStr_6649.findChildByName("meter_level_" + _loc3_ + "_icon_locked").visible = false;
            _loc3_++;
         }
         _landingView.localizationManager.registerParameter("landing.view.community.meter","userRank",_communityProgress.personalContributionRank.toString());
         _landingView.localizationManager.registerParameter("landing.view.community.meter","userAmount",_communityProgress.personalContributionScore.toString());
         _landingView.localizationManager.registerParameter("landing.view.community.meter","totalAmount",_communityProgress.communityTotalScore.toString());
         if(_communityProgress != null && _communityProgress.goalCode != null)
         {
            _landingView.localizationManager.registerParameter("landing.view.community.meter." + _communityProgress.goalCode,"totalAmount",_communityProgress.communityTotalScore.toString());
            setCampaignLocalization("community_total_status","landing.view.community.meter");
            if(_SafeStr_8345)
            {
               setCampaignLocalization("community_vote_one_button","landing.view.vote_one_button.text");
               setCampaignLocalization("community_vote_two_button","landing.view.vote_two_button.text");
            }
         }
         var _loc1_:ITextWindow = ITextWindow(_SafeStr_6649.findChildByName("goal_info"));
         _loc1_.height = _loc1_.textHeight + 6;
         if(!_SafeStr_8345)
         {
            _SafeStr_6649.findChildByName("community_catalog_button").visible = _SafeStr_9229;
         }
         _SafeStr_6649.visible = true;
         _SafeStr_6649.invalidate();
      }
      
      protected function updateMeter(param1:int, param2:Boolean = true) : void
      {
         var _loc3_:int = 0;
         var _loc4_:Boolean = false;
         _loc3_ = 1;
         while(_loc3_ < CHALLENGE_LEVEL_NEEDLE_BASE_FRAMES.length)
         {
            _loc4_ = param2 && param1 >= CHALLENGE_LEVEL_NEEDLE_BASE_FRAMES[_loc3_];
            _SafeStr_6649.findChildByName("meter_level_" + _loc3_).visible = _loc4_;
            _SafeStr_6649.findChildByName("meter_level_" + _loc3_ + "_icon").visible = _loc4_;
            _SafeStr_6649.findChildByName("meter_level_" + _loc3_ + "_icon_locked").visible = !_loc4_;
            _loc3_++;
         }
         _SafeStr_9819.assetUri = "landing_view_needle_meter_needle" + param1;
      }
      
      public function refresh() : void
      {
         requestCommunityGoalProgress();
         refreshContent();
      }
      
      private function requestCommunityGoalProgress() : void
      {
         if(!_SafeStr_8957)
         {
            _landingView.send(new _SafeCls_990());
            _SafeStr_8957 = true;
         }
      }
      
      public function update(param1:uint) : void
      {
         _SafeStr_9374 += param1;
         if(_SafeStr_9374 > 1500)
         {
            _buildupProgress += param1 / 1000;
            if(_buildupProgress > 1)
            {
               _buildupProgress = 1;
               _SafeCls_54(_landingView.windowManager).removeUpdateReceiver(this);
            }
            updateMeter(Math.floor(getCurrentNeedleFrame() * _buildupProgress));
         }
      }
      
      private function onCommunityGoalProgress(param1:IMessageEvent) : void
      {
         _communityProgress = _SafeCls_1382(param1.parser).data;
         _SafeStr_8957 = false;
         refreshContent();
         _SafeCls_54(_landingView.windowManager).registerUpdateReceiver(this,10);
      }
      
      private function onCommunityCatalogButtonClick(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc3_:String = null;
         if(param1.type == "WME_CLICK")
         {
            _loc3_ = _landingView.getProperty("landing.view.community.catalog.target");
            _landingView.catalog.openCatalogPage(_loc3_);
            _landingView.tracking.trackGoogle("landingView","click_communityCatalogTarget");
         }
      }
      
      public function set settings(param1:CommonWidgetSettings) : void
      {
         WidgetContainerLayout.applyCommonWidgetSettings(_SafeStr_6649,param1);
      }
      
      protected function get communityProgress() : _SafeCls_1998
      {
         return _communityProgress;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_705 = "_-O1T"
 * @identifier _SafeCls_990 = "_-319"
 * @identifier _SafeCls_1382 = "_-W1i"
 * @identifier _SafeCls_1998 = "_-y1r"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafePkg_477 = "_-U1I"
 * @identifier _SafeStr_4000 = "_-31B"
 * @identifier _SafeStr_6649 = "_-a14"
 * @identifier _SafeStr_8345 = "_-M2M"
 * @identifier _SafeStr_8957 = "_-32i"
 * @identifier _SafeStr_9229 = "_-E5"
 * @identifier _SafeStr_9374 = "_-wT"
 * @identifier _SafeStr_9819 = "_-G2z"
 */
