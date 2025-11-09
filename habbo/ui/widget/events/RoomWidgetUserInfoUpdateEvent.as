package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetUserInfoUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const OWN_USER:String = "RWUIUE_OWN_USER";
      
      public static const BOT:String = "RWUIUE_BOT";
      
      public static const PEER:String = "RWUIUE_PEER";
      
      public static const TRADE_REASON_OK:int = 0;
      
      public static const TRADE_REASON_SHUTDOWN:int = 2;
      
      public static const TRADE_REASON_NO_TRADINGROOM:int = 3;
      
      public static const DEFAULT_BOT_BADGE_ID:String = "BOT";
      
      private var _name:String = "";
      
      private var _SafeStr_3256:String = "";
      
      private var _achievementScore:int;
      
      private var _SafeStr_3642:int = 0;
      
      private var _SafeStr_10029:int = 0;
      
      private var _SafeStr_3373:int;
      
      private var _SafeStr_2519:String = "";
      
      private var _SafeStr_2223:Array = [];
      
      private var _groupId:int = 0;
      
      private var _groupName:String = "";
      
      private var _SafeStr_9554:String = "";
      
      private var _SafeStr_9587:int = 0;
      
      private var _SafeStr_9479:int = 0;
      
      private var _SafeStr_8876:Boolean = false;
      
      private var _realName:String = "";
      
      private var _SafeStr_9077:Boolean = false;
      
      private var _SafeStr_9084:Boolean = false;
      
      private var _SafeStr_9046:Boolean = false;
      
      private var _SafeStr_8800:int = 0;
      
      private var _SafeStr_8923:Boolean = false;
      
      private var _SafeStr_8802:Boolean = false;
      
      private var _SafeStr_9090:Boolean = false;
      
      private var _SafeStr_8702:Boolean = false;
      
      private var _SafeStr_3760:int = 0;
      
      private var _SafeStr_3338:int = 0;
      
      private var _SafeStr_9002:Boolean = false;
      
      private var _isGuildRoom:Boolean = false;
      
      private var _SafeStr_9091:Boolean = false;
      
      private var _SafeStr_8890:int = 0;
      
      private var _SafeStr_8794:int = 0;
      
      private var _SafeStr_3354:Boolean = false;
      
      private var _isAmbassador:Boolean = false;
      
      public function RoomWidgetUserInfoUpdateEvent(param1:String, param2:Boolean = false, param3:Boolean = false)
      {
         super(param1,param2,param3);
      }
      
      public function set name(param1:String) : void
      {
         _name = param1;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function set motto(param1:String) : void
      {
         _SafeStr_3256 = param1;
      }
      
      public function get motto() : String
      {
         return _SafeStr_3256;
      }
      
      public function set achievementScore(param1:int) : void
      {
         _achievementScore = param1;
      }
      
      public function get achievementScore() : int
      {
         return _achievementScore;
      }
      
      public function set webID(param1:int) : void
      {
         _SafeStr_3642 = param1;
      }
      
      public function get webID() : int
      {
         return _SafeStr_3642;
      }
      
      public function set xp(param1:int) : void
      {
         _SafeStr_10029 = param1;
      }
      
      public function get xp() : int
      {
         return _SafeStr_10029;
      }
      
      public function set userType(param1:int) : void
      {
         _SafeStr_3373 = param1;
      }
      
      public function get userType() : int
      {
         return _SafeStr_3373;
      }
      
      public function set figure(param1:String) : void
      {
         _SafeStr_2519 = param1;
      }
      
      public function get figure() : String
      {
         return _SafeStr_2519;
      }
      
      public function set badges(param1:Array) : void
      {
         _SafeStr_2223 = param1;
      }
      
      public function get badges() : Array
      {
         return _SafeStr_2223;
      }
      
      public function set groupId(param1:int) : void
      {
         _groupId = param1;
      }
      
      public function get groupId() : int
      {
         return _groupId;
      }
      
      public function set groupName(param1:String) : void
      {
         _groupName = param1;
      }
      
      public function get groupName() : String
      {
         return _groupName;
      }
      
      public function set groupBadgeId(param1:String) : void
      {
         _SafeStr_9554 = param1;
      }
      
      public function get groupBadgeId() : String
      {
         return _SafeStr_9554;
      }
      
      public function set canBeAskedAsFriend(param1:Boolean) : void
      {
         _SafeStr_8923 = param1;
      }
      
      public function get canBeAskedAsFriend() : Boolean
      {
         return _SafeStr_8923;
      }
      
      public function set respectLeft(param1:int) : void
      {
         _SafeStr_3760 = param1;
      }
      
      public function get respectLeft() : int
      {
         return _SafeStr_3760;
      }
      
      public function get respectReplenishesLeft() : int
      {
         return _SafeStr_3338;
      }
      
      public function set respectReplenishesLeft(param1:int) : void
      {
         _SafeStr_3338 = param1;
      }
      
      public function set isIgnored(param1:Boolean) : void
      {
         _SafeStr_9002 = param1;
      }
      
      public function get isIgnored() : Boolean
      {
         return _SafeStr_9002;
      }
      
      public function set amIOwner(param1:Boolean) : void
      {
         _SafeStr_9084 = param1;
      }
      
      public function get amIOwner() : Boolean
      {
         return _SafeStr_9084;
      }
      
      public function set isGuildRoom(param1:Boolean) : void
      {
         _isGuildRoom = param1;
      }
      
      public function get isGuildRoom() : Boolean
      {
         return _isGuildRoom;
      }
      
      public function set myRoomControllerLevel(param1:int) : void
      {
         _SafeStr_8800 = param1;
      }
      
      public function get myRoomControllerLevel() : int
      {
         return _SafeStr_8800;
      }
      
      public function set amIAnyRoomController(param1:Boolean) : void
      {
         _SafeStr_9046 = param1;
      }
      
      public function get amIAnyRoomController() : Boolean
      {
         return _SafeStr_9046;
      }
      
      public function set canTrade(param1:Boolean) : void
      {
         _SafeStr_9091 = param1;
      }
      
      public function get canTrade() : Boolean
      {
         return _SafeStr_9091;
      }
      
      public function set canTradeReason(param1:int) : void
      {
         _SafeStr_8890 = param1;
      }
      
      public function get canTradeReason() : int
      {
         return _SafeStr_8890;
      }
      
      public function set canBeKicked(param1:Boolean) : void
      {
         _SafeStr_8802 = param1;
      }
      
      public function get canBeKicked() : Boolean
      {
         return _SafeStr_8802;
      }
      
      public function set canBeBanned(param1:Boolean) : void
      {
         _SafeStr_9090 = param1;
      }
      
      public function get canBeBanned() : Boolean
      {
         return _SafeStr_9090;
      }
      
      public function get canBeMuted() : Boolean
      {
         return _SafeStr_8702;
      }
      
      public function set canBeMuted(param1:Boolean) : void
      {
         _SafeStr_8702 = param1;
      }
      
      public function set targetRoomControllerLevel(param1:int) : void
      {
         _SafeStr_8794 = param1;
      }
      
      public function get targetRoomControllerLevel() : int
      {
         return _SafeStr_8794;
      }
      
      public function set carryItem(param1:int) : void
      {
         _SafeStr_9587 = param1;
      }
      
      public function get carryItem() : int
      {
         return _SafeStr_9587;
      }
      
      public function set userRoomId(param1:int) : void
      {
         _SafeStr_9479 = param1;
      }
      
      public function get userRoomId() : int
      {
         return _SafeStr_9479;
      }
      
      public function set isSpectatorMode(param1:Boolean) : void
      {
         _SafeStr_8876 = param1;
      }
      
      public function get isSpectatorMode() : Boolean
      {
         return _SafeStr_8876;
      }
      
      public function set realName(param1:String) : void
      {
         _realName = param1;
      }
      
      public function get realName() : String
      {
         return _realName;
      }
      
      public function set allowNameChange(param1:Boolean) : void
      {
         _SafeStr_9077 = param1;
      }
      
      public function get allowNameChange() : Boolean
      {
         return _SafeStr_9077;
      }
      
      public function get isFriend() : Boolean
      {
         return _SafeStr_3354;
      }
      
      public function set isFriend(param1:Boolean) : void
      {
         _SafeStr_3354 = param1;
      }
      
      public function get amIAnAmbassador() : Boolean
      {
         return _isAmbassador;
      }
      
      public function set amIAnAmbassador(param1:Boolean) : void
      {
         _isAmbassador = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2223 = "_-LQ"
 * @identifier _SafeStr_2519 = "_-81N"
 * @identifier _SafeStr_3256 = "_-w2"
 * @identifier _SafeStr_3338 = "_-L2J"
 * @identifier _SafeStr_3354 = "_-P1W"
 * @identifier _SafeStr_3373 = "_-D1G"
 * @identifier _SafeStr_3642 = "_-j1h"
 * @identifier _SafeStr_3760 = "_-pn"
 * @identifier _SafeStr_8702 = "_-HI"
 * @identifier _SafeStr_8794 = "_-K2T"
 * @identifier _SafeStr_8800 = "_-QA"
 * @identifier _SafeStr_8802 = "_-Wc"
 * @identifier _SafeStr_8876 = "_-7N"
 * @identifier _SafeStr_8890 = "_-B2i"
 * @identifier _SafeStr_8923 = "_-FI"
 * @identifier _SafeStr_9002 = "_-w1Z"
 * @identifier _SafeStr_9046 = "_-21o"
 * @identifier _SafeStr_9077 = "_-dV"
 * @identifier _SafeStr_9084 = "_-ww"
 * @identifier _SafeStr_9090 = "_-LR"
 * @identifier _SafeStr_9091 = "_-i14"
 * @identifier _SafeStr_9479 = "_-Mx"
 * @identifier _SafeStr_9554 = "_-q1O"
 * @identifier _SafeStr_9587 = "_-122"
 * @identifier _SafeStr_10029 = "_-3y"
 */
