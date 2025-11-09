package com.sulake.habbo.friendbar.landingview.widget
{
   import _SafePkg_158._SafeCls_1217;
   import _SafePkg_158._SafeCls_246;
   import _SafePkg_477._SafeCls_1149;
   import _SafePkg_477._SafeCls_1992;
   import _SafePkg_477._SafeCls_2103;
   import _SafePkg_477._SafeCls_2104;
   import _SafePkg_413._SafeCls_750;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.communication.messages.outgoing.quest._SafeCls_536;
   import com.sulake.habbo.friendbar.landingview.*;
   
   public class CommunityGoalHallOfFameWidget extends UserListWidget
   {
      
      private var _SafeStr_2158:_SafeCls_1992;
      
      private var _SafeStr_3104:String;
      
      public function CommunityGoalHallOfFameWidget(param1:HabboLandingView)
      {
         super(param1);
      }
      
      override public function initialize() : void
      {
         super.initialize();
         _SafeStr_3104 = landingView.getProperty("landing.view.dynamic.slot.6.conf");
      }
      
      override protected function registerMessageListeners() : void
      {
         landingView.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_1149(onCommunityGoalHallOfFame));
         landingView.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_750(onTimingCode));
      }
      
      override public function refresh() : void
      {
         landingView.send(new _SafeCls_1217(_SafeStr_3104));
      }
      
      override protected function get users() : Array
      {
         return _SafeStr_2158?.hof;
      }
      
      override protected function refreshPopup(param1:_SafeCls_2103, param2:_SafeCls_5986) : void
      {
         var _loc4_:_SafeCls_2104 = _SafeCls_2104(param1);
         param2.findChildByName("user_name_txt").caption = _loc4_.userName;
         landingView.localizationManager.registerParameter("landing.view.competition.hof.points","points","" + _loc4_.currentScore);
         param2.findChildByName("score_txt").caption = getText("landing.view.competition.hof.points");
         param2.findChildByName("rank_desc_txt").caption = getText("landing.view.competition.hof." + _SafeStr_2158.goalCode + ".rankdesc.leader");
      }
      
      override protected function getPopupXml() : String
      {
         return "competition_user_popup";
      }
      
      private function onCommunityGoalHallOfFame(param1:_SafeCls_1149) : void
      {
         _SafeStr_2158 = param1.getParser().data;
         refreshContent();
      }
      
      override protected function hasExtraLink() : Boolean
      {
         return landingView.getBoolean("landing.view.communitygoalhof.hasroomlink");
      }
      
      override protected function extraLinkClicked(param1:_SafeCls_2103) : void
      {
         landingView.send(new _SafeCls_246(_SafeStr_2158.goalCode,param1.userId));
      }
      
      private function onTimingCode(param1:_SafeCls_750) : void
      {
         var _loc2_:String = param1.getParser().code;
         if(param1.getParser().schedulingStr == _SafeStr_3104 && _loc2_ != "" && !disposed)
         {
            loadConfigurationOverrides(_loc2_);
            landingView.send(new _SafeCls_536(param1.getParser().code));
         }
      }
      
      private function loadConfigurationOverrides(param1:String) : void
      {
         var _loc6_:String = "landing.view." + param1 + ".avatarlist.yoffsets.array";
         if(landingView.propertyExists(_loc6_))
         {
            var _loc4_:Array = landingView.getProperty(_loc6_).split(",");
            var _loc3_:int = 0;
            while(0 < null.length)
            {
               null[0] = parseInt(null[0]);
               _loc3_++;
            }
            avatarOffsetsY = null;
         }
         var _loc5_:String = "landing.view." + param1 + ".avatarlist.widths.array";
         if(landingView.propertyExists(_loc5_))
         {
            _loc4_ = landingView.getProperty(_loc5_).split(",");
            _loc3_ = 0;
            while(0 < null.length)
            {
               null[0] = parseInt(null[0]);
               _loc3_++;
            }
            avatarContainerWidths = null;
         }
         var _loc2_:String = "landing.view." + param1 + ".avatarlist.startoffset";
         if(landingView.propertyExists(_loc2_))
         {
            startOffset = parseInt(landingView.getProperty(_loc2_));
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_246 = "_-x15"
 * @identifier _SafeCls_536 = "_-L1D"
 * @identifier _SafeCls_750 = "_-V1e"
 * @identifier _SafeCls_1149 = "_-81x"
 * @identifier _SafeCls_1217 = "_-P12"
 * @identifier _SafeCls_1992 = "_-92B"
 * @identifier _SafeCls_2103 = "_-E2N"
 * @identifier _SafeCls_2104 = "_-X2"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafePkg_158 = "_-HQ"
 * @identifier _SafePkg_413 = "_-UU"
 * @identifier _SafePkg_477 = "_-U1I"
 * @identifier _SafeStr_2158 = "_-G1A"
 * @identifier _SafeStr_3104 = "_-s1u"
 */
