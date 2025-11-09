package com.sulake.habbo.quest.seasonalcalendar
{
   import _SafePkg_477._SafeCls_2039;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.quest.HabboQuestEngine;
   import com.sulake.habbo.quest.QuestTracker;
   import com.sulake.habbo.quest.events.QuestCompletedEvent;
   import com.sulake.habbo.quest.events.QuestsListEvent;
   import com.sulake.habbo.utils.WindowToggle;
   
   public class MainWindow implements _SafeCls_47
   {
      
      private var _questEngine:HabboQuestEngine;
      
      private var _window:_SafeCls_6138;
      
      private var _SafeStr_7040:WindowToggle;
      
      private var _calendar:Calendar;
      
      private var _SafeStr_7501:CatalogPromo;
      
      private var _SafeStr_7849:RareTeaser;
      
      private var _SafeStr_9856:Boolean = false;
      
      private var _SafeStr_2471:int;
      
      public function MainWindow(param1:HabboQuestEngine)
      {
         super();
         _questEngine = param1;
         _calendar = new Calendar(_questEngine,this);
         _SafeStr_7501 = new CatalogPromo(_questEngine,this);
         _SafeStr_7849 = new RareTeaser(_questEngine);
         _questEngine.events.addEventListener("qe_quests_seasonal",onSeasonalQuests);
         _questEngine.events.addEventListener("qce_seasonal",onSeasonalQuestCompleted);
      }
      
      public function dispose() : void
      {
         if(_questEngine)
         {
            _questEngine.events.removeEventListener("qe_quests_seasonal",onSeasonalQuests);
            _questEngine.events.removeEventListener("qce_seasonal",onSeasonalQuestCompleted);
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
         if(_calendar)
         {
            _calendar.close();
            _calendar.dispose();
            _calendar = null;
         }
         if(_SafeStr_7501)
         {
            _SafeStr_7501.dispose();
            _SafeStr_7501 = null;
         }
         if(_SafeStr_7849)
         {
            _SafeStr_7849.dispose();
            _SafeStr_7849 = null;
         }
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
         if(_calendar)
         {
            _calendar.close();
         }
         if(_window)
         {
            _window.visible = false;
         }
      }
      
      public function onRoomExit() : void
      {
         this.close();
      }
      
      public function onToolbarClick() : void
      {
         if(!_window)
         {
            _questEngine.requestSeasonalQuests();
            return;
         }
         if(!_SafeStr_7040 || _SafeStr_7040.disposed)
         {
            _SafeStr_7040 = new WindowToggle(_window,_window.desktop,_questEngine.requestSeasonalQuests,close);
         }
         _SafeStr_7040.toggle();
      }
      
      public function getCalendarImageGalleryHost() : String
      {
         var _loc1_:String = _questEngine.getSeasonalCampaignCodePrefix();
         return _questEngine.configuration.getProperty("image.library.url") + _loc1_ + "_quest_calendar/";
      }
      
      public function onQuests(param1:Array, param2:Boolean) : void
      {
         if(!this.isVisible() && !param2)
         {
            return;
         }
         _SafeStr_2471 = resolveCurrentDay(param1);
         _calendar.onQuests(param1);
         refresh();
         if(param2)
         {
            this._window.visible = true;
            this._window.activate();
         }
      }
      
      private function onSeasonalQuests(param1:QuestsListEvent) : void
      {
         this.onQuests(param1.quests,true);
      }
      
      private function onSeasonalQuestCompleted(param1:QuestCompletedEvent) : void
      {
         var _loc2_:QuestTracker = _questEngine.questController.getTracker(param1.questData.campaignChainCode);
         if(_loc2_ != null)
         {
            _loc2_.forceWindowCloseAfterAnimationsFinished();
         }
         _questEngine.requestSeasonalQuests();
      }
      
      public function onActivityPoints(param1:int, param2:int) : void
      {
         _SafeStr_7501.onActivityPoints(param1,param2);
      }
      
      private function resolveCurrentDay(param1:Array) : int
      {
         for each(var _loc3_ in param1)
         {
            if(_questEngine.isSeasonalQuest(_loc3_))
            {
               var _loc2_:int = Math.max(0,_loc3_.sortOrder);
            }
         }
         return 0;
      }
      
      private function refresh() : void
      {
         prepareWindow();
         _calendar.refresh();
         _SafeStr_7501.refresh();
         _SafeStr_7849.refresh();
      }
      
      private function prepareWindow() : void
      {
         if(this._window != null)
         {
            return;
         }
         _window = _SafeCls_6138(_questEngine.getXmlWindow("SeasonalCalendar"));
         var _loc1_:String = "quests." + _questEngine.getSeasonalCampaignCodePrefix() + ".title";
         _window.caption = _questEngine.localization.getLocalizationWithParams(_loc1_,_loc1_);
         _window.findChildByTag("close").procedure = onWindowClose;
         _calendar.prepare(_window);
         _SafeStr_7501.prepare(_window);
         _SafeStr_7849.prepare(_window);
         _window.center();
      }
      
      private function onWindowClose(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            close();
         }
      }
      
      public function get currentDay() : int
      {
         return _SafeStr_2471;
      }
      
      public function get catalogPromo() : CatalogPromo
      {
         return _SafeStr_7501;
      }
      
      public function update(param1:uint) : void
      {
         if(_questEngine.configuration != null && _questEngine.isFirstLoginOfDay && !_SafeStr_9856 && _questEngine.isSeasonalCalendarEnabled())
         {
            _questEngine.requestSeasonalQuests();
            _SafeStr_9856 = true;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_2039 = "_-A2l"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafePkg_477 = "_-U1I"
 * @identifier _SafeStr_2471 = "_-B18"
 * @identifier _SafeStr_7040 = "_-UA"
 * @identifier _SafeStr_7501 = "_-SH"
 * @identifier _SafeStr_7849 = "_-E1C"
 * @identifier _SafeStr_9856 = "_-d1Q"
 */
