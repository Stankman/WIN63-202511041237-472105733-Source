package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetRentableBotInfoUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const RENTABLE_BOT:String = "RWRBIUE_RENTABLE_BOT";
      
      public static const DEFAULT_BOT_BADGE_ID:String = "RENTABLE_BOT";
      
      private var _name:String = "";
      
      private var _SafeStr_3256:String = "";
      
      private var _SafeStr_3642:int = 0;
      
      private var _SafeStr_2519:String = "";
      
      private var _SafeStr_2223:Array = [];
      
      private var _SafeStr_9587:int = 0;
      
      private var _SafeStr_9479:int = 0;
      
      private var _SafeStr_3064:int;
      
      private var _ownerName:String;
      
      private var _SafeStr_9084:Boolean = false;
      
      private var _SafeStr_9046:Boolean = false;
      
      private var _SafeStr_8800:int = 0;
      
      private var _botSkills:Array;
      
      public function RoomWidgetRentableBotInfoUpdateEvent(param1:Boolean = false, param2:Boolean = false)
      {
         super("RWRBIUE_RENTABLE_BOT",param1,param2);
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
      
      public function set webID(param1:int) : void
      {
         _SafeStr_3642 = param1;
      }
      
      public function get webID() : int
      {
         return _SafeStr_3642;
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
      
      public function get ownerId() : int
      {
         return _SafeStr_3064;
      }
      
      public function set ownerId(param1:int) : void
      {
         _SafeStr_3064 = param1;
      }
      
      public function get ownerName() : String
      {
         return _ownerName;
      }
      
      public function set ownerName(param1:String) : void
      {
         _ownerName = param1;
      }
      
      public function set amIOwner(param1:Boolean) : void
      {
         _SafeStr_9084 = param1;
      }
      
      public function get amIOwner() : Boolean
      {
         return _SafeStr_9084;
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
      
      public function get botSkills() : Array
      {
         return _botSkills;
      }
      
      public function set botSkills(param1:Array) : void
      {
         _botSkills = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2223 = "_-LQ"
 * @identifier _SafeStr_2519 = "_-81N"
 * @identifier _SafeStr_3064 = "_-NL"
 * @identifier _SafeStr_3256 = "_-w2"
 * @identifier _SafeStr_3642 = "_-j1h"
 * @identifier _SafeStr_8800 = "_-QA"
 * @identifier _SafeStr_9046 = "_-21o"
 * @identifier _SafeStr_9084 = "_-ww"
 * @identifier _SafeStr_9479 = "_-Mx"
 * @identifier _SafeStr_9587 = "_-122"
 */
