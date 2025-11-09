package com.sulake.habbo.quest.dailytasks
{
   import _SafePkg_1483._SafeCls_2062;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IScrollableListWindow;
   import com.sulake.core.window.components._SafeCls_6080;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.quest.dailytasks.tasks.DailyTaskView;
   import com.sulake.habbo.window._SafeCls_4295;
   
   public class UnclaimedTasksView implements _SafeCls_47
   {
      
      private var _disposed:Boolean = false;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _SafeStr_2452:DailyTasksController;
      
      private var _window:_SafeCls_6138;
      
      private var _SafeStr_7232:Vector.<DailyTaskView>;
      
      public function UnclaimedTasksView(param1:DailyTasksController, param2:_SafeCls_4295)
      {
         super();
         _SafeStr_2452 = param1;
         _windowManager = param2;
         _window = _windowManager.buildFromXML(XML(param1.assets.getAssetByName("dailytasks_unclaimed_xml").content)) as _SafeCls_6138;
         _SafeStr_7232 = new Vector.<DailyTaskView>();
         closeButton.addEventListener("WME_CLICK",onWindowClose);
         show();
         hide();
         tasksList.autoHideScrollBar = false;
      }
      
      public function tasksCleared() : void
      {
         tasksList.removeListItems();
         for each(var _loc1_ in _SafeStr_7232)
         {
            _loc1_.dispose();
         }
         _SafeStr_7232 = new Vector.<DailyTaskView>();
      }
      
      public function taskAdded(param1:_SafeCls_2062) : void
      {
         var _loc2_:DailyTaskView = new DailyTaskView(param1,_SafeStr_2452);
         _SafeStr_7232.push(_loc2_);
         tasksList.addListItem(_loc2_.window);
      }
      
      public function taskUpdated(param1:int) : void
      {
         var _loc2_:DailyTaskView = getTaskViewById(param1);
         if(_loc2_ == null)
         {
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
      
      public function show() : void
      {
         var _loc1_:_SafeCls_6080 = null;
         _window.x = Math.max(_window.x,0);
         _window.y = Math.max(_window.y,0);
         if(_windowManager != null && _window != null && _window.parent == null)
         {
            _loc1_ = _windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.addChild(_window);
            }
         }
         _window.activate();
      }
      
      public function hide() : void
      {
         var _loc1_:_SafeCls_6080 = null;
         if(_windowManager != null && _window != null && _window.parent != null)
         {
            _loc1_ = _windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.removeChild(_window);
            }
         }
      }
      
      private function onWindowClose(param1:_SafeCls_5966) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         hide();
      }
      
      public function get taskViews() : Vector.<DailyTaskView>
      {
         return _SafeStr_7232;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         for each(var _loc1_ in _SafeStr_7232)
         {
            _loc1_.dispose();
         }
         _SafeStr_7232 = null;
         hide();
         closeButton.removeEventListener("WME_CLICK",onWindowClose);
         _window.dispose();
         _window = null;
         _windowManager = null;
         _SafeStr_2452 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function get closeButton() : _SafeCls_5959
      {
         return _window.findChildByName("header_button_close");
      }
      
      private function get tasksList() : IScrollableListWindow
      {
         return _window.findChildByName("tasks_list") as IScrollableListWindow;
      }
      
      private function get mainContainer() : IItemListWindow
      {
         return _window.findChildByName("main_cont") as IItemListWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_2062 = "_-92R"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_6080 = "_-jE"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafePkg_1483 = "_-Bs"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_7232 = "_-X1g"
 */
