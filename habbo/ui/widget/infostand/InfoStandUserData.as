package com.sulake.habbo.ui.widget.infostand
{
   import com.sulake.habbo.ui.widget.events.RoomWidgetUserInfoUpdateEvent;
   
   public class InfoStandUserData
   {
      
      private var _SafeStr_2533:int = 0;
      
      private var _userName:String = "";
      
      private var _SafeStr_2223:Array = [];
      
      private var _groupId:int = 0;
      
      private var _groupName:String = "";
      
      private var _SafeStr_9554:String = "";
      
      private var _SafeStr_3760:int = 0;
      
      private var _SafeStr_3338:int = 0;
      
      private var _SafeStr_9587:int = 0;
      
      private var _SafeStr_9479:int = 0;
      
      private var _SafeStr_2391:String;
      
      private var _SafeStr_3748:int = 0;
      
      public function InfoStandUserData()
      {
         super();
      }
      
      public function set userId(param1:int) : void
      {
         _SafeStr_2533 = param1;
      }
      
      public function set userName(param1:String) : void
      {
         _userName = param1;
      }
      
      public function set badges(param1:Array) : void
      {
         _SafeStr_2223 = param1;
      }
      
      public function set groupId(param1:int) : void
      {
         _groupId = param1;
      }
      
      public function set groupName(param1:String) : void
      {
         _groupName = param1;
      }
      
      public function set groupBadgeId(param1:String) : void
      {
         _SafeStr_9554 = param1;
      }
      
      public function set respectLeft(param1:int) : void
      {
         _SafeStr_3760 = param1;
      }
      
      public function set respectReplenishesLeft(param1:int) : void
      {
         _SafeStr_3338 = param1;
      }
      
      public function set carryItem(param1:int) : void
      {
         _SafeStr_9587 = param1;
      }
      
      public function set userRoomId(param1:int) : void
      {
         _SafeStr_9479 = param1;
      }
      
      public function set type(param1:String) : void
      {
         _SafeStr_2391 = param1;
      }
      
      public function set petRespectLeft(param1:int) : void
      {
         _SafeStr_3748 = param1;
      }
      
      public function get userId() : int
      {
         return _SafeStr_2533;
      }
      
      public function get userName() : String
      {
         return _userName;
      }
      
      public function get badges() : Array
      {
         return _SafeStr_2223.slice();
      }
      
      public function get groupId() : int
      {
         return _groupId;
      }
      
      public function get groupName() : String
      {
         return _groupName;
      }
      
      public function get groupBadgeId() : String
      {
         return _SafeStr_9554;
      }
      
      public function get respectLeft() : int
      {
         return _SafeStr_3760;
      }
      
      public function get respectReplenishesLeft() : int
      {
         return _SafeStr_3338;
      }
      
      public function get carryItem() : int
      {
         return _SafeStr_9587;
      }
      
      public function get userRoomId() : int
      {
         return _SafeStr_9479;
      }
      
      public function get type() : String
      {
         return _SafeStr_2391;
      }
      
      public function get petRespectLeft() : int
      {
         return _SafeStr_3748;
      }
      
      public function isBot() : Boolean
      {
         return type == "RWUIUE_BOT";
      }
      
      public function setData(param1:RoomWidgetUserInfoUpdateEvent) : void
      {
         userId = param1.webID;
         userName = param1.name;
         badges = param1.badges;
         groupId = param1.groupId;
         groupName = param1.groupName;
         groupBadgeId = param1.groupBadgeId;
         respectLeft = param1.respectLeft;
         respectReplenishesLeft = param1.respectReplenishesLeft;
         carryItem = param1.carryItem;
         userRoomId = param1.userRoomId;
         type = param1.type;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2223 = "_-LQ"
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_2533 = "_-g1E"
 * @identifier _SafeStr_3338 = "_-L2J"
 * @identifier _SafeStr_3748 = "_-JO"
 * @identifier _SafeStr_3760 = "_-pn"
 * @identifier _SafeStr_9479 = "_-Mx"
 * @identifier _SafeStr_9554 = "_-q1O"
 * @identifier _SafeStr_9587 = "_-122"
 */
