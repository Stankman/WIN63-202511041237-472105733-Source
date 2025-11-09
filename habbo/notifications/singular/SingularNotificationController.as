package com.sulake.habbo.notifications.singular
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.localization.ILocalization;
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.utils._SafeCls_6166;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.habbo.notifications.HabboNotifications;
   import com.sulake.habbo.session.events.BadgeImageReadyEvent;
   import com.sulake.room.utils.RoomEnterEffect;
   import flash.display.BitmapData;
   import flash.events.TimerEvent;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   import flash.utils.setTimeout;
   
   public class SingularNotificationController implements _SafeCls_75
   {
      
      private static const MODERATION_DISCLAIMER_DELAY_MS:int = 5000;
      
      private var _notifications:HabboNotifications;
      
      private var _SafeStr_8433:Array;
      
      private var _SafeStr_8140:_SafeCls_58;
      
      private var _SafeStr_7388:HabboNotificationViewManager;
      
      private var _SafeStr_8227:HabboAlertDialogManager;
      
      private var _SafeStr_9454:Boolean;
      
      private var _SafeStr_7745:ClubGiftNotification;
      
      private var _SafeStr_8110:Vector.<NewFeatureNotification>;
      
      private var _SafeStr_7440:SafetyLockedNotification;
      
      private var _SafeStr_10136:Dictionary;
      
      private var _SafeStr_7199:Timer;
      
      private var _SafeStr_2472:Boolean;
      
      public function SingularNotificationController(param1:HabboNotifications)
      {
         super();
         _notifications = param1;
         _SafeStr_8433 = [];
         _SafeStr_8140 = new _SafeCls_58();
         _SafeStr_10136 = new Dictionary();
         _SafeStr_8227 = new HabboAlertDialogManager(_notifications.windowManager,_notifications.localization,_notifications.habboHelp);
         var _loc8_:IAsset = _notifications.assetLibrary.getAssetByName("habbo_notifications_config_xml");
         var _loc2_:XmlAsset = XmlAsset(_loc8_);
         if(_loc2_ != null)
         {
            _SafeCls_6166.parseVariableList(XML(_loc2_.content).children(),_SafeStr_8140);
         }
         var _loc6_:_SafeCls_58 = _SafeStr_8140["styles"];
         if(_loc6_ != null)
         {
            var _loc5_:int = 0;
            while(0 < _loc6_.length)
            {
               var _loc7_:_SafeCls_58 = _loc6_.getWithIndex(0);
               if(_loc7_["icon"] != null)
               {
                  var _loc3_:BitmapDataAsset = _notifications.assetLibrary.getAssetByName(null["icon"]) as BitmapDataAsset;
                  var _loc4_:BitmapData = null.content as BitmapData;
                  null["icon"] = null;
               }
               _loc5_++;
            }
         }
         _SafeStr_7388 = new HabboNotificationViewManager(_notifications,_notifications.assetLibrary,_notifications.windowManager,_notifications.toolBar,_SafeStr_8140["styles"],_SafeStr_8140);
         _notifications.sessionDataManager.events.addEventListener("BIRE_BADGE_IMAGE_READY",onBadgeImage);
         _notifications.registerUpdateReceiver(this,2);
         setTimeout(maybeShowNewFeatureNotification,2000);
      }
      
      public function get alertDialogManager() : HabboAlertDialogManager
      {
         return _SafeStr_8227;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_7199)
         {
            _SafeStr_7199.removeEventListener("timerComplete",onShowModerationDisclaimer);
            _SafeStr_7199 = null;
         }
         if(_SafeStr_7388 != null)
         {
            _SafeStr_7388.dispose();
            _SafeStr_7388 = null;
         }
         if(_SafeStr_8227 != null)
         {
            _SafeStr_8227.dispose();
            _SafeStr_8227 = null;
         }
         if(_SafeStr_7745 != null)
         {
            _SafeStr_7745.dispose();
            _SafeStr_7745 = null;
         }
         if(_SafeStr_8110 != null)
         {
            for each(var _loc1_ in _SafeStr_8110)
            {
               _loc1_.dispose();
            }
            _SafeStr_8110 = null;
         }
         if(_SafeStr_7440 != null)
         {
            _SafeStr_7440.dispose();
            _SafeStr_7440 = null;
         }
         if(_notifications != null)
         {
            _notifications.removeUpdateReceiver(this);
            _notifications = null;
         }
         _SafeStr_2472 = true;
      }
      
      public function update(param1:uint) : void
      {
         var _loc2_:HabboNotificationItem = null;
         if(_SafeStr_8433.length > 0 && _SafeStr_7388.isSpaceAvailable())
         {
            _loc2_ = getNextItemFromQueue();
            if(!_SafeStr_7388.showItem(_loc2_))
            {
               _loc2_.dispose();
            }
         }
      }
      
      public function addItem(param1:String, param2:String, param3:BitmapData, param4:String = null, param5:String = null, param6:String = null, param7:Array = null) : int
      {
         if(_notifications.disabled)
         {
            return 0;
         }
         var _loc9_:_SafeCls_58 = _SafeStr_8140["styles"];
         if(_loc9_ == null)
         {
            return 0;
         }
         var _loc11_:_SafeCls_58 = _loc9_[param2];
         if(_loc11_ == null)
         {
            return 0;
         }
         var _loc10_:HabboNotificationItemStyle = new HabboNotificationItemStyle(_loc11_,param3,param4,true,param5,param7 == null ? [] : param7,param2);
         if(param6)
         {
            _loc10_.internalLink = param6;
         }
         var _loc8_:HabboNotificationItem = new HabboNotificationItem(param1,_loc10_,this);
         _SafeStr_8433.push(_loc8_);
         return _SafeStr_8433.length;
      }
      
      private function getNextItemFromQueue() : HabboNotificationItem
      {
         var _loc1_:Array = _SafeStr_8433.splice(0,1);
         return _loc1_[0] as HabboNotificationItem;
      }
      
      public function addSongPlayingNotification(param1:String, param2:String) : void
      {
         _notifications.localization.registerParameter("soundmachine.notification.playing","songname",param1);
         _notifications.localization.registerParameter("soundmachine.notification.playing","songauthor",param2);
         var _loc3_:ILocalization = _notifications.localization.getLocalizationRaw("soundmachine.notification.playing");
         if(_loc3_)
         {
            addItem(_loc3_.value,"soundmachine",null);
         }
      }
      
      public function onInternalLink(param1:String) : void
      {
         _notifications.createLinkEvent(param1);
      }
      
      private function onShowModerationDisclaimer(param1:TimerEvent) : void
      {
         _SafeStr_7199.removeEventListener("timerComplete",onShowModerationDisclaimer);
         _SafeStr_7199 = null;
         showModerationDisclaimer();
      }
      
      public function showModerationDisclaimer() : void
      {
         var _loc1_:String = null;
         if(RoomEnterEffect.isRunning())
         {
            if(_SafeStr_7199 == null)
            {
               _SafeStr_7199 = new Timer(RoomEnterEffect.totalRunningTime + 5000,1);
               _SafeStr_7199.addEventListener("timerComplete",onShowModerationDisclaimer);
               _SafeStr_7199.start();
            }
         }
         else if(!_SafeStr_9454)
         {
            _loc1_ = _notifications.localization.getLocalization("mod.chatdisclaimer","NA");
            this.addItem(_loc1_,"info",null);
            _SafeStr_9454 = true;
            _SafeCls_48.log("DISPLAYED MOD INFO: " + _loc1_);
         }
      }
      
      public function showClubGiftNotification(param1:int) : void
      {
         if(_SafeStr_7745 && (_SafeStr_7745.visible || _SafeStr_7745.isCancelled))
         {
            return;
         }
         _SafeStr_7745 = new ClubGiftNotification(param1,_notifications.assets,_notifications.windowManager,_notifications.catalog,_notifications.toolBar);
      }
      
      public function maybeShowNewFeatureNotification() : void
      {
         _SafeStr_8110 = new Vector.<NewFeatureNotification>();
         var _loc1_:Array = _notifications.getProperty("notifications.new_feature.active").split(",");
         for each(var _loc2_ in _loc1_)
         {
            if(_loc2_.length != 0)
            {
               _SafeStr_8110.push(new NewFeatureNotification(_notifications.assets,_notifications.windowManager,_notifications.toolBar,_notifications.localization,_notifications,_loc2_));
            }
         }
      }
      
      public function showSafetyLockedNotification(param1:int) : void
      {
         if(_SafeStr_7440 && _SafeStr_7440.visible)
         {
            return;
         }
         _SafeStr_7440 = new SafetyLockedNotification(param1,_notifications.assets,_notifications.windowManager,_notifications.catalog,_notifications.toolBar);
      }
      
      public function hideSafetyLockedNotification() : void
      {
         if(!_SafeStr_7440)
         {
            return;
         }
         _SafeStr_7440.dispose();
      }
      
      private function onBadgeImage(param1:BadgeImageReadyEvent) : void
      {
         if(param1 != null && this._SafeStr_7388 != null)
         {
            _SafeStr_7388.replaceIcon(param1);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_6166 = "_-K23"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_7199 = "_-413"
 * @identifier _SafeStr_7388 = "_-57"
 * @identifier _SafeStr_7440 = "_-B2D"
 * @identifier _SafeStr_7745 = "_-hB"
 * @identifier _SafeStr_8110 = "_-82u"
 * @identifier _SafeStr_8140 = "_-u1C"
 * @identifier _SafeStr_8227 = "_-X8"
 * @identifier _SafeStr_8433 = "_-F1O"
 * @identifier _SafeStr_9454 = "_-h1Y"
 * @identifier _SafeStr_10136 = "_-NN"
 */
