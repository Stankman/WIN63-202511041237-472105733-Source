package com.sulake.habbo.notifications.feed
{
   import com.sulake.habbo.notifications.HabboNotifications;
   import com.sulake.habbo.notifications.feed.data.GenericNotificationItemData;
   import com.sulake.habbo.notifications.feed.view.content.EntityFactory;
   import com.sulake.habbo.notifications.feed.view.content._SafeCls_6234;
   import com.sulake.habbo.session.events.RoomSessionEvent;
   import com.sulake.habbo.utils.HabboWebTools;
   
   public class NotificationController
   {
      
      private var _SafeStr_6578:HabboNotifications;
      
      private var _SafeStr_7320:NotificationView;
      
      private var _SafeStr_7311:FeedSettings;
      
      private var _SafeStr_8301:EntityFactory;
      
      public function NotificationController(param1:HabboNotifications)
      {
         super();
         _SafeStr_6578 = param1;
         _SafeStr_7311 = new FeedSettings(this);
         _SafeStr_7320 = new NotificationView(this,param1);
         _SafeStr_8301 = new EntityFactory();
         _SafeStr_6578.roomSessionManager.events.addEventListener("RSE_CREATED",roomSessionStateEventHandler);
         _SafeStr_6578.roomSessionManager.events.addEventListener("RSE_STARTED",roomSessionStateEventHandler);
         _SafeStr_6578.roomSessionManager.events.addEventListener("RSE_ENDED",roomSessionStateEventHandler);
      }
      
      public function dispose() : void
      {
         if(_SafeStr_7320)
         {
            _SafeStr_7320.dispose();
            _SafeStr_7320 = null;
         }
         _SafeStr_6578.roomSessionManager.events.removeEventListener("RSE_CREATED",roomSessionStateEventHandler);
         _SafeStr_6578.roomSessionManager.events.removeEventListener("RSE_STARTED",roomSessionStateEventHandler);
         _SafeStr_6578.roomSessionManager.events.removeEventListener("RSE_ENDED",roomSessionStateEventHandler);
         _SafeStr_6578 = null;
         if(_SafeStr_7311)
         {
            _SafeStr_7311.dispose();
            _SafeStr_7311 = null;
         }
         if(_SafeStr_8301)
         {
            _SafeStr_8301.dispose();
            _SafeStr_8301 = null;
         }
      }
      
      private function roomSessionStateEventHandler(param1:RoomSessionEvent) : void
      {
         switch(param1.type)
         {
            case "RSE_CREATED":
            case "RSE_STARTED":
            case "RSE_ENDED":
               if(_SafeStr_7320)
               {
                  _SafeStr_7320.setGameMode(param1.session.isGameSession);
               }
         }
      }
      
      public function setFeedEnabled(param1:Boolean) : void
      {
         if(_SafeStr_7320)
         {
            _SafeStr_7320.setViewEnabled(param1);
         }
      }
      
      public function getSettings() : FeedSettings
      {
         return _SafeStr_7311;
      }
      
      public function updateFeedCategoryFiltering() : void
      {
      }
      
      public function addFeedItem(param1:int, param2:GenericNotificationItemData) : void
      {
         var _loc3_:_SafeCls_6234 = _SafeStr_8301.createNotificationEntity(param2);
         _SafeStr_7320.addNotificationFeedItem(param1,_loc3_);
      }
      
      public function executeAction(param1:String) : void
      {
         if(param1.indexOf("http") == 0)
         {
            HabboWebTools.openWebPage(param1);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6234 = "_-ON"
 * @identifier _SafeStr_6578 = "_-w1v"
 * @identifier _SafeStr_7311 = "_-g1W"
 * @identifier _SafeStr_7320 = "_-Eh"
 * @identifier _SafeStr_8301 = "_-r1D"
 */
