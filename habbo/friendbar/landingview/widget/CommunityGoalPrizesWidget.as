package com.sulake.habbo.friendbar.landingview.widget
{
   import _SafePkg_164._SafeCls_723;
   import _SafePkg_477._SafeCls_705;
   import _SafePkg_477._SafeCls_1998;
   import _SafePkg_199._SafeCls_467;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.habbo.friendbar.landingview.*;
   import com.sulake.habbo.friendbar.landingview.interfaces.ILandingViewWidget;
   import com.sulake.habbo.friendbar.landingview.interfaces.ISettingsAwareWidget;
   import com.sulake.habbo.friendbar.landingview.layout.CommonWidgetSettings;
   import com.sulake.habbo.friendbar.landingview.layout.WidgetContainerLayout;
   import com.sulake.habbo.window.widgets._SafeCls_6167;
   
   public class CommunityGoalPrizesWidget implements ILandingViewWidget, ISettingsAwareWidget
   {
      
      private var _landingView:HabboLandingView;
      
      private var _container:_SafeCls_5986;
      
      private var _SafeStr_2158:_SafeCls_1998;
      
      private var _SafeStr_2519:String;
      
      public function CommunityGoalPrizesWidget(param1:HabboLandingView)
      {
         super();
         _landingView = param1;
      }
      
      public function get container() : _SafeCls_5959
      {
         return _container;
      }
      
      public function dispose() : void
      {
         _landingView = null;
         _container = null;
         _SafeStr_2158 = null;
      }
      
      public function initialize() : void
      {
         _container = _SafeCls_5986(_landingView.getXmlWindow("achievement_competition_prizes"));
         _landingView.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_467(onUserChange));
         _landingView.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_705(onCommunityGoalProgress));
         _landingView.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_723(onUserObject));
      }
      
      public function refresh() : void
      {
         refreshContent();
      }
      
      public function get disposed() : Boolean
      {
         return _landingView == null;
      }
      
      private function refreshContent() : void
      {
         if(_SafeStr_2158 == null)
         {
            _container.visible = false;
            return;
         }
         _container.visible = true;
         setPrizeRankLimits(1);
         setPrizeRankLimits(2);
         setPrizeRankLimits(3);
         _landingView.localizationManager.registerParameter(getCompetitionSpecificKey("yourrankinfo"),"points","" + _SafeStr_2158.personalContributionScore);
         _container.findChildByName("caption_txt").caption = getCompetitionSpecificText("caption");
         _container.findChildByName("info_txt").caption = getCompetitionSpecificText("info");
         _container.findChildByName("reward_name_txt").caption = getCompetitionSpecificText("rewardname");
         _container.findChildByName("reward_info_txt").caption = getCompetitionSpecificText("rewardinfo");
         _container.findChildByName("rank_1_txt").caption = getCompetitionSpecificText("rank1");
         _container.findChildByName("rank_2_txt").caption = getCompetitionSpecificText("rank2");
         _container.findChildByName("rank_3_txt").caption = getCompetitionSpecificText("rank3");
         _container.findChildByName("user_rank_border").visible = !_SafeStr_2158.hasGoalExpired || _SafeStr_2158.personalContributionRank > 0;
         var _loc1_:String = _SafeStr_2158.hasGoalExpired ? "yourfinalrank" : (_SafeStr_2158.personalContributionRank > 0 ? "yourrank" : "youarenotranked");
         _landingView.localizationManager.registerParameter(getKey(_loc1_),"rank","" + _SafeStr_2158.personalContributionRank);
         _container.findChildByName("user_rank_txt").caption = getText(_loc1_);
         _container.findChildByName("user_rank_info_txt").visible = !_SafeStr_2158.hasGoalExpired;
         _container.findChildByName("user_rank_info_txt").caption = getCompetitionSpecificText(_SafeStr_2158.personalContributionRank > 0 ? "yourrankinfo" : "youarenotrankedinfo");
         IStaticBitmapWrapperWindow(_container.findChildByName("reward_image")).assetUri = "${image.library.url}reception/" + _SafeStr_2158.goalCode + "Reward.png";
      }
      
      private function setPrizeRankLimits(param1:int) : void
      {
         var _loc4_:int = 0;
         _loc4_ = 0;
         var _loc5_:int = 1;
         _loc4_ = 0;
         while(_loc4_ < param1)
         {
            _loc5_ += resolveStartRank(param1 - _loc4_);
            _loc4_++;
         }
         var _loc3_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < param1)
         {
            _loc3_ += resolveEndRank(param1 - _loc4_);
            _loc4_++;
         }
         var _loc6_:String = _loc5_ == _loc3_ ? getKey("rank") : getKey("ranks");
         var _loc2_:* = _landingView.localizationManager.getLocalizationWithParams(_loc6_,"","start",_loc5_,"end",_loc3_);
         _container.findChildByName("rank_" + param1 + "_info_txt").caption = _loc2_;
      }
      
      private function resolveStartRank(param1:int) : int
      {
         return _SafeStr_2158.rewardUserLimits[param1 - 2];
      }
      
      private function resolveEndRank(param1:int) : int
      {
         return _SafeStr_2158.rewardUserLimits[param1 - 1];
      }
      
      private function onCommunityGoalProgress(param1:_SafeCls_705) : void
      {
         _SafeStr_2158 = param1.getParser().data;
         refreshContent();
      }
      
      private function getKey(param1:String) : String
      {
         return "landing.view.competition.prizes." + param1;
      }
      
      private function getCompetitionSpecificKey(param1:String) : String
      {
         var _loc2_:String = getKey(_SafeStr_2158.goalCode + "." + param1);
         _SafeCls_48.log("foobar: " + _loc2_);
         return _loc2_;
      }
      
      private function getCompetitionSpecificText(param1:String) : String
      {
         var _loc2_:String = getCompetitionSpecificKey(param1);
         return "${" + _loc2_ + "}";
      }
      
      private function getText(param1:String) : String
      {
         var _loc2_:String = getKey(param1);
         return "${" + _loc2_ + "}";
      }
      
      private function onUserObject(param1:_SafeCls_723) : void
      {
         _SafeStr_2519 = param1.getParser().figure;
         refreshAvatarInfo();
      }
      
      private function onUserChange(param1:_SafeCls_467) : void
      {
         if(param1 != null && param1.id == -1)
         {
            _SafeStr_2519 = param1.figure;
            refreshAvatarInfo();
         }
      }
      
      private function refreshAvatarInfo() : void
      {
         var _loc1_:_SafeCls_6062 = _SafeCls_6062(_container.findChildByName("avatar_image"));
         var _loc2_:_SafeCls_6167 = _SafeCls_6167(_loc1_.widget);
         _loc2_.figure = _SafeStr_2519;
      }
      
      public function set settings(param1:CommonWidgetSettings) : void
      {
         WidgetContainerLayout.applyCommonWidgetSettings(_container,param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_467 = "_-JI"
 * @identifier _SafeCls_705 = "_-O1T"
 * @identifier _SafeCls_723 = "_-51O"
 * @identifier _SafeCls_1998 = "_-y1r"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6167 = "_-AY"
 * @identifier _SafePkg_164 = "_-M1b"
 * @identifier _SafePkg_199 = "_-k1T"
 * @identifier _SafePkg_477 = "_-U1I"
 * @identifier _SafeStr_2158 = "_-G1A"
 * @identifier _SafeStr_2519 = "_-81N"
 */
