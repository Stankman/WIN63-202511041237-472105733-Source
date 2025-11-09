package com.sulake.habbo.quest.dailytasks.tasks
{
   import _SafePkg_1483._SafeCls_2099;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6057;
   import com.sulake.habbo.quest.dailytasks.DailyTasksController;
   import com.sulake.habbo.window.widgets._SafeCls_6153;
   
   public class DailyTaskRewardView implements _SafeCls_47
   {
      
      private var _SafeStr_2789:_SafeCls_2099;
      
      private var _SafeStr_2452:DailyTasksController;
      
      private var _window:_SafeCls_5986;
      
      private var _disposed:Boolean;
      
      public function DailyTaskRewardView(param1:_SafeCls_2099, param2:DailyTasksController)
      {
         super();
         _SafeStr_2789 = param1;
         _SafeStr_2452 = param2;
         _window = param2.view.rewardTemplate.clone() as _SafeCls_5986;
         initializeUI();
      }
      
      private function initializeUI() : void
      {
         rewardAmountBorder.visible = _SafeStr_2789.amount > 1;
         rewardAmountText.caption = "x" + String(reward.amount);
         (rewardDisplayWidget.widget as _SafeCls_6153).productInfo = new RewardDisplayWrapper(_SafeStr_2789);
         if(!rewardAmountBorder.visible)
         {
            rewardDisplayWidget.y = rewardDisplayWidget.parent.height / 2 - rewardDisplayWidget.height / 2;
         }
      }
      
      public function get reward() : _SafeCls_2099
      {
         return _SafeStr_2789;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _window.dispose();
         _window = null;
         _SafeStr_2452 = null;
         _SafeStr_2789 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get window() : _SafeCls_5986
      {
         return _window;
      }
      
      public function get rewardDisplayWidget() : _SafeCls_6062
      {
         return _window.findChildByName("reward_display_widget") as _SafeCls_6062;
      }
      
      public function get rewardAmountBorder() : _SafeCls_6057
      {
         return _window.findChildByName("reward_amount_border") as _SafeCls_6057;
      }
      
      public function get rewardAmountText() : ITextWindow
      {
         return _window.findChildByName("reward_amount_text") as ITextWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_2099 = "_-wu"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6057 = "_-P1v"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6153 = "_-nY"
 * @identifier _SafePkg_1483 = "_-Bs"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_2789 = "_-92P"
 */
