package com.sulake.habbo.quest
{
   import _SafePkg_477._SafeCls_2039;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6022;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events.WindowLinkEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.communication.messages.outgoing.quest._SafeCls_582;
   import com.sulake.habbo.communication.messages.outgoing.quest._SafeCls_1181;
   import com.sulake.habbo.communication.messages.outgoing.quest._SafeCls_630;
   import com.sulake.habbo.utils.HabboWebTools;
   import flash.geom.Point;
   
   public class QuestDetails implements _SafeCls_47
   {
      
      private static const _SafeStr_10360:int = 56;
      
      private static const SPACING:int = 5;
      
      private static const TEXT_HEIGHT_SPACING:int = 5;
      
      private static const _SafeStr_9359:Point = new Point(8,8);
      
      private static const _SafeStr_9639:Array = ["PLACE_ITEM","PLACE_FLOOR","PLACE_WALLPAPER","PET_DRINK","PET_EAT"];
      
      private var _questEngine:HabboQuestEngine;
      
      private var _window:_SafeCls_6138;
      
      private var _SafeStr_9100:Boolean;
      
      private var _SafeStr_2678:_SafeCls_2039;
      
      private var _msecsToRefresh:int;
      
      private var _SafeStr_9419:Boolean = false;
      
      public function QuestDetails(param1:HabboQuestEngine)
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
      }
      
      public function get disposed() : Boolean
      {
         return _questEngine == null;
      }
      
      public function onQuest(param1:_SafeCls_2039) : void
      {
         if(_SafeStr_9100)
         {
            _SafeStr_9100 = false;
            openDetails(param1);
         }
         else if(_SafeStr_2678 == null)
         {
            close();
         }
      }
      
      public function onQuestCompleted(param1:_SafeCls_2039) : void
      {
         if(_SafeStr_2678 == null || _SafeStr_2678.id == param1.id)
         {
            close();
         }
      }
      
      public function onQuestCancelled(param1:String) : void
      {
         if(_SafeStr_2678 == null || _SafeStr_2678.campaignChainCode == param1)
         {
            close();
         }
      }
      
      public function onRoomExit() : void
      {
         close();
      }
      
      private function close() : void
      {
         if(_window)
         {
            _window.visible = false;
         }
      }
      
      public function showDetails(param1:_SafeCls_2039) : void
      {
         if(_window && _window.visible && (_SafeStr_2678 != null && param1.id == _SafeStr_2678.id))
         {
            _window.visible = false;
            return;
         }
         openDetails(param1);
      }
      
      public function openDetails(param1:_SafeCls_2039, param2:Boolean = false) : void
      {
         _SafeStr_2678 = param1;
         if(param1 == null)
         {
            return;
         }
         _SafeStr_9419 = param2;
         if(_window == null)
         {
            _window = _SafeCls_6138(_questEngine.getXmlWindow("QuestDetails"));
            _window.findChildByTag("close").procedure = onDetailsWindowClose;
            _window.center();
            var _loc5_:_SafeCls_5986 = _questEngine.questController.questsList.createListEntry(onAcceptQuest,onCancelQuest);
            _loc5_.x = _SafeStr_9359.x;
            null.y = _SafeStr_9359.y;
            _window.content.addChild(null);
            _window.findChildByName("link_region").procedure = onLinkProc;
         }
         _loc5_ = _SafeCls_5986(_window.findChildByName("entry_container"));
         _questEngine.questController.questsList.refreshEntryDetails(null,param1);
         var _loc8_:* = _SafeStr_2678.waitPeriodSeconds > 0;
         var _loc3_:_SafeCls_6022 = _SafeCls_6022(null.findChildByName("hint_txt"));
         var _loc9_:int = getTextHeight(_loc3_);
         if(!_loc8_)
         {
            _loc3_.caption = _questEngine.getQuestHint(param1);
            _loc3_.height = _loc3_.textHeight + 5;
            _loc3_.initializeLinkStyle();
            _loc3_.addEventListener("WE_LINK",onClickHtmlLink);
         }
         _loc3_.visible = !_loc8_;
         var _loc4_:int = getTextHeight(_loc3_) - _loc9_;
         var _loc7_:int = setupLink("link_region",_loc3_.y + _loc3_.height + 5);
         var _loc6_:_SafeCls_5986 = _SafeCls_5986(null.findChildByName("quest_container"));
         _loc6_.height = _loc6_.height + (_loc4_ + _loc7_);
         _questEngine.questController.questsList.setEntryHeight(null);
         _window.height = null.height + 56;
         _window.visible = true;
         _window.activate();
      }
      
      private function onClickHtmlLink(param1:_SafeCls_5966) : void
      {
         var _loc2_:WindowLinkEvent = param1 as WindowLinkEvent;
         if(_loc2_ != null)
         {
            HabboWebTools.openWebPageAndMinimizeClient(_loc2_.link);
         }
      }
      
      private function setupLink(param1:String, param2:int) : int
      {
         var _loc3_:Boolean = hasCatalogLink();
         var _loc8_:Boolean = !_loc3_ && hasNavigatorLink();
         var _loc5_:Boolean = !_loc3_ && !_loc8_ && hasRoomLink();
         var _loc6_:Boolean = _loc3_ || _loc8_ || _loc5_;
         var _loc7_:IRegionWindow = IRegionWindow(_window.findChildByName(param1));
         _loc7_.y = param2;
         var _loc4_:int = 0;
         if(_loc6_ && !_loc7_.visible)
         {
            _loc4_ = 5 + _loc7_.height;
         }
         if(!_loc6_ && Boolean(_loc7_.visible))
         {
            _loc4_ = -5 - _loc7_.height;
         }
         _loc7_.visible = _loc6_;
         _loc7_.findChildByName("link_catalog").visible = _loc3_;
         _loc7_.findChildByName("link_navigator").visible = _loc8_;
         _loc7_.findChildByName("link_room").visible = _loc5_;
         return _loc4_;
      }
      
      private function hasCatalogLink() : Boolean
      {
         return _SafeStr_2678.waitPeriodSeconds < 1 && _SafeStr_9639.indexOf(_SafeStr_2678.type) > -1;
      }
      
      private function hasNavigatorLink() : Boolean
      {
         var _loc2_:Boolean = _questEngine.hasLocalizedValue(_SafeStr_2678.getCampaignLocalizationKey() + ".searchtag");
         var _loc1_:Boolean = _questEngine.hasLocalizedValue(_SafeStr_2678.getCampaignLocalizationKey() + ".searchtag");
         return _SafeStr_2678.waitPeriodSeconds < 1 && (_loc2_ || _loc1_);
      }
      
      private function hasRoomLink() : Boolean
      {
         return _SafeStr_2678.waitPeriodSeconds < 1 && _questEngine.isSeasonalQuest(_SafeStr_2678) && _questEngine.hasQuestRoomsIds();
      }
      
      private function getTextHeight(param1:ITextWindow) : int
      {
         return param1.visible ? param1.height : 0;
      }
      
      private function onDetailsWindowClose(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _window.visible = false;
         }
      }
      
      public function set openForNextQuest(param1:Boolean) : void
      {
         _SafeStr_9100 = param1;
      }
      
      private function onLinkProc(param1:_SafeCls_5966, param2:_SafeCls_5959 = null) : void
      {
         if(param1.type == "WME_CLICK")
         {
            if(hasCatalogLink())
            {
               _questEngine.openCatalog(_SafeStr_2678);
            }
            else if(hasNavigatorLink())
            {
               _questEngine.openNavigator(_SafeStr_2678);
            }
            else
            {
               _questEngine.goToQuestRooms();
            }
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
         var _loc2_:Boolean = _questEngine.questController.questsList.refreshDelay(_window,_SafeStr_2678);
         if(_loc2_)
         {
            openDetails(_SafeStr_2678,_SafeStr_9419);
         }
      }
      
      private function onAcceptQuest(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            if(_questEngine.currentlyInRoom)
            {
               _questEngine.send(new _SafeCls_630(_SafeStr_2678.id));
            }
            else
            {
               _questEngine.send(new _SafeCls_582(_SafeStr_2678.id));
            }
            _window.visible = false;
            _questEngine.questController.seasonalCalendarWindow.close();
            if(_SafeStr_9419 && _questEngine.isSeasonalQuest(_SafeStr_2678))
            {
               _questEngine.goToQuestRooms();
            }
         }
      }
      
      private function onCancelQuest(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            if(_SafeStr_2678 == null)
            {
               return;
            }
            _questEngine.send(new _SafeCls_1181(_SafeStr_2678.id));
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_582 = "_-81L"
 * @identifier _SafeCls_630 = "_-N2R"
 * @identifier _SafeCls_1181 = "_-IU"
 * @identifier _SafeCls_2039 = "_-A2l"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6022 = "_-K2"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafePkg_477 = "_-U1I"
 * @identifier _SafeStr_2678 = "_-ct"
 * @identifier _SafeStr_9100 = "_-f1l"
 * @identifier _SafeStr_9359 = "_-N1P"
 * @identifier _SafeStr_9419 = "_-a1a"
 * @identifier _SafeStr_9639 = "_-z1j"
 * @identifier _SafeStr_10360 = "_-qv"
 */
