package com.sulake.habbo.quest.dailytasks
{
   import _SafePkg_1483._SafeCls_2062;
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IScrollableListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6057;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.components._SafeCls_6080;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.quest.dailytasks.tasks.DailyTaskView;
   import com.sulake.habbo.utils.FriendlyTime;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.utils.getTimer;
   
   public class DailyTasksView implements _SafeCls_47, _SafeCls_75
   {
      
      public static const _SafeStr_10910:int = 500;
      
      public static const DESKTOP_WINDOW_LAYER:uint = 1;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _SafeStr_2452:DailyTasksController;
      
      private var _window:_SafeCls_6138;
      
      private var _SafeStr_8692:_SafeCls_6057;
      
      private var _SafeStr_8396:_SafeCls_5986;
      
      private var _SafeStr_7232:Vector.<DailyTaskView>;
      
      private var _lastTitleUpdateTime:int = 0;
      
      private var _SafeStr_7443:UnclaimedTasksView;
      
      private var _SafeStr_2472:Boolean = false;
      
      public function DailyTasksView(param1:DailyTasksController, param2:_SafeCls_4295)
      {
         super();
         _SafeStr_2452 = param1;
         _windowManager = param2;
         _SafeStr_7232 = new Vector.<DailyTaskView>();
         _window = param2.buildFromXML(XML(_SafeStr_2452.assets.getAssetByName("daily_tasks_xml").content),1) as _SafeCls_6138;
         closeButton.addEventListener("WME_CLICK",onWindowClose);
         unclaimedButton.addEventListener("WME_CLICK",onUnclaimedTasksOpen);
         getHCButton.addEventListener("WME_CLICK",onGetHcClicked);
         _SafeStr_8692 = tasksList.removeListItemAt(0) as _SafeCls_6057;
         _SafeStr_8396 = (_SafeStr_8692.findChildByName("rewards_list") as IItemListWindow).removeListItemAt(0) as _SafeCls_5986;
         _SafeStr_7443 = new UnclaimedTasksView(_SafeStr_2452,param2);
      }
      
      public function initialize() : void
      {
         for each(var _loc1_ in _SafeStr_2452.tasks)
         {
            taskAdded(_loc1_);
         }
         taskAmountChanged();
      }
      
      public function show() : void
      {
         var _loc1_:_SafeCls_6080 = null;
         if(_windowManager != null && _window != null && _window.parent == null)
         {
            _loc1_ = _windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.addChild(_window);
            }
         }
      }
      
      public function isShowing() : Boolean
      {
         return _windowManager != null && _window != null && _window.parent != null;
      }
      
      private function onWindowClose(param1:_SafeCls_5966) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         hide();
      }
      
      private function onUnclaimedTasksOpen(param1:WindowMouseEvent) : void
      {
         _SafeStr_7443.show();
      }
      
      private function onGetHcClicked(param1:WindowMouseEvent) : void
      {
         var _loc2_:IHabboCatalog = _SafeStr_2452.questEngine.catalog;
         if(_loc2_)
         {
            _loc2_.openCatalogPage("hc_membership","NORMAL");
         }
      }
      
      public function hide() : void
      {
         var _loc1_:_SafeCls_6080 = null;
         if(isShowing())
         {
            _loc1_ = _windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.removeChild(_window);
            }
         }
      }
      
      public function taskAmountChanged() : void
      {
         var _loc1_:* = _SafeStr_7443.taskViews.length > 0;
         extraCont.visible = _loc1_;
         var _loc2_:int = _loc1_ ? extraCont.height + mainContainer.spacing : 0;
         tasksList.y = _loc2_;
         tasksList.height = Math.min(Math.max(_SafeStr_7232.length,1),4) * (taskTemplate.height + tasksList.spacing) - tasksList.spacing;
         hcInfoBar.y = _loc2_ + tasksList.height + mainContainer.spacing;
         _window.height = 33 + _loc2_ + tasksList.height + mainContainer.spacing + hcInfoBar.height + mainContainer.spacing;
         _window.width = tasksList.isScrollBarVisible ? _window.limits.maxWidth : int(_window.limits.minWidth);
         extraCont.width = _window.width;
         hcInfoBar.width = _window.width;
         setHcDoubleDuckets();
      }
      
      private function setHcDoubleDuckets() : void
      {
         var _loc1_:Boolean = _SafeStr_2452.questEngine.sessionDataManager.hasClub;
         if(_loc1_)
         {
            hcDoubleDucketsInfoText.text = _SafeStr_2452.localizationManager.getLocalization("hc.has.double_duckets.info","You get double duckets as you are an HC member!");
         }
         else
         {
            hcDoubleDucketsInfoText.text = _SafeStr_2452.localizationManager.getLocalization("hc.get.double_duckets.info","Get HC membership to gain double duckets!");
         }
         getHCButton.visible = !_loc1_;
      }
      
      public function tasksCleared() : void
      {
         tasksList.removeListItems();
         for each(var _loc1_ in _SafeStr_7232)
         {
            _loc1_.dispose();
         }
         _SafeStr_7232 = new Vector.<DailyTaskView>();
         _SafeStr_7443.tasksCleared();
      }
      
      public function taskAdded(param1:_SafeCls_2062) : void
      {
         if(param1.isExpired)
         {
            _SafeStr_7443.taskAdded(param1);
            return;
         }
         var _loc2_:DailyTaskView = new DailyTaskView(param1,_SafeStr_2452);
         _SafeStr_7232.push(_loc2_);
         tasksList.addListItem(_loc2_.window);
      }
      
      public function taskUpdated(param1:int) : void
      {
         var _loc2_:DailyTaskView = getTaskViewById(param1);
         if(_loc2_ == null)
         {
            _SafeStr_7443.taskUpdated(param1);
            return;
         }
         _loc2_.updateStatusAndRepeatsUI();
      }
      
      public function getTaskViewById(param1:int) : DailyTaskView
      {
         for each(var _loc2_ in _SafeStr_7232)
         {
            if(_loc2_.dailyTask.taskId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function update(param1:uint) : void
      {
         for each(var _loc3_ in _SafeStr_7232)
         {
            _loc3_.update(param1);
         }
         var _loc5_:int = 0;
         for each(var _loc2_ in _SafeStr_2452.tasks)
         {
            if(_loc2_.secondsLeft > _loc5_)
            {
               _loc5_ = _loc2_.secondsLeft;
            }
         }
         var _loc4_:* = getTimer() > _lastTitleUpdateTime + 500;
         if(isShowing() && _loc4_)
         {
            if(_loc5_ > 0)
            {
               _window.caption = _SafeStr_2452.localizationManager.getLocalization("dailytasks.title") + " - " + _SafeStr_2452.localizationManager.getLocalizationWithParams("dailytasks.refreshes","Refresh in %time","time",FriendlyTime.getFriendlyTime(_SafeStr_2452.localizationManager,_loc5_));
            }
            else
            {
               _window.caption = _SafeStr_2452.localizationManager.getLocalization("dailytasks.title");
            }
            _lastTitleUpdateTime = getTimer();
         }
         if(_SafeStr_2452.tasks.length == 0 || _loc5_ < -5)
         {
            _SafeStr_2452.requestTasks();
         }
      }
      
      public function dispose() : void
      {
         if(_SafeStr_2472)
         {
            return;
         }
         _SafeStr_7443.dispose();
         _SafeStr_7443 = null;
         for each(var _loc1_ in _SafeStr_7232)
         {
            _loc1_.dispose();
         }
         _SafeStr_7232 = null;
         _SafeStr_8692 = null;
         _SafeStr_8396 = null;
         hide();
         closeButton.removeEventListener("WME_CLICK",onWindowClose);
         unclaimedButton.removeEventListener("WME_CLICK",onUnclaimedTasksOpen);
         getHCButton.removeEventListener("WME_CLICK",onGetHcClicked);
         _window.dispose();
         _window = null;
         _SafeStr_2472 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      public function get taskTemplate() : _SafeCls_6057
      {
         return _SafeStr_8692;
      }
      
      public function get rewardTemplate() : _SafeCls_5986
      {
         return _SafeStr_8396;
      }
      
      private function get closeButton() : _SafeCls_5959
      {
         return _window.findChildByName("header_button_close");
      }
      
      private function get unclaimedButton() : _SafeCls_5973
      {
         return _window.findChildByName("unclaimed_btn") as _SafeCls_5973;
      }
      
      private function get tasksList() : IScrollableListWindow
      {
         return _window.findChildByName("tasks_list") as IScrollableListWindow;
      }
      
      private function get mainContainer() : IItemListWindow
      {
         return _window.findChildByName("main_cont") as IItemListWindow;
      }
      
      private function get extraCont() : _SafeCls_5986
      {
         return _window.findChildByName("extra_cont") as _SafeCls_5986;
      }
      
      private function get hcInfoBar() : _SafeCls_5986
      {
         return _window.findChildByName("hc_info_cont") as _SafeCls_5986;
      }
      
      private function get hcDoubleDucketsInfoText() : ITextWindow
      {
         return _window.findChildByName("hc_info_text") as ITextWindow;
      }
      
      private function get getHCButton() : _SafeCls_5973
      {
         return _window.findChildByName("get_hc_btn") as _SafeCls_5973;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_2062 = "_-92R"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6057 = "_-P1v"
 * @identifier _SafeCls_6080 = "_-jE"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafePkg_1483 = "_-Bs"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_7232 = "_-X1g"
 * @identifier _SafeStr_7443 = "_-32k"
 * @identifier _SafeStr_8396 = "_-z17"
 * @identifier _SafeStr_8692 = "_-H1I"
 * @identifier _SafeStr_10910 = "_-P1P"
 */
