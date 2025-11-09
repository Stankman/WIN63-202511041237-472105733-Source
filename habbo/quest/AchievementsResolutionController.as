package com.sulake.habbo.quest
{
   import _SafePkg_629._SafeCls_2048;
   import _SafePkg_629._SafeCls_2047;
   import _SafePkg_235._SafeCls_859;
   import _SafePkg_235._SafeCls_234;
   import _SafePkg_232._SafeCls_2001;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_6061;
   import com.sulake.habbo.window.widgets._SafeCls_6201;
   import com.sulake.habbo.window.widgets._SafeCls_6241;
   
   public class AchievementsResolutionController implements _SafeCls_47
   {
      
      private static const _SafeStr_10296:String = "header_button_close";
      
      private static const _SafeStr_10289:String = "save_button";
      
      private static const _SafeStr_10389:String = "cancel_button";
      
      private static const _SafeStr_10260:String = "ok_button";
      
      private static const ELEM_DISABLED_INFO:String = "disabled.reason";
      
      private var _questEngine:HabboQuestEngine;
      
      private var _window:_SafeCls_6138;
      
      private var _progressView:AchievementResolutionProgressView;
      
      private var _completedView:AchievementResolutionCompletedView;
      
      private var _stuffId:int;
      
      private var _SafeStr_2433:Vector.<_SafeCls_2047>;
      
      private var _selectedAchievementId:int = -1;
      
      private var _endTime:int = -1;
      
      public function AchievementsResolutionController(param1:HabboQuestEngine)
      {
         super();
         _questEngine = param1;
      }
      
      public function dispose() : void
      {
         _questEngine = null;
         if(_window)
         {
            var _loc1_:IItemGridWindow = _window.findChildByName("achievements") as IItemGridWindow;
            if(_progressView)
            {
               _progressView.dispose();
               _progressView = null;
            }
            if(_completedView)
            {
               _completedView.dispose();
               _completedView = null;
            }
            _window.dispose();
            _window = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _questEngine == null;
      }
      
      public function onResolutionAchievements(param1:int, param2:Vector.<_SafeCls_2047>, param3:int) : void
      {
         _stuffId = param1;
         _SafeStr_2433 = param2;
         _endTime = param3;
         if(param2.length == 0)
         {
            return;
         }
         refresh();
         _window.visible = true;
         _selectedAchievementId = _SafeStr_2433[0].achievementId;
         populateAchievementGrid();
         selectAchievement(_selectedAchievementId);
      }
      
      public function onResolutionProgress(param1:int, param2:int, param3:String, param4:int, param5:int, param6:int) : void
      {
         if(!_progressView)
         {
            _progressView = new AchievementResolutionProgressView(this);
         }
         _progressView.show(param1,param2,param3,param4,param5,param6);
      }
      
      public function onResolutionCompleted(param1:String, param2:String) : void
      {
         if(!_completedView)
         {
            _completedView = new AchievementResolutionCompletedView(this);
         }
         _completedView.show(param2,param1);
      }
      
      public function onLevelUp(param1:_SafeCls_2001) : void
      {
         if(_progressView && _progressView.visible && param1.type == _progressView.achievementId)
         {
            _questEngine.send(new _SafeCls_859(_progressView.stuffId,0));
         }
      }
      
      public function onAchievement(param1:_SafeCls_2048) : void
      {
         if(_progressView && _progressView.visible && param1.achievementId == _progressView.achievementId)
         {
            _questEngine.send(new _SafeCls_859(_progressView.stuffId,0));
         }
      }
      
      public function resetResolution(param1:int) : void
      {
         var title:String;
         var summary:String;
         var stuffId:int = param1;
         if(_progressView && _progressView.visible && stuffId == _progressView.stuffId)
         {
            title = "${resolution.reset.confirmation.title}";
            summary = "${resolution.reset.confirmation.text}";
            _questEngine.windowManager.confirm(title,summary,0,function(param1:_SafeCls_6061, param2:_SafeCls_5966):void
            {
               param1.dispose();
               if(param2.type == "WE_OK")
               {
                  _questEngine.send(new _SafeCls_234(stuffId));
                  _questEngine.send(new _SafeCls_859(_progressView.stuffId,0));
               }
            });
         }
      }
      
      private function refresh() : void
      {
         if(_window == null)
         {
            prepareWindow();
         }
         var _loc1_:_SafeCls_6062 = _SafeCls_6062(_window.findChildByName("countdown_widget"));
         var _loc2_:_SafeCls_6201 = _SafeCls_6201(_loc1_.widget);
         _loc2_.seconds = _endTime;
         _loc2_.running = true;
      }
      
      private function prepareWindow() : void
      {
         if(this._window != null)
         {
            return;
         }
         _window = _SafeCls_6138(_questEngine.getXmlWindow("AchievementsResolutions"));
         _window.findChildByTag("close").procedure = onWindowClose;
         _window.center();
         _window.visible = true;
         addClickListener("header_button_close");
         addClickListener("save_button");
         addClickListener("cancel_button");
      }
      
      private function onWindowClose(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            close();
         }
      }
      
      private function addClickListener(param1:String) : void
      {
         var _loc2_:_SafeCls_5959 = _window.findChildByName(param1);
         if(_loc2_ != null)
         {
            _loc2_.addEventListener("WME_CLICK",onMouseClick);
         }
      }
      
      private function onMouseClick(param1:WindowMouseEvent) : void
      {
         var title:String;
         var summary:String;
         var event:WindowMouseEvent = param1;
         switch(event.target.name)
         {
            case "header_button_close":
            case "cancel_button":
               close();
               break;
            case "save_button":
               title = "${resolution.confirmation.title}";
               summary = "${resolution.confirmation.text}";
               close();
               _questEngine.windowManager.confirm(title,summary,0,function(param1:_SafeCls_6061, param2:_SafeCls_5966):void
               {
                  param1.dispose();
                  if(param2.type == "WE_OK")
                  {
                     _questEngine.send(new _SafeCls_859(_stuffId,_selectedAchievementId));
                  }
                  else
                  {
                     _window.visible = true;
                  }
               });
               break;
            case "ok_button":
         }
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
      
      private function populateAchievementGrid() : void
      {
         var _loc3_:_SafeCls_5986 = null;
         var _loc2_:IItemGridWindow = _window.findChildByName("achievements") as IItemGridWindow;
         _loc2_.destroyGridItems();
         var _loc4_:_SafeCls_5959 = _questEngine.getXmlWindow("AchievementSimple");
         for each(var _loc1_ in _SafeStr_2433)
         {
            _loc3_ = _loc4_.clone() as _SafeCls_5986;
            _loc3_.id = _loc1_.achievementId;
            refreshBadgeImage(_loc3_,_loc1_);
            _loc3_.findChildByName("bg_region").procedure = onSelectAchievementProc;
            _loc3_.findChildByName("bg_selected_bitmap").visible = false;
            _loc2_.addGridItem(_loc3_);
         }
      }
      
      private function hiliteGridItem(param1:int, param2:Boolean) : void
      {
         var _loc4_:IItemGridWindow = _window.findChildByName("achievements") as IItemGridWindow;
         var _loc3_:_SafeCls_5986 = _loc4_.getGridItemByID(param1) as _SafeCls_5986;
         if(_loc3_)
         {
            _loc3_.findChildByName("bg_selected_bitmap").visible = param2;
         }
      }
      
      private function selectAchievement(param1:int) : void
      {
         if(_selectedAchievementId != -1)
         {
            hiliteGridItem(_selectedAchievementId,false);
         }
         var _loc2_:_SafeCls_2047 = findAchievement(param1);
         if(_loc2_ == null)
         {
            return;
         }
         _selectedAchievementId = param1;
         hiliteGridItem(_selectedAchievementId,true);
         _window.findChildByName("achievement.name").caption = _questEngine.localization.getBadgeName(_loc2_.badgeId);
         _window.findChildByName("achievement.description").caption = _questEngine.localization.getBadgeDesc(_loc2_.badgeId);
         _window.findChildByName("achievement.level").caption = _loc2_.level.toString();
         _questEngine.localization.registerParameter("resolution.achievement.target.value","level",_loc2_.requiredLevel.toString());
         refreshBadgeImageLarge(_loc2_);
         _loc2_.enabled ? enable() : disable(_loc2_.state);
      }
      
      private function disable(param1:int) : void
      {
         _window.setVisibleChildren(false,["save_button"]);
         _window.setVisibleChildren(true,["disabled.reason"]);
         _window.findChildByName("disabled.reason").caption = "${resolution.disabled." + param1 + "}";
      }
      
      public function enable() : void
      {
         _window.setVisibleChildren(true,["save_button"]);
         _window.setVisibleChildren(false,["disabled.reason"]);
      }
      
      private function onSelectAchievementProc(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         selectAchievement(param2.parent.id);
      }
      
      private function refreshBadgeImage(param1:_SafeCls_5986, param2:_SafeCls_2047) : void
      {
         var _loc4_:_SafeCls_6062 = param1.findChildByName("achievement_pic_bitmap") as _SafeCls_6062;
         var _loc3_:_SafeCls_6241 = _loc4_.widget as _SafeCls_6241;
         if(param2 == null)
         {
            _loc4_.visible = false;
            return;
         }
         IStaticBitmapWrapperWindow(_SafeCls_5986(_loc4_.rootWindow).findChildByName("bitmap")).assetUri = "common_loading_icon";
         _loc3_.badgeId = param2.badgeId;
         _loc3_.greyscale = !param2.enabled;
         _loc4_.visible = true;
      }
      
      private function refreshBadgeImageLarge(param1:_SafeCls_2047) : void
      {
         var _loc3_:_SafeCls_6062 = _window.findChildByName("achievement_badge") as _SafeCls_6062;
         var _loc2_:_SafeCls_6241 = _loc3_.widget as _SafeCls_6241;
         IStaticBitmapWrapperWindow(_SafeCls_5986(_loc3_.rootWindow).findChildByName("bitmap")).assetUri = "common_loading_icon";
         _loc2_.badgeId = param1.badgeId;
         _loc2_.greyscale = !param1.enabled;
         _loc3_.visible = true;
      }
      
      private function findAchievement(param1:int) : _SafeCls_2047
      {
         for each(var _loc2_ in _SafeStr_2433)
         {
            if(_loc2_.achievementId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function get questEngine() : HabboQuestEngine
      {
         return _questEngine;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_234 = "_-sf"
 * @identifier _SafeCls_859 = "_-31k"
 * @identifier _SafeCls_2001 = "_-41A"
 * @identifier _SafeCls_2047 = "_-BJ"
 * @identifier _SafeCls_2048 = "_-2b"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6061 = "_-82X"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6201 = "_-N2Y"
 * @identifier _SafeCls_6241 = "_-aM"
 * @identifier _SafePkg_232 = "_-x9"
 * @identifier _SafePkg_235 = "_-r1T"
 * @identifier _SafePkg_629 = "_-31b"
 * @identifier _SafeStr_2433 = "_-m1b"
 * @identifier _SafeStr_10260 = "_-L2d"
 * @identifier _SafeStr_10289 = "_-M1x"
 * @identifier _SafeStr_10296 = "_-dJ"
 * @identifier _SafeStr_10389 = "_-94"
 */
