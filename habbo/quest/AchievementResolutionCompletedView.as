package com.sulake.habbo.quest
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.window.widgets._SafeCls_6241;
   
   public class AchievementResolutionCompletedView implements _SafeCls_47
   {
      
      private static const _SafeStr_10296:String = "header_button_close";
      
      private static const _SafeStr_10389:String = "cancel_button";
      
      private var _SafeStr_2452:AchievementsResolutionController;
      
      private var _window:_SafeCls_6138;
      
      private var _SafeStr_2786:String;
      
      private var _SafeStr_2748:String;
      
      public function AchievementResolutionCompletedView(param1:AchievementsResolutionController)
      {
         super();
         _SafeStr_2452 = param1;
      }
      
      public function dispose() : void
      {
         _SafeStr_2452 = null;
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2452 != null;
      }
      
      public function get visible() : Boolean
      {
         if(!_window)
         {
            return false;
         }
         return _window.visible;
      }
      
      public function show(param1:String, param2:String) : void
      {
         if(_window == null)
         {
            createWindow();
         }
         initializeWindow();
         _SafeStr_2748 = param1;
         _SafeStr_2786 = param2;
         setBadge(_SafeStr_2786);
         _window.visible = true;
      }
      
      private function createWindow() : void
      {
         _window = _SafeCls_6138(_SafeStr_2452.questEngine.getXmlWindow("AchievementResolutionCompleted"));
         addClickListener("header_button_close");
         addClickListener("cancel_button");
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
         switch(param1.target.name)
         {
            case "header_button_close":
            case "cancel_button":
               close();
         }
      }
      
      private function initializeWindow() : void
      {
         _window.center();
      }
      
      private function setBadge(param1:String) : void
      {
         var _loc3_:_SafeCls_6062 = _window.findChildByName("achievement_badge") as _SafeCls_6062;
         var _loc2_:_SafeCls_6241 = _loc3_.widget as _SafeCls_6241;
         IStaticBitmapWrapperWindow(_SafeCls_5986(_loc3_.rootWindow).findChildByName("bitmap")).assetUri = "common_loading_icon";
         _loc2_.badgeId = param1;
         _loc3_.visible = true;
      }
      
      public function close() : void
      {
         if(_window)
         {
            _window.visible = false;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6241 = "_-aM"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_2748 = "_-p6"
 * @identifier _SafeStr_2786 = "_-t1d"
 * @identifier _SafeStr_10296 = "_-dJ"
 * @identifier _SafeStr_10389 = "_-94"
 */
