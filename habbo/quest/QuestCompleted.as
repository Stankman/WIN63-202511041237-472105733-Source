package com.sulake.habbo.quest
{
   import _SafePkg_477._SafeCls_2039;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.communication.messages.outgoing.quest._SafeCls_746;
   import com.sulake.habbo.communication.messages.outgoing.quest._SafeCls_618;
   
   public class QuestCompleted implements _SafeCls_47
   {
      
      private static const _SafeStr_10618:int = 2000;
      
      private static const TEXT_HEIGHT_SPACING:int = 5;
      
      private static const MIN_DESC_HEIGHT:int = 31;
      
      private var _window:_SafeCls_6138;
      
      private var _questEngine:HabboQuestEngine;
      
      private var _SafeStr_2678:_SafeCls_2039;
      
      private var _SafeStr_7541:Animation;
      
      private var _SafeStr_8059:int;
      
      public function QuestCompleted(param1:HabboQuestEngine)
      {
         super();
         _questEngine = param1;
      }
      
      public function dispose() : void
      {
         _questEngine = null;
         _SafeStr_2678 = null;
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_7541)
         {
            _SafeStr_7541.dispose();
            _SafeStr_7541 = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _window == null;
      }
      
      public function onQuest(param1:_SafeCls_2039) : void
      {
         close();
      }
      
      public function onQuestCancelled() : void
      {
         close();
      }
      
      public function onQuestCompleted(param1:_SafeCls_2039, param2:Boolean) : void
      {
         if(param2)
         {
            prepare(param1);
            _SafeStr_8059 = 2000;
         }
      }
      
      private function close() : void
      {
         if(_window)
         {
            _window.visible = false;
         }
      }
      
      private function onNextQuest(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _window.visible = false;
         _questEngine.questController.questDetails.openForNextQuest = _questEngine.getBoolean("questing.showDetailsForNextQuest");
         _questEngine.send(new _SafeCls_618());
      }
      
      private function onMoreQuests(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _window.visible = false;
            _questEngine.questController.questsList.setOpenOnQuestsEvent();
            _questEngine.send(new _SafeCls_746());
         }
      }
      
      public function prepare(param1:_SafeCls_2039) : void
      {
         _SafeStr_2678 = param1;
         if(_window == null)
         {
            _window = _SafeCls_6138(_questEngine.getXmlWindow("QuestCompletedDialog"));
            _window.findChildByTag("close").procedure = onNextQuest;
            _window.findChildByName("next_quest_button").procedure = onNextQuest;
            _window.findChildByName("more_quests_button").procedure = onMoreQuests;
            _window.findChildByName("catalog_link_region").procedure = onCatalogLink;
            _SafeStr_7541 = _questEngine.getTwinkleAnimation(_window);
         }
         _window.findChildByName("catalog_link_txt").caption = _questEngine.localization.getLocalizationWithParams("quests.completed.cataloglink","","currencyname",_questEngine.catalog.getActivityPointName(_SafeStr_2678.activityPointType));
         var _loc2_:String = "quests.completed.reward";
         _questEngine.localization.registerParameter(_loc2_,"amount",_SafeStr_2678.rewardCurrencyAmount.toString());
         _questEngine.localization.registerParameter(_loc2_,"currencyname",_questEngine.catalog.getActivityPointName(_SafeStr_2678.activityPointType));
         _window.findChildByName("reward_txt").caption = _questEngine.localization.getLocalization(_loc2_,_loc2_);
         _window.findChildByName("reward_txt").visible = _SafeStr_2678.activityPointType >= 0 && _SafeStr_2678.rewardCurrencyAmount > 0;
         _window.visible = false;
         _window.findChildByName("congrats_txt").caption = _questEngine.localization.getLocalization(_SafeStr_2678.lastQuestInCampaign ? "quests.completed.campaign.caption" : "quests.completed.quest.caption");
         _window.findChildByName("more_quests_button").visible = _SafeStr_2678.lastQuestInCampaign;
         _window.findChildByName("campaign_reward_icon").visible = _SafeStr_2678.lastQuestInCampaign;
         _window.findChildByName("catalog_link_region").visible = !_SafeStr_2678.lastQuestInCampaign && _SafeStr_2678.rewardCurrencyAmount > 0;
         _window.findChildByName("next_quest_button").visible = !_SafeStr_2678.lastQuestInCampaign;
         _window.findChildByName("reward_icon").visible = !_SafeStr_2678.lastQuestInCampaign;
         _window.findChildByName("campaign_reward_icon").visible = _SafeStr_2678.lastQuestInCampaign;
         _window.findChildByName("campaign_pic_bitmap").visible = _SafeStr_2678.lastQuestInCampaign;
         setWindowTitle(_SafeStr_2678.lastQuestInCampaign ? "quests.completed.campaign.title" : "quests.completed.quest.title");
         _questEngine.setupCampaignImage(_window,param1,_SafeStr_2678.lastQuestInCampaign);
         var _loc5_:ITextWindow = ITextWindow(_window.findChildByName("desc_txt"));
         var _loc3_:int = int(_loc5_.height);
         setDesc(_SafeStr_2678.getQuestLocalizationKey() + ".completed");
         _loc5_.height = Math.max(31,_loc5_.textHeight + 5);
         var _loc4_:int = _loc5_.height - _loc3_;
         _window.height += _loc4_;
      }
      
      private function setWindowTitle(param1:String) : void
      {
         _questEngine.localization.registerParameter(param1,"category",_questEngine.getCampaignName(_SafeStr_2678));
         _window.caption = _questEngine.localization.getLocalization(param1,param1);
      }
      
      private function setDesc(param1:String) : void
      {
         _window.findChildByName("desc_txt").caption = _questEngine.localization.getLocalization(param1,param1);
      }
      
      private function onCatalogLink(param1:_SafeCls_5966, param2:_SafeCls_5959 = null) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _questEngine.openCatalog(_SafeStr_2678);
         }
      }
      
      public function update(param1:uint) : void
      {
         if(_SafeStr_8059 > 0)
         {
            _SafeStr_8059 -= param1;
            if(_SafeStr_8059 < 1)
            {
               _window.center();
               _window.visible = true;
               _window.activate();
               if(_SafeStr_2678.lastQuestInCampaign)
               {
                  _SafeStr_7541.restart();
               }
               else
               {
                  _SafeStr_7541.stop();
               }
            }
         }
         if(_SafeStr_7541 != null)
         {
            _SafeStr_7541.update(param1);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_618 = "_-tk"
 * @identifier _SafeCls_746 = "_-S1E"
 * @identifier _SafeCls_2039 = "_-A2l"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafePkg_477 = "_-U1I"
 * @identifier _SafeStr_2678 = "_-ct"
 * @identifier _SafeStr_7541 = "_-B2S"
 * @identifier _SafeStr_8059 = "_-hQ"
 * @identifier _SafeStr_10618 = "_-1Z"
 */
