package com.sulake.habbo.quest
{
   import _SafePkg_477._SafeCls_2039;
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IScrollbarWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_5964;
   import com.sulake.habbo.communication.messages.outgoing.quest._SafeCls_1181;
   import com.sulake.habbo.communication.messages.outgoing.quest._SafeCls_630;
   import com.sulake.habbo.quest.events.QuestsListEvent;
   import com.sulake.habbo.utils.FriendlyTime;
   import com.sulake.habbo.utils.WindowToggle;
   import flash.display.BitmapData;
   
   public class QuestsList implements _SafeCls_47
   {
      
      private static const COL_SPACING:int = 5;
      
      private static const QUEST_LIST_SPACING:int = 10;
      
      private static const CANCEL_LINK_OFFSET_FROM_RIGHT:int = 10;
      
      private static const COMPLETION_TEXT_OFFSET_FROM_BOTTOM:int = 30;
      
      private var _questEngine:HabboQuestEngine;
      
      private var _window:_SafeCls_6138;
      
      private var _SafeStr_2134:IItemListWindow;
      
      private var _SafeStr_8569:ITextWindow;
      
      private var _SafeStr_8689:_SafeCls_5973;
      
      private var _SafeStr_7239:IScrollbarWindow;
      
      private var _SafeStr_9060:Boolean = true;
      
      private var _SafeStr_8925:Boolean;
      
      private var _SafeStr_7040:WindowToggle;
      
      private var _SafeStr_2890:Array = [];
      
      private var _msecsToRefresh:int = 1000;
      
      private var _SafeStr_8862:Boolean = false;
      
      public function QuestsList(param1:HabboQuestEngine)
      {
         super();
         _questEngine = param1;
         _questEngine.events.addEventListener("qu_quests",onQuestsEvent);
      }
      
      public function dispose() : void
      {
         if(_questEngine)
         {
            _questEngine.events.removeEventListener("qu_quests",onQuestsEvent);
            _questEngine = null;
         }
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_7040)
         {
            _SafeStr_7040.dispose();
            _SafeStr_7040 = null;
         }
         _SafeStr_2134 = null;
         _SafeStr_7239 = null;
         _SafeStr_2890 = null;
         _SafeStr_8569 = null;
         _SafeStr_8689 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _questEngine == null;
      }
      
      public function isVisible() : Boolean
      {
         return _window && _window.visible;
      }
      
      public function close() : void
      {
         if(_window)
         {
            _window.visible = false;
         }
      }
      
      public function onRoomExit() : void
      {
         this.close();
      }
      
      public function setOpenOnQuestsEvent() : void
      {
         _SafeStr_8862 = true;
      }
      
      public function onToolbarClick() : void
      {
         setOpenOnQuestsEvent();
         if(!_window)
         {
            _questEngine.requestQuests();
            return;
         }
         if(!_SafeStr_7040 || _SafeStr_7040.disposed)
         {
            _SafeStr_7040 = new WindowToggle(_window,_window.desktop,_questEngine.requestQuests,close);
         }
         _SafeStr_7040.toggle();
         _SafeStr_9060 = false;
      }
      
      private function onQuestsEvent(param1:QuestsListEvent) : void
      {
         var _loc2_:Boolean = _SafeStr_8862;
         _SafeStr_8862 = false;
         this.onQuests(param1.quests,_loc2_);
      }
      
      private function onQuests(param1:Array, param2:Boolean) : void
      {
         _SafeStr_2890 = [];
         var _loc3_:_SafeCls_2039 = null;
         for each(_loc3_ in param1)
         {
            if(!_questEngine.isSeasonalQuest(_loc3_))
            {
               _SafeStr_2890.push(_loc3_);
            }
         }
         if(!this.isVisible() && !param2)
         {
            return;
         }
         refresh(false);
         this._window.visible = true;
         this._window.activate();
         _SafeStr_8925 = false;
         for each(_loc3_ in param1)
         {
            if(_loc3_.accepted)
            {
               _SafeStr_8925 = true;
            }
         }
      }
      
      private function refresh(param1:Boolean) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Boolean = false;
         prepareWindow();
         _SafeStr_2134.autoArrangeItems = false;
         _loc3_ = 0;
         while(true)
         {
            if(_loc3_ < _SafeStr_2890.length)
            {
               refreshEntry(true,_loc3_,_SafeStr_2890[_loc3_],param1);
            }
            else
            {
               _loc2_ = refreshEntry(false,_loc3_,null,param1);
               if(_loc2_)
               {
                  break;
               }
            }
            _loc3_++;
         }
         _SafeStr_2134.autoArrangeItems = true;
      }
      
      private function prepareWindow() : void
      {
         if(this._window != null)
         {
            return;
         }
         _window = _SafeCls_6138(_questEngine.getXmlWindow("Quests"));
         _window.findChildByTag("close").procedure = onWindowClose;
         _SafeStr_2134 = IItemListWindow(_window.findChildByName("quest_list"));
         _SafeStr_7239 = IScrollbarWindow(_window.findChildByName("scroller"));
         _SafeStr_8569 = ITextWindow(_window.findChildByName("hc_info_text"));
         _SafeStr_8689 = _SafeCls_5973(_window.findChildByName("get_hc_btn"));
         _window.center();
         _SafeStr_2134.spacing = 10;
         setupHcDoubleDucketsInfo();
      }
      
      private function setupHcDoubleDucketsInfo() : void
      {
         var _loc1_:Boolean = _questEngine.sessionDataManager.hasClub;
         if(_loc1_)
         {
            _SafeStr_8569.text = _questEngine.localization.getLocalization("hc.has.double_duckets.info","You get double duckets as you are an HC member!");
         }
         else
         {
            _SafeStr_8569.text = _questEngine.localization.getLocalization("hc.get.double_duckets.info","Get HC membership to gain double duckets!");
         }
         _SafeStr_8689.visible = !_loc1_;
         _SafeStr_8689.addEventListener("WME_CLICK",onClickGetHc);
      }
      
      private function refreshEntry(param1:Boolean, param2:int, param3:_SafeCls_2039, param4:Boolean) : Boolean
      {
         var _loc6_:_SafeCls_5986 = _SafeCls_5986(_SafeStr_2134.getListItemAt(param2));
         if(_loc6_ == null)
         {
            if(!param1)
            {
               return true;
            }
            _loc6_ = createListEntry(onAcceptQuest,onCancelQuest);
            _SafeStr_2134.addListItem(_loc6_);
         }
         if(param1)
         {
            if(param4)
            {
               refreshDelay(_loc6_,param3);
            }
            else
            {
               refreshEntryDetails(_loc6_,param3);
            }
            if(param3.isSeasonal)
            {
               var _loc5_:Boolean = refreshTimeLeft(_loc6_,param3);
               if(!_loc5_ && param3.accepted)
               {
                  _questEngine.send(new _SafeCls_1181(param3.id));
               }
               _loc6_.visible = false;
            }
            else
            {
               _loc6_.visible = true;
            }
         }
         else
         {
            _loc6_.visible = false;
         }
         return false;
      }
      
      public function createListEntry(param1:Function, param2:Function) : _SafeCls_5986
      {
         var _loc3_:_SafeCls_5986 = _SafeCls_5986(_questEngine.getXmlWindow("QuestEntry"));
         var _loc6_:_SafeCls_5986 = _SafeCls_5986(_questEngine.getXmlWindow("Campaign"));
         var _loc9_:_SafeCls_5986 = _SafeCls_5986(_questEngine.getXmlWindow("Quest"));
         var _loc5_:_SafeCls_5986 = _SafeCls_5986(_questEngine.getXmlWindow("EntryArrows"));
         var _loc8_:_SafeCls_5986 = _SafeCls_5986(_questEngine.getXmlWindow("CampaignCompleted"));
         _loc3_.addChild(_loc6_);
         _loc3_.addChild(_loc9_);
         _loc3_.addChild(_loc8_);
         _loc3_.addChild(_loc5_);
         _loc9_.findChildByName("accept_button").procedure = param1;
         _loc9_.findChildByName("cancel_region").procedure = param2;
         _loc3_.findChildByName("hint_txt").visible = false;
         _loc3_.findChildByName("link_region").visible = false;
         var _loc7_:_SafeCls_5959 = _loc3_.findChildByName("cancel_region");
         var _loc4_:_SafeCls_5959 = _loc3_.findChildByName("cancel_txt");
         _loc7_.width = _loc4_.width;
         _loc7_.x = _loc9_.width - _loc7_.width - 10;
         _loc9_.x = _loc6_.x + _loc6_.width + 5;
         _loc3_.width = _loc9_.x + _loc9_.width;
         _loc8_.x = _loc9_.x;
         setEntryHeight(_loc3_);
         return _loc3_;
      }
      
      public function setEntryHeight(param1:_SafeCls_5986) : void
      {
         var _loc5_:_SafeCls_5986 = _SafeCls_5986(param1.findChildByName("campaign_container"));
         var _loc6_:_SafeCls_5986 = _SafeCls_5986(param1.findChildByName("quest_container"));
         var _loc4_:_SafeCls_5986 = _SafeCls_5986(param1.findChildByName("entry_arrows_cont"));
         _loc5_.height = _loc6_.height;
         param1.height = _loc6_.height;
         _loc4_.x = _loc5_.x + _loc5_.width - 2;
         _loc4_.y = Math.floor((_loc5_.height - _loc4_.height) / 2) + 1;
         _loc5_.findChildByName("completion_txt").y = _loc5_.height - 30;
         var _loc3_:_SafeCls_5959 = _loc5_.findChildByName("bg_bottom");
         _loc3_.height = Math.floor((_loc5_.height - 2 * 2) / 2);
         _loc3_.y = 2 + _loc3_.height;
      }
      
      public function refreshEntryDetails(param1:_SafeCls_5986, param2:_SafeCls_2039) : void
      {
         var _loc3_:_SafeCls_5959 = param1.findChildByName("campaign_header_txt");
         _loc3_.caption = _questEngine.getCampaignName(param2);
         _loc3_.y = _loc3_.height <= 17 ? 12 : 2;
         param1.findChildByName("completion_txt").caption = param2.completedQuestsInCampaign + "/" + param2.questCountInCampaign;
         _questEngine.setupCampaignImage(param1,param2,true);
         setColor(param1,"bg",param2.accepted,4290944315,4284769380);
         setColor(param1,"bg_top",param2.accepted,4294956936,4290427578);
         setColor(param1,"bg_bottom",param2.accepted,4294952792,4289440683);
         param1.findChildByName("completion_bg_red_bitmap").visible = !param2.completedCampaign && param2.completedQuestsInCampaign < 1;
         param1.findChildByName("completion_bg_blue_bitmap").visible = !param2.completedCampaign && param2.completedQuestsInCampaign > 0;
         param1.findChildByName("completion_bg_green_bitmap").visible = param2.completedCampaign;
         param1.findChildByName("arrow_0").visible = !param2.accepted;
         param1.findChildByName("arrow_1").visible = param2.accepted;
         param1.findChildByName("quest_container").visible = !param2.completedCampaign;
         param1.findChildByName("campaign_completed_container").visible = param2.completedCampaign;
         if(!param2.completedCampaign)
         {
            this.refreshEntryQuestDetails(_SafeCls_5986(param1.findChildByName("quest_container")),param2);
            refreshDelay(param1,param2);
         }
      }
      
      private function refreshEntryQuestDetails(param1:_SafeCls_5986, param2:_SafeCls_2039) : void
      {
         param1.findChildByName("quest_header_txt").caption = _questEngine.getQuestRowTitle(param2);
         param1.findChildByName("desc_txt").caption = _questEngine.getQuestDesc(param2);
         param1.findChildByName("timeleft_txt").visible = param2.isSeasonal;
         param1.findChildByName("hourglass_icon").visible = param2.isSeasonal;
         if(param2.isSeasonal)
         {
            param1.findChildByName("timeleft_txt").caption = FriendlyTime.getFriendlyTime(_questEngine.localization,param2.secondsLeft,".short",3);
            initHourglassIcon(param1);
         }
         param1.findChildByName("cancel_txt").visible = param2.accepted;
         param1.findChildByName("cancel_region").visible = param2.accepted;
         param1.findChildByName("cancel_region").id = param2.id;
         param1.findChildByName("accept_button").visible = !param2.accepted;
         param1.findChildByName("accept_button").id = param2.id;
         setColor(param1,null,param2.accepted,15982264,13158600);
         setColor(param1,"quest_header",param2.accepted,15577658,9276813);
         ITextWindow(param1.findChildByName("quest_header_txt")).textColor = param2.accepted ? 4294967295 : 4281808695;
         ITextWindow(param1.findChildByName("timeleft_txt")).textColor = param2.accepted ? 4294967295 : 4281808695;
         _questEngine.setupQuestImage(param1,param2);
         _questEngine.refreshReward(param2.waitPeriodSeconds < 1,param1,param2.activityPointType,param2.rewardCurrencyAmount);
         param1.findChildByName("delay_desc_txt").visible = param2.waitPeriodSeconds > 0;
         param1.findChildByName("delay_txt").visible = param2.waitPeriodSeconds > 0;
         param1.findChildByName("desc_txt").visible = param2.waitPeriodSeconds < 1;
      }
      
      private function initHourglassIcon(param1:_SafeCls_5986) : void
      {
         var _loc3_:_SafeCls_6139 = param1.findChildByName("hourglass_icon") as _SafeCls_6139;
         if(_loc3_.bitmap != null)
         {
            return;
         }
         var _loc5_:IAsset = _questEngine.assets.getAssetByName("icon_hourglass_png");
         var _loc4_:BitmapDataAsset = BitmapDataAsset(_loc5_);
         var _loc2_:BitmapData = BitmapData(_loc4_.content);
         _loc3_.bitmap = _loc2_.clone();
         _loc3_.width = _loc3_.bitmap.width;
         _loc3_.height = _loc3_.bitmap.height;
      }
      
      public function refreshDelay(param1:_SafeCls_5986, param2:_SafeCls_2039) : Boolean
      {
         var _loc3_:int = 0;
         if(param1.findChildByName("delay_desc_txt").visible)
         {
            _loc3_ = param2.waitPeriodSeconds;
            if(_loc3_ <= 0)
            {
               this.refreshEntryQuestDetails(param1,param2);
               return true;
            }
            var _loc4_:String = FriendlyTime.getFriendlyTime(_questEngine.localization,_loc3_);
            param1.findChildByName("delay_txt").caption = null;
         }
         return false;
      }
      
      public function refreshTimeLeft(param1:_SafeCls_5986, param2:_SafeCls_2039) : Boolean
      {
         var _loc3_:int = 0;
         if(param1.findChildByName("timeleft_txt").visible)
         {
            _loc3_ = param2.secondsLeft;
            if(_loc3_ < 0)
            {
               return false;
            }
            param1.findChildByName("timeleft_txt").caption = FriendlyTime.getFriendlyTime(_questEngine.localization,_loc3_,".short",3);
         }
         return true;
      }
      
      private function onWindowClose(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc3_:* = false;
         if(param1.type == "WME_CLICK")
         {
            close();
            _loc3_ = _questEngine.getInteger("new.identity",0) > 0;
            if(_loc3_ && _SafeStr_9060 && !_SafeStr_8925)
            {
               _SafeStr_9060 = false;
               _questEngine.habboHelp.showWelcomeScreen("HTIE_ICON_PROGRESSION","quests.rejectnotification",0);
            }
         }
      }
      
      private function onAcceptQuest(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         var _loc3_:int = param2.id;
         _SafeCls_48.log("Accept quest: " + _loc3_);
         _questEngine.send(new _SafeCls_630(_loc3_));
      }
      
      private function onCancelQuest(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         var _loc3_:int = param2.id;
         _SafeCls_48.log("Reject quest: " + _loc3_);
         _questEngine.send(new _SafeCls_1181(_loc3_));
      }
      
      private function onClickGetHc(param1:WindowMouseEvent) : void
      {
         if(_questEngine.catalog)
         {
            _questEngine.catalog.openCatalogPage("hc_membership","NORMAL");
         }
      }
      
      private function setColor(param1:_SafeCls_5986, param2:String, param3:Boolean, param4:uint, param5:uint) : void
      {
         (param2 == null ? param1 : param1.findChildByName(param2)).color = param3 ? param4 : param5;
      }
      
      public function onAlert(param1:_SafeCls_5964, param2:_SafeCls_5966) : void
      {
         if(param2.type == "WE_OK" || param2.type == "WE_CANCEL")
         {
            param1.dispose();
         }
      }
      
      public function update(param1:uint) : void
      {
         if(_window == null || !_window.visible)
         {
            return;
         }
         _msecsToRefresh -= param1;
         if(_msecsToRefresh > 0)
         {
            return;
         }
         _msecsToRefresh = 1000;
         refresh(true);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_630 = "_-N2R"
 * @identifier _SafeCls_1181 = "_-IU"
 * @identifier _SafeCls_2039 = "_-A2l"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5964 = "_-H1p"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafePkg_477 = "_-U1I"
 * @identifier _SafeStr_2134 = "_-q1N"
 * @identifier _SafeStr_2890 = "_-sV"
 * @identifier _SafeStr_7040 = "_-UA"
 * @identifier _SafeStr_7239 = "_-WG"
 * @identifier _SafeStr_8569 = "_-W1s"
 * @identifier _SafeStr_8689 = "_-E1i"
 * @identifier _SafeStr_8862 = "_-e11"
 * @identifier _SafeStr_8925 = "_-R19"
 * @identifier _SafeStr_9060 = "_-ZU"
 */
