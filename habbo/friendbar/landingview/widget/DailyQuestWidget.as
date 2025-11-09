package com.sulake.habbo.friendbar.landingview.widget
{
   import _SafePkg_477._SafeCls_2039;
   import _SafePkg_477._SafeCls_1176;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.communication.messages.outgoing.quest._SafeCls_582;
   import com.sulake.habbo.communication.messages.outgoing.quest._SafeCls_1018;
   import com.sulake.habbo.communication.messages.outgoing.quest._SafeCls_1263;
   import com.sulake.habbo.communication.messages.parser.quest._SafeCls_1655;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.interfaces.ILandingViewWidget;
   import com.sulake.habbo.friendbar.landingview.interfaces.ISlotAwareWidget;
   import com.sulake.habbo.friendbar.landingview.interfaces._SafeCls_6479;
   
   public class DailyQuestWidget implements _SafeCls_47, ILandingViewWidget, ISlotAwareWidget, _SafeCls_6479
   {
      
      private var _landingView:HabboLandingView;
      
      private var _container:_SafeCls_5986;
      
      private var _SafeStr_2158:_SafeCls_2039;
      
      private var _SafeStr_3530:int;
      
      private var _SafeStr_3249:int;
      
      private var _index:int;
      
      private var _SafeStr_9809:int;
      
      private var _SafeStr_8690:int;
      
      private var _SafeStr_8758:String;
      
      public function DailyQuestWidget(param1:HabboLandingView)
      {
         super();
         _landingView = param1;
      }
      
      public static function moveChildrenToRow(param1:_SafeCls_5986, param2:int) : void
      {
         var _loc3_:int = 0;
         var _loc5_:_SafeCls_5959 = null;
         var _loc4_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < param1.numChildren)
         {
            _loc5_ = param1.getChildAt(_loc3_);
            _loc5_.x = _loc4_;
            _loc4_ += _loc5_.width + param2;
            _loc3_++;
         }
      }
      
      public function set configurationCode(param1:String) : void
      {
         _SafeStr_8758 = param1;
      }
      
      public function set slot(param1:int) : void
      {
         _SafeStr_8690 = param1;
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
         _container = _SafeCls_5986(_landingView.getXmlWindow("daily_quest"));
         _landingView.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_1176(onDailyQuest));
         _container.findChildByName("accept_button").procedure = onAcceptButton;
         _container.findChildByName("go_button").procedure = onGoButton;
         _container.findChildByName("next_quest_region").procedure = onNextQuest;
         _container.findChildByName("cancel_quest_region").procedure = onCancelQuest;
         _container.findChildByName("easy_region").procedure = onEasyRegion;
         _container.findChildByName("hard_region").procedure = onHardRegion;
         var _loc1_:_SafeCls_5959 = _container.findChildByName("hdr_line");
         _SafeStr_9809 = _loc1_.x + _loc1_.width;
         GenericWidget.configureLayout(_landingView,_SafeStr_8690,_SafeStr_8758,_container);
      }
      
      public function refresh() : void
      {
         _index = 0;
         _landingView.send(new _SafeCls_1263(true,0));
      }
      
      public function get disposed() : Boolean
      {
         return _landingView == null;
      }
      
      private function onDailyQuest(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1655 = _SafeCls_1655(param1.parser);
         _SafeStr_2158 = _loc2_.quest;
         _SafeStr_3530 = _loc2_.easyQuestCount;
         _SafeStr_3249 = _loc2_.hardQuestCount;
         refreshContent();
      }
      
      private function refreshContent() : void
      {
         _container.findChildByName("caption_txt").caption = _SafeStr_2158 ? getChainSpecificText("chaincaption") : getText("landing.view.quest.currenttask.alldone.caption");
         _container.findChildByName("info_txt").caption = _SafeStr_2158 ? getChainSpecificText("chaininfo") : getText("landing.view.quest.currenttask.alldone.info");
         _container.findChildByName("accept_button").visible = _SafeStr_2158 && !_SafeStr_2158.accepted;
         _container.findChildByName("next_quest_region").visible = _SafeStr_2158 && !_SafeStr_2158.accepted && (_SafeStr_2158.easy ? _SafeStr_3530 : _SafeStr_3249) > 1;
         _container.findChildByName("next_quest_txt").caption = getText("landing.view.quest.nextquest." + (_SafeStr_2158 && _SafeStr_2158.easy ? "easy" : "hard"));
         _container.findChildByName("title_txt").caption = getText("landing.view.quest.title." + (_SafeStr_2158 && _SafeStr_2158.accepted ? "accepted" : "notaccepted"));
         HabboLandingView.positionAfterAndStretch(_container,"title_txt","hdr_line");
         _container.findChildByName("cancel_quest_region").visible = _SafeStr_2158 && _SafeStr_2158.accepted;
         _container.findChildByName("current_quest_border").visible = _SafeStr_2158 && _SafeStr_2158.accepted;
         if(_SafeStr_2158)
         {
            _landingView.localizationManager.registerParameter("landing.view.quest.currenttask","task",getQuestName());
         }
         var _loc1_:_SafeCls_5986 = _SafeCls_5986(_container.findChildByName("difficulty_container"));
         var _loc2_:int = _loc1_.x + _loc1_.width;
         _loc1_.visible = _SafeStr_2158 && !_SafeStr_2158.accepted && _SafeStr_3530 > 0 && _SafeStr_3249 > 0;
         setupDifficultyText("easy_region",_SafeStr_2158 && !_SafeStr_2158.easy);
         setupDifficultyText("hard_region",_SafeStr_2158 && _SafeStr_2158.easy);
         moveChildrenToRow(_loc1_,5);
         _loc1_.width = _loc1_.findChildByName("hard_region").x + _loc1_.findChildByName("hard_region").width;
         _loc1_.x = _loc2_ - _loc1_.width;
         var _loc4_:_SafeCls_5959 = _container.findChildByName("hdr_line");
         var _loc3_:int = int(_loc1_.visible ? _loc1_.x - 5 : _SafeStr_9809);
         _loc4_.width = _loc3_ - _loc4_.x;
      }
      
      private function setupDifficultyText(param1:String, param2:Boolean) : void
      {
         var _loc4_:_SafeCls_5986 = _SafeCls_5986(_container.findChildByName(param1));
         var _loc3_:ITextWindow = ITextWindow(_loc4_.findChildByName("label_txt"));
         _loc3_.width = _loc3_.textWidth;
         _loc3_.underline = param2;
         _loc4_.width = _loc3_.width;
      }
      
      private function getChainSpecificKey(param1:String) : String
      {
         return "quests." + _SafeStr_2158.campaignCode + "." + _SafeStr_2158.chainCode + "." + param1;
      }
      
      private function getChainSpecificText(param1:String) : String
      {
         var _loc2_:String = getChainSpecificKey(param1);
         return "${" + _loc2_ + "}";
      }
      
      private function getText(param1:String) : String
      {
         return "${" + param1 + "}";
      }
      
      private function onGoButton(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _landingView.goToRoom();
         }
      }
      
      private function onEasyRegion(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            sendGetDailyQuest(true);
         }
      }
      
      private function onHardRegion(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            sendGetDailyQuest(false);
         }
      }
      
      public function getQuestName() : String
      {
         var _loc1_:String = _SafeStr_2158.getQuestLocalizationKey() + ".name";
         return "${" + _loc1_ + "}";
      }
      
      private function onAcceptButton(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _landingView.send(new _SafeCls_582(_SafeStr_2158.id));
         }
      }
      
      private function onNextQuest(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _index = _index + 1;
            sendGetDailyQuest(_SafeStr_2158.easy);
         }
      }
      
      private function onCancelQuest(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _landingView.send(new _SafeCls_1018());
         }
      }
      
      private function sendGetDailyQuest(param1:Boolean) : void
      {
         _landingView.send(new _SafeCls_1263(param1,_index));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_582 = "_-81L"
 * @identifier _SafeCls_1018 = "_-E1w"
 * @identifier _SafeCls_1176 = "_-v16"
 * @identifier _SafeCls_1263 = "_-x1z"
 * @identifier _SafeCls_1655 = "_-2G"
 * @identifier _SafeCls_2039 = "_-A2l"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6479 = "_-61w"
 * @identifier _SafePkg_477 = "_-U1I"
 * @identifier _SafeStr_2158 = "_-G1A"
 * @identifier _SafeStr_3249 = "_-e1k"
 * @identifier _SafeStr_3530 = "_-828"
 * @identifier _SafeStr_8690 = "_-BX"
 * @identifier _SafeStr_8758 = "_-oq"
 * @identifier _SafeStr_9809 = "_-Q15"
 */
