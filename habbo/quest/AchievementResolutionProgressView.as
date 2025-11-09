package com.sulake.habbo.quest
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.window.widgets._SafeCls_6201;
   import com.sulake.habbo.window.widgets._SafeCls_6241;
   
   public class AchievementResolutionProgressView implements _SafeCls_47
   {
      
      private static const PROGRESSBAR_LEFT:String = "achieved_left";
      
      private static const PROGRESSBAR_MID:String = "achieved_mid";
      
      private static const PROGRESSBAR_RIGHT:String = "achieved_right";
      
      private var _SafeStr_9649:int;
      
      private var _SafeStr_2452:AchievementsResolutionController;
      
      private var _window:_SafeCls_6138;
      
      private var _stuffId:int;
      
      private var _SafeStr_2684:int;
      
      private var _SafeStr_2786:String;
      
      public function AchievementResolutionProgressView(param1:AchievementsResolutionController)
      {
         super();
         _SafeStr_2452 = param1;
      }
      
      public function dispose() : void
      {
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         _SafeStr_2452 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2452 == null;
      }
      
      public function get achievementId() : int
      {
         return _SafeStr_2684;
      }
      
      public function get stuffId() : int
      {
         return _stuffId;
      }
      
      public function get visible() : Boolean
      {
         if(!_window)
         {
            return false;
         }
         return _window.visible;
      }
      
      public function show(param1:int, param2:int, param3:String, param4:int, param5:int, param6:int) : void
      {
         if(_window == null)
         {
            createWindow();
         }
         if(param2 != _SafeStr_2684)
         {
            initializeWindow();
            _window.center();
         }
         _stuffId = param1;
         _SafeStr_2684 = param2;
         _SafeStr_2786 = param3;
         setProgress(param4,param5);
         setBadge(_SafeStr_2786);
         setLocalizations();
         setCountdown(param6);
         _window.visible = true;
      }
      
      private function setProgress(param1:int, param2:int) : void
      {
         var _loc3_:Number = Math.min(1,param1 / param2);
         if(_loc3_ > 0)
         {
            _window.setVisibleChildren(true,["achieved_left","achieved_mid"]);
            _window.findChildByName("achieved_right").visible = _loc3_ == 1;
         }
         _window.findChildByName("achieved_mid").width = _SafeStr_9649 * _loc3_;
         _SafeStr_2452.questEngine.localization.registerParameter("resolution.progress.progress","progress",param1.toString());
         _SafeStr_2452.questEngine.localization.registerParameter("resolution.progress.progress","total",param2.toString());
      }
      
      private function setBadge(param1:String) : void
      {
         var _loc3_:_SafeCls_6062 = _window.findChildByName("achievement_badge") as _SafeCls_6062;
         var _loc2_:_SafeCls_6241 = _loc3_.widget as _SafeCls_6241;
         IStaticBitmapWrapperWindow(_SafeCls_5986(_loc3_.rootWindow).findChildByName("bitmap")).assetUri = "common_loading_icon";
         _loc2_.badgeId = param1;
         _loc3_.visible = true;
      }
      
      private function setLocalizations() : void
      {
         _window.findChildByName("achievement.name").caption = _SafeStr_2452.questEngine.localization.getBadgeName(_SafeStr_2786);
         _window.findChildByName("achievement.desc").caption = _SafeStr_2452.questEngine.localization.getBadgeDesc(_SafeStr_2786);
      }
      
      private function setCountdown(param1:int) : void
      {
         var _loc2_:_SafeCls_6062 = _SafeCls_6062(_window.findChildByName("time_left_widget"));
         var _loc3_:_SafeCls_6201 = _SafeCls_6201(_loc2_.widget);
         _loc3_.seconds = param1;
         _loc3_.running = true;
      }
      
      private function createWindow() : void
      {
         _window = _SafeCls_6138(_SafeStr_2452.questEngine.getXmlWindow("AchievementResolutionProgress"));
         _window.findChildByTag("close").procedure = onWindowClose;
         _window.findChildByName("reset_button").procedure = onResetButton;
         _SafeStr_9649 = _window.findChildByName("achieved_mid").width;
      }
      
      private function initializeWindow() : void
      {
         _window.center();
         _window.setVisibleChildren(false,["achieved_left","achieved_mid","achieved_right"]);
      }
      
      public function close() : void
      {
         if(_window)
         {
            _window.visible = false;
         }
      }
      
      private function onWindowClose(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            close();
         }
      }
      
      private function onResetButton(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _SafeStr_2452.resetResolution(_stuffId);
            close();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6201 = "_-N2Y"
 * @identifier _SafeCls_6241 = "_-aM"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_2684 = "_-72a"
 * @identifier _SafeStr_2786 = "_-t1d"
 * @identifier _SafeStr_9649 = "_-x6"
 */
