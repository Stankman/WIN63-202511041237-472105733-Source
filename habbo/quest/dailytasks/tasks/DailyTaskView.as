package com.sulake.habbo.quest.dailytasks.tasks
{
   import _SafePkg_1483._SafeCls_2062;
   import _SafePkg_1483._SafeCls_2099;
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6057;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.quest.ProgressBar;
   import com.sulake.habbo.quest.dailytasks.DailyTasksController;
   import flash.geom.Point;
   
   public class DailyTaskView implements _SafeCls_47, _SafeCls_75
   {
      
      private static var _SafeStr_10250:String = "${image.library.dailytasks.url}";
      
      private static var BACKGROUND_GREEN:uint = 13033652;
      
      private static var _SafeStr_10157:uint = 4960837;
      
      private static var REWARD_GREEN:uint = 10931858;
      
      private static var BACKGROUND_ORANGE:uint = 15916471;
      
      private static var TITLE_ORANGE:uint = 15511865;
      
      private static var REWARD_ORANGE:uint = 15714445;
      
      private static var BACKGROUND_YELLOW:uint = 15725493;
      
      private static var _SafeStr_10232:uint = 14208611;
      
      private static var REWARD_YELLOW:uint = 14804370;
      
      private var _SafeStr_6709:_SafeCls_2062;
      
      private var _SafeStr_2452:DailyTasksController;
      
      private var _window:_SafeCls_6057;
      
      private var _SafeStr_8549:Vector.<DailyTaskRewardView>;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_7598:ProgressBar;
      
      private var _SafeStr_9016:Boolean = false;
      
      public function DailyTaskView(param1:_SafeCls_2062, param2:DailyTasksController)
      {
         super();
         _SafeStr_6709 = param1;
         _SafeStr_2452 = param2;
         _window = param2.view.taskTemplate.clone() as _SafeCls_6057;
         _SafeStr_7598 = new ProgressBar(_SafeStr_2452.questEngine,progressBarContainer,progressBarContainer.width - 8,"quests.tracker.progress",true,new Point(0,0),true);
         _SafeStr_8549 = new Vector.<DailyTaskRewardView>();
         for each(var _loc3_ in _SafeStr_6709.rewards)
         {
            var _loc4_:DailyTaskRewardView = new DailyTaskRewardView(_loc3_,_SafeStr_2452);
            _SafeStr_8549.push(null);
            rewardsList.addListItem(null.window);
         }
         claimButton.addEventListener("WME_CLICK",onClaimClicked);
         initializeUI();
      }
      
      private function initializeUI() : void
      {
         taskTitleTxt.text = localize(_SafeStr_6709.nameLocalizationKey);
         taskDescTxt.text = localize(_SafeStr_6709.descriptionLocalizationKey);
         infoHoverRegion.toolTipCaption = localize(_SafeStr_6709.hintLocalizationKey);
         if(_SafeStr_6709.isBonus)
         {
            _window.color = BACKGROUND_YELLOW;
            rewardTitleBorder.color = REWARD_YELLOW;
            taskNameBorder.color = _SafeStr_10232;
         }
         taskImageStaticBitmap.assetUri = imageUrl;
         updateStatusAndRepeatsUI();
      }
      
      public function updateStatusAndRepeatsUI(param1:Boolean = true) : void
      {
         if(_SafeStr_6709.status == _SafeCls_2062._SafeStr_4177 && Boolean(progressBarContainer.visible) && param1)
         {
            _SafeStr_7598.refresh(_SafeStr_6709.requiredRepeats,_SafeStr_6709.requiredRepeats,_SafeStr_6709.taskId,0);
            _SafeStr_9016 = true;
            return;
         }
         if(_SafeStr_6709.status == _SafeCls_2062._SafeStr_3821)
         {
            if(!dailyTask.isBonus)
            {
               _window.color = BACKGROUND_ORANGE;
               rewardTitleBorder.color = REWARD_ORANGE;
               taskNameBorder.color = TITLE_ORANGE;
            }
            completionContainer.visible = false;
            claimButtonContainer.visible = false;
            progressBarContainer.visible = true;
            _SafeStr_7598.refresh(_SafeStr_6709.repeats,_SafeStr_6709.requiredRepeats,_SafeStr_6709.taskId,0);
         }
         else
         {
            if(!dailyTask.isBonus)
            {
               _window.color = BACKGROUND_GREEN;
               rewardTitleBorder.color = REWARD_GREEN;
               taskNameBorder.color = _SafeStr_10157;
            }
            completionContainer.visible = true;
            claimButtonContainer.visible = true;
            if(_SafeStr_6709.status == _SafeCls_2062._SafeStr_4060)
            {
               claimButton.disable();
               claimButtonText.text = localize("dailytasks.claimed");
            }
            else
            {
               claimButton.enable();
               claimButtonText.text = localize("dailytasks.claim");
            }
            progressBarContainer.visible = false;
         }
      }
      
      private function onClaimClicked(param1:WindowMouseEvent) : void
      {
         claimButton.disable();
         _SafeStr_2452.claimTask(_SafeStr_6709.taskId);
      }
      
      private function get imageUrl() : String
      {
         return _SafeStr_10250 + _SafeStr_6709.taskCode + dailyTask.imageVersion + ".png";
      }
      
      public function get dailyTask() : _SafeCls_2062
      {
         return _SafeStr_6709;
      }
      
      private function localize(param1:String) : String
      {
         return _SafeStr_2452.localizationManager.getLocalization(param1,param1);
      }
      
      public function update(param1:uint) : void
      {
         if(progressBarContainer.visible)
         {
            _SafeStr_7598.updateView(param1);
         }
         if(_SafeStr_9016 && !_SafeStr_7598.isUpdating)
         {
            _SafeStr_9016 = false;
            updateStatusAndRepeatsUI(false);
         }
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         claimButton.removeEventListener("WME_CLICK",onClaimClicked);
         for each(var _loc1_ in _SafeStr_8549)
         {
            _loc1_.dispose();
         }
         _SafeStr_8549 = null;
         _SafeStr_7598.dispose();
         _SafeStr_7598 = null;
         _window.dispose();
         _window = null;
         _SafeStr_2452 = null;
         _SafeStr_6709 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get window() : _SafeCls_6057
      {
         return _window;
      }
      
      public function get taskNameBorder() : _SafeCls_6057
      {
         return _window.findChildByName("task_name_cont") as _SafeCls_6057;
      }
      
      public function get rewardTitleBorder() : _SafeCls_6057
      {
         return _window.findChildByName("reward_title_border") as _SafeCls_6057;
      }
      
      public function get taskTitleTxt() : ITextWindow
      {
         return _window.findChildByName("task_title_txt") as ITextWindow;
      }
      
      public function get taskDescTxt() : ITextWindow
      {
         return _window.findChildByName("task_desc_txt") as ITextWindow;
      }
      
      public function get infoHoverRegion() : IRegionWindow
      {
         return _window.findChildByName("info_hover_region") as IRegionWindow;
      }
      
      public function get taskImageStaticBitmap() : IStaticBitmapWrapperWindow
      {
         return _window.findChildByName("task_static_bitmap") as IStaticBitmapWrapperWindow;
      }
      
      public function get completionContainer() : _SafeCls_5986
      {
         return _window.findChildByName("completion_cont") as _SafeCls_5986;
      }
      
      public function get rewardsList() : IItemListWindow
      {
         return _window.findChildByName("rewards_list") as IItemListWindow;
      }
      
      public function get claimButtonContainer() : _SafeCls_5986
      {
         return _window.findChildByName("claim_button_container") as _SafeCls_5986;
      }
      
      public function get claimButtonText() : ITextWindow
      {
         return _window.findChildByName("claim_txt") as ITextWindow;
      }
      
      public function get claimButton() : _SafeCls_5973
      {
         return _window.findChildByName("claim_button") as _SafeCls_5973;
      }
      
      public function get progressBarContainer() : _SafeCls_5986
      {
         return _window.findChildByName("progress_bar_wrapper") as _SafeCls_5986;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_2062 = "_-92R"
 * @identifier _SafeCls_2099 = "_-wu"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6057 = "_-P1v"
 * @identifier _SafePkg_1483 = "_-Bs"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_3821 = "_-N1q"
 * @identifier _SafeStr_4060 = "_-51l"
 * @identifier _SafeStr_4177 = "_-Wy"
 * @identifier _SafeStr_6709 = "_-D2B"
 * @identifier _SafeStr_7598 = "_-s8"
 * @identifier _SafeStr_8549 = "_-kl"
 * @identifier _SafeStr_9016 = "_-Tr"
 * @identifier _SafeStr_10157 = "_-bT"
 * @identifier _SafeStr_10232 = "_-G2D"
 * @identifier _SafeStr_10250 = "_-U1U"
 */
