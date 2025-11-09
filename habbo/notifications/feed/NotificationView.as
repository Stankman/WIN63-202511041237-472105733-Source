package com.sulake.habbo.notifications.feed
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.notifications.HabboNotifications;
   import com.sulake.habbo.notifications.feed.view.content.FeedEntity;
   import com.sulake.habbo.notifications.feed.view.content._SafeCls_6234;
   import com.sulake.habbo.notifications.feed.view.pane.AbstractPane;
   import com.sulake.habbo.notifications.feed.view.pane.InfoPane;
   import com.sulake.habbo.notifications.feed.view.pane.NotificationsPane;
   import com.sulake.habbo.notifications.feed.view.pane.SettingsPane;
   import com.sulake.habbo.notifications.feed.view.pane.StatusPane;
   import com.sulake.habbo.notifications.feed.view.pane.StreamPane;
   import com.sulake.habbo.notifications.feed.view.pane._SafeCls_6308;
   import com.sulake.habbo.window._SafeCls_4295;
   
   public class NotificationView
   {
      
      public static const VIEW_PANE_FEEDS:String = "pane_feeds";
      
      public static const VIEW_PANE_NOTIFICATIONS:String = "pane_notifications";
      
      public static const VIEW_PANE_STREAM:String = "pane_stream";
      
      public static const VIEW_PANE_SETTINGS:String = "pane_settings";
      
      public static const VIEW_PANE_INFO:String = "pane_info";
      
      public static const VIEW_PANE_STATUS:String = "pane_status";
      
      private static const _SafeStr_10616:String = "settings_toggle";
      
      private static const ELEMENT_INFO:String = "info_toggle";
      
      private var _SafeStr_7539:StateController;
      
      private var _SafeStr_6578:HabboNotifications;
      
      private var _SafeStr_2452:NotificationController;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_6805:_SafeCls_58;
      
      public function NotificationView(param1:NotificationController, param2:HabboNotifications)
      {
         super();
         _SafeStr_2452 = param1;
         _SafeStr_6578 = param2;
         _SafeStr_7539 = new StateController();
         FeedEntity.assignHandles(windowManager,assets,localization,param1);
         setupUserInterface();
         closePaneLevel(2);
         switchToPane("pane_notifications");
         setVisibilityState(1);
      }
      
      public function dispose() : void
      {
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_6805)
         {
            for each(var _loc1_ in _SafeStr_6805)
            {
               _loc1_.dispose();
            }
            _SafeStr_6805.dispose();
            _SafeStr_6805 = null;
         }
         FeedEntity.removeHandles();
         _SafeStr_2452 = null;
         _SafeStr_7539 = null;
         _SafeStr_6578 = null;
      }
      
      public function get windowManager() : _SafeCls_4295
      {
         return _SafeStr_6578.windowManager;
      }
      
      public function get assets() : _SafeCls_55
      {
         return _SafeStr_6578.assets;
      }
      
      public function get localization() : _SafeCls_52
      {
         return _SafeStr_6578.localization;
      }
      
      public function get controller() : NotificationController
      {
         return _SafeStr_2452;
      }
      
      private function setupUserInterface() : void
      {
         if(_window)
         {
            return;
         }
         _window = _SafeStr_6578.windowManager.buildFromXML(_SafeStr_6578.assets.getAssetByName("feed_display_xml").content as XML) as _SafeCls_5986;
         _window.height = _window.desktop.height;
         _window.setParamFlag(64);
         _window.setParamFlag(2048);
         _window.findChildByName("settings_toggle").addEventListener("WME_CLICK",onSettingsToggle);
         _window.findChildByName("info_toggle").addEventListener("WME_CLICK",onInfoToggle);
         _SafeStr_6805 = new _SafeCls_58();
         _SafeStr_6805.add("pane_notifications",new NotificationsPane("pane_notifications",this,_window.findChildByName("pane_notifications") as _SafeCls_5986));
         _SafeStr_6805.add("pane_stream",new StreamPane("pane_stream",this,_window.findChildByName("pane_stream") as _SafeCls_5986));
         _SafeStr_6805.add("pane_info",new InfoPane("pane_info",this,_window.findChildByName("pane_info") as _SafeCls_5986));
         _SafeStr_6805.add("pane_settings",new SettingsPane("pane_settings",this,_window.findChildByName("pane_settings") as _SafeCls_5986));
         _SafeStr_6805.add("pane_status",new StatusPane("pane_status",this,_window.findChildByName("pane_status") as _SafeCls_5986));
      }
      
      public function toggleMinimized() : void
      {
         switch(_SafeStr_7539.currentState() - 1)
         {
            case 0:
               setVisibilityState(2);
               break;
            case 1:
               setVisibilityState(1);
         }
      }
      
      public function setVisibilityState(param1:int) : void
      {
         var _loc2_:_SafeCls_5986 = null;
         var _loc3_:int = _SafeStr_7539.requestState(param1);
         switch(_loc3_)
         {
            case 0:
               _window.x = _window.desktop.width;
               _window.visible = false;
               break;
            case 1:
               _window.visible = true;
               _loc2_ = _window.findChildByName("main_view") as _SafeCls_5986;
               _window.x = _window.desktop.width - (_window.width - _loc2_.width);
               break;
            case 2:
               _window.visible = true;
               _window.x = _window.desktop.width - _window.width;
         }
      }
      
      public function setViewEnabled(param1:Boolean) : void
      {
         _SafeStr_7539.setEnabled(param1);
         setVisibilityState(_SafeStr_7539.currentState());
      }
      
      public function setGameMode(param1:Boolean) : void
      {
         _SafeStr_7539.setGameMode(param1);
         setVisibilityState(_SafeStr_7539.currentState());
      }
      
      public function switchToPane(param1:String) : void
      {
         var _loc2_:_SafeCls_6308 = _SafeStr_6805.getValue(param1);
         if(!_loc2_)
         {
            return;
         }
         closePaneLevel(_loc2_.paneLevel);
         _loc2_.isVisible = true;
      }
      
      public function closePaneLevel(param1:int) : void
      {
         for each(var _loc2_ in _SafeStr_6805)
         {
            if(_loc2_.paneLevel == param1)
            {
               _loc2_.isVisible = false;
            }
         }
      }
      
      public function addNotificationFeedItem(param1:int, param2:_SafeCls_6234) : void
      {
         (_SafeStr_6805.getValue("pane_notifications") as NotificationsPane).addItem(param1,param2);
      }
      
      public function addStreamFeedItem(param1:_SafeCls_6234) : void
      {
         (_SafeStr_6805.getValue("pane_stream") as StreamPane).addItem(param1);
      }
      
      public function removeStreamItems() : void
      {
      }
      
      private function onSettingsToggle(param1:WindowMouseEvent) : void
      {
         var _loc2_:_SafeCls_6308 = _SafeStr_6805.getValue("pane_settings") as _SafeCls_6308;
         if(_loc2_)
         {
            if(_loc2_.isVisible)
            {
               closePaneLevel(2);
            }
            else
            {
               switchToPane("pane_settings");
            }
         }
      }
      
      private function onInfoToggle(param1:WindowMouseEvent) : void
      {
         var _loc2_:_SafeCls_6308 = _SafeStr_6805.getValue("pane_info") as _SafeCls_6308;
         if(_loc2_)
         {
            if(_loc2_.isVisible)
            {
               closePaneLevel(2);
            }
            else
            {
               switchToPane("pane_info");
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6234 = "_-ON"
 * @identifier _SafeCls_6308 = "_-jR"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_6578 = "_-w1v"
 * @identifier _SafeStr_6805 = "_-xq"
 * @identifier _SafeStr_7539 = "_-H1H"
 * @identifier _SafeStr_10616 = "_-02S"
 */
