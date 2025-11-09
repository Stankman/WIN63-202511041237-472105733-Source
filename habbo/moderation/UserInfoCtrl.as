package com.sulake.habbo.moderation
{
   import _SafePkg_301._SafeCls_1989;
   import _SafePkg_1374._SafeCls_2046;
   import _SafePkg_329._SafeCls_497;
   import _SafePkg_329._SafeCls_972;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   
   public class UserInfoCtrl implements _SafeCls_47, _SafeCls_6248
   {
      
      private static const secsInMinute:int = 60;
      
      private static const secsInHour:int = 3600;
      
      private static const secsInDay:int = 86400;
      
      private static const secsInYear:int = 31536000;
      
      private var _callerFrame:_SafeCls_6138;
      
      private var _main:ModerationManager;
      
      private var _SafeStr_2533:int;
      
      private var _SafeStr_8855:_SafeCls_2046;
      
      private var _SafeStr_2158:_SafeCls_1989;
      
      private var _SafeStr_8186:_SafeCls_5986;
      
      private var _openToolsBelow:Boolean;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_7635:IssueHandler;
      
      public function UserInfoCtrl(param1:_SafeCls_6138, param2:ModerationManager, param3:_SafeCls_2046, param4:IssueHandler = null, param5:Boolean = false)
      {
         super();
         _callerFrame = param1;
         _main = param2;
         _SafeStr_8855 = param3;
         _openToolsBelow = param5;
         _SafeStr_7635 = param4;
      }
      
      public static function formatTime(param1:int) : String
      {
         if(param1 < 2 * 60)
         {
            return param1 + " secs ago";
         }
         if(param1 < 2 * 3600)
         {
            return Math.round(param1 / 60) + " mins ago";
         }
         if(param1 < 2 * 86400)
         {
            return Math.round(param1 / 3600) + " hours ago";
         }
         if(param1 < 2 * 31536000)
         {
            return Math.round(param1 / 86400) + " days ago";
         }
         return Math.round(param1 / 31536000) + " years ago";
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function load(param1:_SafeCls_5986, param2:int) : void
      {
         _SafeStr_8186 = param1;
         _SafeStr_2533 = param2;
         _SafeStr_2158 = null;
         refresh();
         _main.messageHandler.addUserInfoListener(this);
         _main.connection.send(new _SafeCls_497(param2));
      }
      
      public function onUserInfo(param1:_SafeCls_1989) : void
      {
         if(param1.userId != _SafeStr_2533)
         {
            return;
         }
         _SafeStr_2158 = param1;
         refresh();
      }
      
      public function refresh() : void
      {
         if(_SafeStr_8186.disposed)
         {
            return;
         }
         var _loc1_:_SafeCls_5986 = prepare();
         if(_SafeStr_2158 == null)
         {
            _loc1_.findChildByName("fields").visible = false;
            _loc1_.findChildByName("loading_txt").visible = true;
            return;
         }
         _loc1_.findChildByName("fields").visible = true;
         _loc1_.findChildByName("loading_txt").visible = false;
         setTxt(_loc1_,"name_txt",_SafeStr_2158.userName);
         setTxt(_loc1_,"registered_txt",formatTime(_SafeStr_2158.registrationAgeInMinutes * 60));
         setTxt(_loc1_,"cfh_count_txt","" + _SafeStr_2158.cfhCount);
         setAlertTxt(_loc1_,"abusive_cfh_count_txt",_SafeStr_2158.abusiveCfhCount);
         setAlertTxt(_loc1_,"caution_count_txt",_SafeStr_2158.cautionCount);
         setAlertTxt(_loc1_,"ban_count_txt",_SafeStr_2158.banCount);
         setAlertTxt(_loc1_,"trading_lock_count_txt",_SafeStr_2158.tradingLockCount);
         setTxt(_loc1_,"trading_lock_expiry_txt",_SafeStr_2158.tradingExpiryDate,"No active lock");
         setTxt(_loc1_,"last_login_txt",formatTime(_SafeStr_2158.minutesSinceLastLogin * 60));
         setTxt(_loc1_,"online_txt",_SafeStr_2158.online ? "Yes" : "No");
         setTxt(_loc1_,"last_purchase_txt",_SafeStr_2158.lastPurchaseDate,"No purchases");
         setTxt(_loc1_,"email_address_txt",_SafeStr_2158.primaryEmailAddress,"No email found");
         setTxt(_loc1_,"id_bans_txt","" + _SafeStr_2158.identityRelatedBanCount);
         setTxt(_loc1_,"user_class_txt",_SafeStr_2158.userClassification,"-");
         setTxt(_loc1_,"last_sanction_time_txt",_SafeStr_2158.lastSanctionTime);
         if(_SafeStr_2158.sanctionAgeHours <= 48)
         {
            (_loc1_.findChildByName("last_sanction_time_txt") as ITextWindow).textColor = 255 * (48 - _SafeStr_2158.sanctionAgeHours) / 48 << 16;
         }
         if(_SafeStr_2158.primaryEmailAddress == "No identity")
         {
            _loc1_.findChildByName("modaction_but").disable();
         }
         _SafeCls_48.log("USER: " + _SafeStr_2158.userName + ", " + _SafeStr_2158.banCount + ", " + _SafeStr_2158.cautionCount);
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         _main.messageHandler.removeUserInfoListener(this);
         _callerFrame = null;
         _main = null;
         _SafeStr_2158 = null;
         _SafeStr_8186 = null;
      }
      
      private function prepare() : _SafeCls_5986
      {
         var _loc1_:_SafeCls_5986 = _SafeCls_5986(_SafeStr_8186.findChildByName("user_info"));
         if(_loc1_ == null)
         {
            _loc1_ = _SafeCls_5986(_main.getXmlWindow("user_info"));
            _SafeStr_8186.addChild(_loc1_);
         }
         _loc1_.findChildByName("chatlog_but").procedure = onChatlogButton;
         _loc1_.findChildByName("roomvisits_but").procedure = onRoomVisitsButton;
         _loc1_.findChildByName("habboinfotool_but").procedure = onHabboInfoToolButton;
         _loc1_.findChildByName("message_but").procedure = onMessageButton;
         _loc1_.findChildByName("modaction_but").procedure = onModActionButton;
         _loc1_.findChildByName("view_caution_count_txt").procedure = onViewCautions;
         _loc1_.findChildByName("view_ban_count_txt").procedure = onViewBans;
         _loc1_.findChildByName("view_trading_lock_count_txt").procedure = onViewTradingLocks;
         _loc1_.findChildByName("view_id_bans_txt").procedure = onViewIDBans;
         return _loc1_;
      }
      
      private function setAlertTxt(param1:_SafeCls_5986, param2:String, param3:int) : void
      {
         var _loc5_:_SafeCls_5959 = param1.findChildByName(param2);
         var _loc4_:_SafeCls_5959 = param1.findChildByName("view_" + param2);
         if(_loc4_ != null)
         {
            _loc4_.visible = param3 > 0;
         }
         _loc5_.caption = "" + param3;
      }
      
      private function setTxt(param1:_SafeCls_5986, param2:String, param3:String, param4:String = "") : void
      {
         var _loc5_:_SafeCls_5959 = ITextWindow(param1.findChildByName(param2));
         if(!param3 || param3.length == 0)
         {
            _loc5_.caption = param4;
         }
         else
         {
            _loc5_.caption = param3;
         }
      }
      
      private function onChatlogButton(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         trackAction("chatLog");
         _main.windowTracker.show(new ChatlogCtrl(new _SafeCls_972(_SafeStr_2158.userId),_main,5,_SafeStr_2158.userId),_callerFrame,_openToolsBelow,false,true);
      }
      
      private function onRoomVisitsButton(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _main.windowTracker.show(new RoomVisitsCtrl(_main,_SafeStr_2158.userId),_callerFrame,_openToolsBelow,false,true);
      }
      
      private function onHabboInfoToolButton(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         trackAction("openInfoTool");
         _main.openHkPage("habboinfotool.url",_SafeStr_2158.userName);
      }
      
      private function onMessageButton(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         trackAction("openSendMessage");
         _main.windowTracker.show(new SendMsgsCtrl(_main,_SafeStr_2158.userId,_SafeStr_2158.userName,_SafeStr_8855),_callerFrame,_openToolsBelow,false,true);
      }
      
      private function onModActionButton(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         trackAction("openModAction");
         _main.windowTracker.show(new ModActionCtrl(_main,_SafeStr_2158.userId,_SafeStr_2158.userName,_SafeStr_8855,this),_callerFrame,_openToolsBelow,false,true);
      }
      
      private function onViewCautions(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         trackAction("viewCautions");
         showModeratorLog();
      }
      
      private function onViewBans(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         trackAction("viewBans");
         showModeratorLog();
      }
      
      private function onViewTradingLocks(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         trackAction("viewTradingLocks");
         showModeratorLog();
      }
      
      private function onViewIDBans(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         trackAction("viewIdentityInfo");
         showIdentityInformation();
      }
      
      private function showModeratorLog() : void
      {
         _main.openHkPage("moderatoractionlog.url",_SafeStr_2158.userName);
      }
      
      private function showIdentityInformation() : void
      {
         _main.openHkPage("identityinformationtool.url","" + _SafeStr_2158.identityId);
      }
      
      internal function logEvent(param1:String, param2:String) : void
      {
         if(_main != null)
         {
            _main.logEvent(param1,param2);
         }
      }
      
      internal function trackAction(param1:String) : void
      {
         if(_SafeStr_7635 == null || _SafeStr_7635.disposed)
         {
            _main.trackGoogle("userInfo_" + param1);
         }
         else if(this == _SafeStr_7635.callerUserInfo)
         {
            _SafeStr_7635.trackAction("callerUserInfo_" + param1);
         }
         else if(this == _SafeStr_7635.reportedUserInfo)
         {
            _SafeStr_7635.trackAction("reportedUserInfo_" + param1);
         }
         else
         {
            _SafeStr_7635.trackAction("userInfo_" + param1);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_497 = "_-Ar"
 * @identifier _SafeCls_972 = "_-U"
 * @identifier _SafeCls_1989 = "_-n1y"
 * @identifier _SafeCls_2046 = "_-B1R"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6248 = "_-lP"
 * @identifier _SafePkg_301 = "_-AE"
 * @identifier _SafePkg_329 = "_-vg"
 * @identifier _SafePkg_1374 = "_-PG"
 * @identifier _SafeStr_2158 = "_-G1A"
 * @identifier _SafeStr_2533 = "_-g1E"
 * @identifier _SafeStr_7635 = "_-s1h"
 * @identifier _SafeStr_8186 = "_-QX"
 * @identifier _SafeStr_8855 = "_-jZ"
 */
