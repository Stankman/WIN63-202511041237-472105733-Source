package com.sulake.habbo.ui.widget.avatarinfo
{
   import com.sulake.habbo.ui.widget.events.RoomWidgetUserInfoUpdateEvent;
   
   public class _SafeCls_6259
   {
      
      private var _SafeStr_9002:Boolean = false;
      
      private var _SafeStr_9091:Boolean = false;
      
      private var _SafeStr_8890:int = 0;
      
      private var _SafeStr_8802:Boolean = false;
      
      private var _SafeStr_9090:Boolean = false;
      
      private var _SafeStr_8702:Boolean = false;
      
      private var _SafeStr_8923:Boolean = false;
      
      private var _SafeStr_9084:Boolean = false;
      
      private var _SafeStr_9046:Boolean = false;
      
      private var _SafeStr_3760:int = 0;
      
      private var _SafeStr_3338:int = 0;
      
      private var _SafeStr_8948:Boolean = false;
      
      private var _SafeStr_9077:Boolean = false;
      
      private var _isGuildRoom:Boolean = false;
      
      private var _SafeStr_9005:int = 0;
      
      private var _SafeStr_8800:int = 0;
      
      private var _SafeStr_8794:int = 0;
      
      private var _SafeStr_3354:Boolean = false;
      
      private var _isAmbassador:Boolean = false;
      
      public function _SafeCls_6259()
      {
         super();
      }
      
      public function get isIgnored() : Boolean
      {
         return _SafeStr_9002;
      }
      
      public function get canTrade() : Boolean
      {
         return _SafeStr_9091;
      }
      
      public function get canTradeReason() : int
      {
         return _SafeStr_8890;
      }
      
      public function get canBeKicked() : Boolean
      {
         return _SafeStr_8802;
      }
      
      public function get canBeBanned() : Boolean
      {
         return _SafeStr_9090;
      }
      
      public function get canBeAskedAsFriend() : Boolean
      {
         return _SafeStr_8923;
      }
      
      public function get amIOwner() : Boolean
      {
         return _SafeStr_9084;
      }
      
      public function get amIAnyRoomController() : Boolean
      {
         return _SafeStr_9046;
      }
      
      public function get respectLeft() : int
      {
         return _SafeStr_3760;
      }
      
      public function get respectReplenishesLeft() : int
      {
         return _SafeStr_3338;
      }
      
      public function get isOwnUser() : Boolean
      {
         return _SafeStr_8948;
      }
      
      public function get allowNameChange() : Boolean
      {
         return _SafeStr_9077;
      }
      
      public function get isGuildRoom() : Boolean
      {
         return _isGuildRoom;
      }
      
      public function get carryItemType() : int
      {
         return _SafeStr_9005;
      }
      
      public function get myRoomControllerLevel() : int
      {
         return _SafeStr_8800;
      }
      
      public function get targetRoomControllerLevel() : int
      {
         return _SafeStr_8794;
      }
      
      public function set isIgnored(param1:Boolean) : void
      {
         _SafeStr_9002 = param1;
      }
      
      public function set canTrade(param1:Boolean) : void
      {
         _SafeStr_9091 = param1;
      }
      
      public function set canTradeReason(param1:int) : void
      {
         _SafeStr_8890 = param1;
      }
      
      public function set canBeKicked(param1:Boolean) : void
      {
         _SafeStr_8802 = param1;
      }
      
      public function set canBeBanned(param1:Boolean) : void
      {
         _SafeStr_9090 = param1;
      }
      
      public function get canBeMuted() : Boolean
      {
         return _SafeStr_8702;
      }
      
      public function set canBeMuted(param1:Boolean) : void
      {
         _SafeStr_8702 = param1;
      }
      
      public function set canBeAskedAsFriend(param1:Boolean) : void
      {
         _SafeStr_8923 = param1;
      }
      
      public function set amIOwner(param1:Boolean) : void
      {
         _SafeStr_9084 = param1;
      }
      
      public function set amIAnyRoomController(param1:Boolean) : void
      {
         _SafeStr_9046 = param1;
      }
      
      public function set respectLeft(param1:int) : void
      {
         _SafeStr_3760 = param1;
      }
      
      public function set respectReplenishesLeft(param1:int) : void
      {
         _SafeStr_3338 = param1;
      }
      
      public function set isOwnUser(param1:Boolean) : void
      {
         _SafeStr_8948 = param1;
      }
      
      public function set allowNameChange(param1:Boolean) : void
      {
         _SafeStr_9077 = param1;
      }
      
      public function set isGuildRoom(param1:Boolean) : void
      {
         _isGuildRoom = param1;
      }
      
      public function set carryItemType(param1:int) : void
      {
         _SafeStr_9005 = param1;
      }
      
      public function set myRoomControllerLevel(param1:int) : void
      {
         _SafeStr_8800 = param1;
      }
      
      public function set targetRoomControllerLevel(param1:int) : void
      {
         _SafeStr_8794 = param1;
      }
      
      public function get isFriend() : Boolean
      {
         return _SafeStr_3354;
      }
      
      public function get isAmbassador() : Boolean
      {
         return _isAmbassador;
      }
      
      public function populate(param1:RoomWidgetUserInfoUpdateEvent) : void
      {
         _SafeStr_9046 = param1.amIAnyRoomController;
         _SafeStr_8800 = param1.myRoomControllerLevel;
         _SafeStr_9084 = param1.amIOwner;
         _SafeStr_8923 = param1.canBeAskedAsFriend;
         _SafeStr_8802 = param1.canBeKicked;
         _SafeStr_9090 = param1.canBeBanned;
         _SafeStr_8702 = param1.canBeMuted;
         _SafeStr_9091 = param1.canTrade;
         _SafeStr_8890 = param1.canTradeReason;
         _SafeStr_9002 = param1.isIgnored;
         _SafeStr_3760 = param1.respectLeft;
         _SafeStr_3338 = param1.respectReplenishesLeft;
         _SafeStr_8948 = param1.type == "RWUIUE_OWN_USER";
         _SafeStr_9077 = param1.allowNameChange;
         _isGuildRoom = param1.isGuildRoom;
         _SafeStr_8794 = param1.targetRoomControllerLevel;
         _SafeStr_9005 = param1.carryItem;
         _SafeStr_3354 = param1.isFriend;
         _isAmbassador = param1.amIAnAmbassador;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6259 = "_-82S"
 * @identifier _SafeStr_3338 = "_-L2J"
 * @identifier _SafeStr_3354 = "_-P1W"
 * @identifier _SafeStr_3760 = "_-pn"
 * @identifier _SafeStr_8702 = "_-HI"
 * @identifier _SafeStr_8794 = "_-K2T"
 * @identifier _SafeStr_8800 = "_-QA"
 * @identifier _SafeStr_8802 = "_-Wc"
 * @identifier _SafeStr_8890 = "_-B2i"
 * @identifier _SafeStr_8923 = "_-FI"
 * @identifier _SafeStr_8948 = "_-3q"
 * @identifier _SafeStr_9002 = "_-w1Z"
 * @identifier _SafeStr_9005 = "_-21R"
 * @identifier _SafeStr_9046 = "_-21o"
 * @identifier _SafeStr_9077 = "_-dV"
 * @identifier _SafeStr_9084 = "_-ww"
 * @identifier _SafeStr_9090 = "_-LR"
 * @identifier _SafeStr_9091 = "_-i14"
 */
