package com.sulake.habbo.quest.dailytasks
{
   import _SafePkg_1483._SafeCls_1638;
   import _SafePkg_1483._SafeCls_1619;
   import _SafePkg_1483._SafeCls_1482;
   import _SafePkg_1483._SafeCls_2062;
   import _SafePkg_738._SafeCls_946;
   import _SafePkg_738._SafeCls_737;
   import _SafePkg_738._SafeCls_1140;
   import _SafePkg_928._SafeCls_927;
   import _SafePkg_928._SafeCls_1265;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.quest.HabboQuestEngine;
   import com.sulake.habbo.quest.events.UnseenDailyTasksCountUpdateEvent;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboWindowManager;
   import flash.utils.getTimer;
   
   public class DailyTasksController extends _SafeCls_54 implements ILinkEventTracker, _SafeCls_6117, _SafeCls_47, _SafeCls_75
   {
      
      public static const REQUEST_TASKS_TIMEOUT_MS:int = 10000;
      
      private var _communicationManager:_SafeCls_59;
      
      private var _localizationManager:_SafeCls_52;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _questEngine:HabboQuestEngine;
      
      private var _SafeStr_6543:DailyTasksView;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_2349:Vector.<_SafeCls_2062>;
      
      private var _SafeStr_10196:Vector.<_SafeCls_2062>;
      
      private var _lastRequestTime:int = 0;
      
      private var _SafeStr_2472:Boolean = false;
      
      public function DailyTasksController(param1:HabboQuestEngine, param2:_SafeCls_65, param3:uint = 0, param4:_SafeCls_55 = null)
      {
         super(param2,param3,param4);
         _questEngine = param1;
         _SafeStr_2349 = new Vector.<_SafeCls_2062>();
         _messageEvents = new Vector.<IMessageEvent>();
         _messageEvents.push(new _SafeCls_946(onActiveDailyTasks));
         _messageEvents.push(new _SafeCls_737(onTasksAdded));
         _messageEvents.push(new _SafeCls_1140(onTaskUpdated));
         for each(var _loc5_ in _messageEvents)
         {
            addMessageEvent(_loc5_);
         }
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_59):void
         {
            _communicationManager = param1;
         },true),new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_4295):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_52):void
         {
            _localizationManager = param1;
         })]);
      }
      
      override protected function initComponent() : void
      {
         context.addLinkEventTracker(this);
      }
      
      public function get linkPattern() : String
      {
         return "dailytasks/";
      }
      
      public function linkReceived(param1:String) : void
      {
         if(!isEnabled)
         {
            return;
         }
         var _loc2_:Array = param1.split("/");
         if(_loc2_.length < 2)
         {
            return;
         }
         if(_loc2_[1] == "open")
         {
            showView();
         }
      }
      
      public function toggleView() : void
      {
         if(isShowing())
         {
            hideView();
         }
         else
         {
            showView();
         }
      }
      
      private function showView() : void
      {
         if(!isEnabled)
         {
            return;
         }
         if(!viewExists())
         {
            _SafeStr_6543 = new DailyTasksView(this,_windowManager);
            _SafeStr_6543.initialize();
         }
         _SafeStr_6543.show();
      }
      
      private function hideView() : void
      {
         if(!viewExists())
         {
            return;
         }
         _SafeStr_6543.hide();
      }
      
      private function isShowing() : Boolean
      {
         return viewExists() && _SafeStr_6543.isShowing();
      }
      
      private function viewExists() : Boolean
      {
         return _SafeStr_6543 != null && !_SafeStr_6543.disposed;
      }
      
      public function get isEnabled() : Boolean
      {
         return getBoolean("dailytasks.enabled");
      }
      
      private function clearTasks() : void
      {
         _SafeStr_2349 = new Vector.<_SafeCls_2062>();
         if(viewExists())
         {
            _SafeStr_6543.tasksCleared();
         }
      }
      
      private function addTask(param1:_SafeCls_2062) : void
      {
         if(getTaskById(param1.taskId) != null)
         {
            return;
         }
         if(param1.secondsLeft < 0 && param1.status == _SafeCls_2062._SafeStr_4177)
         {
            _SafeStr_10196.push(param1);
         }
         _SafeStr_2349.push(param1);
         if(viewExists())
         {
            _SafeStr_6543.taskAdded(param1);
         }
      }
      
      private function updateUnseenTasks() : void
      {
         var _loc2_:int = 0;
         for each(var _loc1_ in _SafeStr_2349)
         {
            if(_loc1_.status == _SafeCls_2062._SafeStr_4177)
            {
               _loc2_ += 1;
            }
         }
         _questEngine.events.dispatchEvent(new UnseenDailyTasksCountUpdateEvent(_loc2_));
      }
      
      private function updateWindowDimensions() : void
      {
         if(viewExists())
         {
            _SafeStr_6543.taskAmountChanged();
         }
      }
      
      private function onActiveDailyTasks(param1:_SafeCls_946) : void
      {
         var _loc2_:* = null;
         var _loc3_:_SafeCls_1482 = param1.getParser() as _SafeCls_1482;
         clearTasks();
         for each(_loc2_ in _loc3_.tasks)
         {
            if(!_loc2_.isBonus)
            {
               addTask(_loc2_);
            }
         }
         for each(_loc2_ in _loc3_.tasks)
         {
            if(_loc2_.isBonus)
            {
               addTask(_loc2_);
            }
         }
         updateWindowDimensions();
         updateUnseenTasks();
      }
      
      private function onTasksAdded(param1:_SafeCls_737) : void
      {
         var _loc3_:_SafeCls_1638 = param1.getParser() as _SafeCls_1638;
         for each(var _loc2_ in _loc3_.tasks)
         {
            addTask(_loc2_);
         }
         if(_loc3_.tasks.length > 0 && _loc3_.tasks[0].isBonus)
         {
            _questEngine.notifications.addItem(_localizationManager.getLocalization("dailytasks.bonus_available"),"info","icon_daily_tasks_png","dailytasks/open");
         }
         updateWindowDimensions();
         updateUnseenTasks();
      }
      
      private function onTaskUpdated(param1:_SafeCls_1140) : void
      {
         var _loc4_:int = 0;
         var _loc3_:_SafeCls_1619 = param1.getParser() as _SafeCls_1619;
         var _loc2_:_SafeCls_2062 = getTaskById(_loc3_.taskId);
         if(_loc2_ == null)
         {
            requestTasks();
         }
         else
         {
            _loc4_ = _loc2_.status;
            _loc2_.repeats = _loc3_.repeats;
            _loc2_.status = _loc3_.status;
            if(viewExists())
            {
               _SafeStr_6543.taskUpdated(_loc2_.taskId);
            }
            if(_loc4_ != _loc2_.status)
            {
               if(_loc2_.status == _SafeCls_2062._SafeStr_4177)
               {
                  _questEngine.notifications.addItem(_localizationManager.getLocalization("dailytasks.completed.caption"),"info","icon_daily_tasks_png","dailytasks/open");
               }
               else if(_loc2_.status == _SafeCls_2062._SafeStr_4060)
               {
                  _questEngine.notifications.addItem(_localizationManager.getLocalization("dailytasks.claimed.caption"),"info","icon_daily_tasks_png","dailytasks/open");
               }
            }
         }
         updateUnseenTasks();
      }
      
      public function getTaskById(param1:Number) : _SafeCls_2062
      {
         for each(var _loc2_ in _SafeStr_2349)
         {
            if(_loc2_.taskId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function get tasks() : Vector.<_SafeCls_2062>
      {
         return _SafeStr_2349;
      }
      
      public function requestTasks() : void
      {
         if(getTimer() <= _lastRequestTime + 10000)
         {
            return;
         }
         _lastRequestTime = getTimer();
         send(new _SafeCls_1265());
      }
      
      public function claimTask(param1:Number) : void
      {
         send(new _SafeCls_927(param1));
      }
      
      public function update(param1:uint) : void
      {
         if(viewExists())
         {
            _SafeStr_6543.update(param1);
         }
      }
      
      public function send(param1:IMessageComposer) : void
      {
         _communicationManager.connection.send(param1);
      }
      
      public function addMessageEvent(param1:IMessageEvent) : void
      {
         if(!_communicationManager)
         {
            return;
         }
         _communicationManager.addHabboConnectionMessageEvent(param1);
      }
      
      public function removeMessageEvent(param1:IMessageEvent) : void
      {
         if(!_communicationManager)
         {
            return;
         }
         _communicationManager.removeHabboConnectionMessageEvent(param1);
      }
      
      public function get localizationManager() : _SafeCls_52
      {
         return _localizationManager;
      }
      
      public function get windowManager() : _SafeCls_4295
      {
         return _windowManager;
      }
      
      public function get questEngine() : HabboQuestEngine
      {
         return _questEngine;
      }
      
      override public function dispose() : void
      {
         if(_SafeStr_2472)
         {
            return;
         }
         _SafeStr_2472 = true;
         if(_SafeStr_6543)
         {
            _SafeStr_6543.dispose();
            _SafeStr_6543 = null;
         }
         for each(var _loc1_ in _messageEvents)
         {
            removeMessageEvent(_loc1_);
         }
         _messageEvents = null;
         _communicationManager = null;
         _windowManager = null;
         _localizationManager = null;
         super.dispose();
      }
      
      override public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      public function get view() : DailyTasksView
      {
         return _SafeStr_6543;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_65 = "_-g1t"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_737 = "_-v1z"
 * @identifier _SafeCls_927 = "_-H1T"
 * @identifier _SafeCls_946 = "_-X1v"
 * @identifier _SafeCls_1140 = "_-y0"
 * @identifier _SafeCls_1265 = "_-zS"
 * @identifier _SafeCls_1482 = "_-71X"
 * @identifier _SafeCls_1619 = "_-52U"
 * @identifier _SafeCls_1638 = "_-51u"
 * @identifier _SafeCls_2062 = "_-92R"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_6117 = "_-95"
 * @identifier _SafePkg_738 = "_-Pp"
 * @identifier _SafePkg_928 = "_-pd"
 * @identifier _SafePkg_1483 = "_-Bs"
 * @identifier _SafeStr_2349 = "_-L29"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_4060 = "_-51l"
 * @identifier _SafeStr_4177 = "_-Wy"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_10196 = "_-FP"
 */
