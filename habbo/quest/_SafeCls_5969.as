package com.sulake.habbo.quest
{
   import _SafePkg_629._SafeCls_628;
   import _SafePkg_629._SafeCls_1049;
   import _SafePkg_629._SafeCls_1329;
   import _SafePkg_162._SafeCls_1269;
   import _SafePkg_1699._SafeCls_1816;
   import _SafePkg_1699._SafeCls_1887;
   import _SafePkg_1699._SafeCls_1940;
   import _SafePkg_359._SafeCls_1090;
   import _SafePkg_359._SafeCls_1218;
   import _SafePkg_359._SafeCls_657;
   import _SafePkg_1364._SafeCls_1381;
   import _SafePkg_164._SafeCls_633;
   import _SafePkg_477._SafeCls_1186;
   import _SafePkg_477._SafeCls_1206;
   import _SafePkg_477._SafeCls_1106;
   import _SafePkg_477._SafeCls_1223;
   import _SafePkg_477._SafeCls_476;
   import _SafePkg_413._SafeCls_539;
   import _SafePkg_413._SafeCls_870;
   import _SafePkg_1398._SafeCls_1552;
   import _SafePkg_447._SafeCls_707;
   import _SafePkg_1732._SafeCls_1731;
   import _SafePkg_1732._SafeCls_1735;
   import _SafePkg_1732._SafeCls_1836;
   import _SafePkg_199._SafeCls_462;
   import _SafePkg_199._SafeCls_674;
   import _SafePkg_199._SafeCls_281;
   import _SafePkg_199._SafeCls_953;
   import _SafePkg_172._SafeCls_816;
   import _SafePkg_296._SafeCls_1158;
   import _SafePkg_232._SafeCls_292;
   import _SafePkg_232._SafeCls_408;
   import _SafePkg_232._SafeCls_627;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window.utils._SafeCls_5964;
   import com.sulake.habbo.catalog.purse._SafeCls_6093;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.communication.messages.parser.quest._SafeCls_1849;
   import com.sulake.habbo.communication.messages.parser.quest._SafeCls_1909;
   import com.sulake.habbo.communication.messages.parser.quest._SafeCls_1714;
   import com.sulake.habbo.communication.messages.parser.quest._SafeCls_1512;
   import com.sulake.habbo.communication.messages.parser.quest._SafeCls_1546;
   import com.sulake.habbo.quest.events.QuestCompletedEvent;
   import com.sulake.habbo.quest.events.QuestsListEvent;
   import flash.utils.Dictionary;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_5969 implements _SafeCls_47
   {
      
      private var _questEngine:HabboQuestEngine;
      
      private var _SafeStr_9252:_SafeCls_5964;
      
      private var _SafeStr_2472:Boolean = false;
      
      public function _SafeCls_5969(param1:HabboQuestEngine)
      {
         super();
         _questEngine = param1;
         var _loc2_:_SafeCls_59 = _questEngine.communication;
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_627(onActivityPointsNotification));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_1106(onQuests));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_1206(onQuestCancelled));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_462(onFurnisChanged));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_1218(onAchievementResolutionCompleted));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_408(onActivityPoints));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_707(onRoomSettingsSaved));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_1090(onAchievementResolutions));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_281(onFurnisChanged));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_633(onIsFirstLoginOfDay));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_1186(onQuest));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_292(onLevelUp));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_1223(onQuestCompleted));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_628(onAchievements));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_476(onSeasonalQuests));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_657(onAchievementResolutionProgress));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_1049(onAchievement));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_1329(onAchievementsScore));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_539(onCompetitionVotingInfo));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_953(onFurnisChanged));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_816(onRoomExit));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_870(onCompetitionEntrySubmitResult));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_674(onRoomEnter));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_1269(onSubscriptionUserInfoEvent));
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      private function onQuestCompleted(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1714 = (param1 as _SafeCls_1223).getParser();
         _SafeCls_48.log("Quest Completed: " + _loc2_.questData.campaignCode + " quest: " + _loc2_.questData.id);
         _questEngine.questController.onQuestCompleted(_loc2_.questData,_loc2_.showDialog);
         if(_questEngine.isSeasonalQuest(_loc2_.questData))
         {
            _questEngine.events.dispatchEvent(new QuestCompletedEvent("qce_seasonal",_loc2_.questData));
         }
      }
      
      private function onQuestCancelled(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1849 = _SafeCls_1206(param1).getParser();
         _SafeCls_48.log("Quest Cancelled: " + _loc2_.quest.id);
         _questEngine.questController.onQuestCancelled(_loc2_.quest.campaignChainCode);
         if(_loc2_.expired)
         {
            _questEngine.windowManager.alert("${quests.expired.title}","${quests.expired.body}",0,null);
         }
      }
      
      private function onQuests(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1546 = (param1 as _SafeCls_1106).getParser();
         _SafeCls_48.log("Got Quests: " + _loc2_.quests + ", " + _loc2_.openWindow);
         _questEngine.events.dispatchEvent(new QuestsListEvent("qu_quests",_loc2_.quests,_loc2_.openWindow));
      }
      
      private function onSeasonalQuests(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1909 = (param1 as _SafeCls_476).getParser();
         _SafeCls_48.log("Got seasonal Quests: " + _loc2_.quests);
         _questEngine.events.dispatchEvent(new QuestsListEvent("qe_quests_seasonal",_loc2_.quests,true));
      }
      
      private function onQuest(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1512 = (param1 as _SafeCls_1186).getParser();
         _SafeCls_48.log("Got Quest: " + _loc2_.quest);
         _questEngine.questController.onQuest(_loc2_.quest);
      }
      
      public function dispose() : void
      {
         if(_SafeStr_9252)
         {
            _SafeStr_9252.dispose();
            _SafeStr_9252 = null;
         }
         _SafeStr_2472 = true;
      }
      
      private function onRoomEnter(param1:_SafeCls_674) : void
      {
         _questEngine.roomCompetitionController.onRoomEnter(param1);
         _questEngine.currentlyInRoom = true;
      }
      
      private function onRoomExit(param1:IMessageEvent) : void
      {
         _questEngine.questController.onRoomExit();
         _questEngine.achievementController.onRoomExit();
         _questEngine.roomCompetitionController.onRoomExit();
         _questEngine.currentlyInRoom = false;
      }
      
      private function onFurnisChanged(param1:IMessageEvent) : void
      {
         _questEngine.roomCompetitionController.onContextChanged();
      }
      
      private function onRoomSettingsSaved(param1:IMessageEvent) : void
      {
         _questEngine.roomCompetitionController.onContextChanged();
      }
      
      private function onAchievements(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_628 = param1 as _SafeCls_628;
         var _loc3_:_SafeCls_1836 = _loc2_.getParser() as _SafeCls_1836;
         _questEngine.achievementController.onAchievements(_loc3_.achievements,_loc3_.defaultCategory);
      }
      
      private function onAchievementResolutions(param1:_SafeCls_1090) : void
      {
         var _loc2_:_SafeCls_1816 = param1.getParser();
         _questEngine.achievementsResolutionController.onResolutionAchievements(_loc2_.stuffId,_loc2_.achievements,_loc2_.endTime);
      }
      
      private function onAchievementResolutionProgress(param1:_SafeCls_657) : void
      {
         var _loc2_:_SafeCls_1940 = param1.getParser();
         _questEngine.achievementsResolutionController.onResolutionProgress(_loc2_.stuffId,_loc2_.achievementId,_loc2_.requiredLevelBadgeCode,_loc2_.userProgress,_loc2_.totalProgress,_loc2_.endTime);
      }
      
      private function onAchievementResolutionCompleted(param1:_SafeCls_1218) : void
      {
         var _loc2_:_SafeCls_1887 = param1.getParser();
         _questEngine.achievementsResolutionController.onResolutionCompleted(_loc2_.badgeCode,_loc2_.stuffCode);
      }
      
      private function onAchievement(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1049 = param1 as _SafeCls_1049;
         var _loc3_:_SafeCls_1735 = _loc2_.getParser() as _SafeCls_1735;
         _questEngine.achievementController.onAchievement(_loc3_.achievement);
         _questEngine.achievementsResolutionController.onAchievement(_loc3_.achievement);
      }
      
      private function onAchievementsScore(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1329 = param1 as _SafeCls_1329;
         var _loc3_:_SafeCls_1731 = _loc2_.getParser() as _SafeCls_1731;
         _questEngine.localization.registerParameter("achievements.categories.score","score",_loc3_.score.toString());
      }
      
      private function onLevelUp(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_292 = param1 as _SafeCls_292;
         var _loc3_:_SafeCls_1552 = _loc2_.getParser();
         var _loc4_:String = _questEngine.localization.getBadgeBaseName(_loc3_.data.badgeCode);
         _questEngine.send(new _SafeCls_1158("Achievements",_loc4_,"Leveled","",_loc3_.data.level));
         _questEngine.achievementsResolutionController.onLevelUp(_loc3_.data);
      }
      
      private function onIsFirstLoginOfDay(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1381 = (param1 as _SafeCls_633).getParser();
         _questEngine.setIsFirstLoginOfDay(_loc2_.isFirstLoginOfDay);
      }
      
      private function onCompetitionEntrySubmitResult(param1:_SafeCls_870) : void
      {
         _questEngine.roomCompetitionController.onCompetitionEntrySubmitResult(param1);
      }
      
      private function onCompetitionVotingInfo(param1:_SafeCls_539) : void
      {
         _questEngine.roomCompetitionController.onCompetitionVotingInfo(param1);
      }
      
      private function onSubscriptionUserInfoEvent(param1:_SafeCls_1269) : void
      {
         if(param1.getParser().isVIP && param1.getParser().responseType == 2)
         {
            _questEngine.roomCompetitionController.sendRoomCompetitionInit();
         }
      }
      
      private function onActivityPoints(param1:IMessageEvent) : void
      {
         var _loc3_:Dictionary = _SafeCls_408(param1).points;
         for each(var _loc4_ in _SafeCls_6093.values())
         {
            _questEngine.questController.onActivityPoints(_loc4_,0);
         }
         for(var _loc2_ in _loc3_)
         {
            _questEngine.questController.onActivityPoints(int(_loc2_),_loc3_[_loc2_]);
         }
      }
      
      private function onActivityPointsNotification(param1:_SafeCls_627) : void
      {
         _questEngine.questController.onActivityPoints(param1.type,param1.amount);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_281 = "_-u1W"
 * @identifier _SafeCls_292 = "_-81A"
 * @identifier _SafeCls_408 = "_-M2m"
 * @identifier _SafeCls_462 = "_-B1g"
 * @identifier _SafeCls_476 = "_-s19"
 * @identifier _SafeCls_539 = "_-E19"
 * @identifier _SafeCls_627 = "_-O25"
 * @identifier _SafeCls_628 = "_-31w"
 * @identifier _SafeCls_633 = "_-bF"
 * @identifier _SafeCls_657 = "_-f1J"
 * @identifier _SafeCls_674 = "_-f1e"
 * @identifier _SafeCls_707 = "_-h1k"
 * @identifier _SafeCls_816 = "_-41H"
 * @identifier _SafeCls_870 = "_-hc"
 * @identifier _SafeCls_953 = "_-xN"
 * @identifier _SafeCls_1049 = "_-7M"
 * @identifier _SafeCls_1090 = "_-91K"
 * @identifier _SafeCls_1106 = "_-M2u"
 * @identifier _SafeCls_1158 = "_-q1Q"
 * @identifier _SafeCls_1186 = "_-9r"
 * @identifier _SafeCls_1206 = "_-F1l"
 * @identifier _SafeCls_1218 = "_-Z1i"
 * @identifier _SafeCls_1223 = "_-p1a"
 * @identifier _SafeCls_1269 = "_-N1r"
 * @identifier _SafeCls_1329 = "_-R"
 * @identifier _SafeCls_1381 = "_-W14"
 * @identifier _SafeCls_1512 = "_-p1L"
 * @identifier _SafeCls_1546 = "_-q1s"
 * @identifier _SafeCls_1552 = "_-A1"
 * @identifier _SafeCls_1714 = "_-aL"
 * @identifier _SafeCls_1731 = "_-5v"
 * @identifier _SafeCls_1735 = "_-C6"
 * @identifier _SafeCls_1816 = "_-UG"
 * @identifier _SafeCls_1836 = "_-n7"
 * @identifier _SafeCls_1849 = "_-B1W"
 * @identifier _SafeCls_1887 = "_-q1u"
 * @identifier _SafeCls_1909 = "_-Hd"
 * @identifier _SafeCls_1940 = "_-ut"
 * @identifier _SafeCls_5964 = "_-H1p"
 * @identifier _SafeCls_5969 = "_-J1P"
 * @identifier _SafeCls_6093 = "_-z11"
 * @identifier _SafePkg_162 = "_-529"
 * @identifier _SafePkg_164 = "_-M1b"
 * @identifier _SafePkg_172 = "_-l18"
 * @identifier _SafePkg_199 = "_-k1T"
 * @identifier _SafePkg_232 = "_-x9"
 * @identifier _SafePkg_296 = "_-x1E"
 * @identifier _SafePkg_359 = "_-J8"
 * @identifier _SafePkg_413 = "_-UU"
 * @identifier _SafePkg_447 = "_-e19"
 * @identifier _SafePkg_477 = "_-U1I"
 * @identifier _SafePkg_629 = "_-31b"
 * @identifier _SafePkg_1364 = "_-K1A"
 * @identifier _SafePkg_1398 = "_-Vr"
 * @identifier _SafePkg_1699 = "_-81z"
 * @identifier _SafePkg_1732 = "_-jo"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_9252 = "_-O1E"
 */
