package com.sulake.habbo.friendbar.landingview.widget
{
   import _SafePkg_1056._SafeCls_1055;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   
   public class CommunityGoalVsModeWidgetWithVoting extends CommunityGoalVsModeWidget
   {
      
      private var _SafeStr_8473:_SafeCls_5959;
      
      private var _SafeStr_8384:_SafeCls_5959;
      
      private var _SafeStr_3798:String;
      
      public function CommunityGoalVsModeWidgetWithVoting(param1:HabboLandingView)
      {
         super(param1,true);
      }
      
      override public function initialize() : void
      {
         super.initialize();
         _SafeStr_8473 = _SafeStr_6649.findChildByName("community_vote_one_button");
         _SafeStr_8473.procedure = onVoteOptionOneClick;
         _SafeStr_8384 = _SafeStr_6649.findChildByName("community_vote_two_button");
         _SafeStr_8384.procedure = onVoteOptionTwoClick;
         _landingView.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_1055(onInfo));
      }
      
      override public function refresh() : void
      {
         super.refresh();
         if(communityProgress != null)
         {
            if(_SafeStr_8473 != null)
            {
               _SafeStr_8473.visible = communityProgress.personalContributionScore == 0;
            }
            if(_SafeStr_8384 != null)
            {
               _SafeStr_8384.visible = communityProgress.personalContributionScore == 0;
            }
         }
      }
      
      private function onVoteOptionOneClick(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            hideVoteButtons();
            _landingView.communityGoalVote(1);
            _landingView.tracking.trackGoogle("landingView","click_voteoption_one");
         }
      }
      
      private function onVoteOptionTwoClick(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            hideVoteButtons();
            _landingView.communityGoalVote(2);
            _landingView.tracking.trackGoogle("landingView","click_voteoption_two");
         }
      }
      
      private function onInfo(param1:_SafeCls_1055) : void
      {
         if(param1.getParser().acknowledged)
         {
            hideVoteButtons();
         }
      }
      
      private function hideVoteButtons() : void
      {
         _SafeStr_8473.visible = false;
         _SafeStr_8384.visible = false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1055 = "_-61p"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafePkg_1056 = "_-H2v"
 * @identifier _SafeStr_3798 = "_-B1E"
 * @identifier _SafeStr_6649 = "_-a14"
 * @identifier _SafeStr_8384 = "_-v1j"
 * @identifier _SafeStr_8473 = "_-80"
 */
