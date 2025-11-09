package com.sulake.habbo.ui.widget.infostand
{
   import com.sulake.habbo.ui.widget.events.RoomWidgetRentableBotInfoUpdateEvent;
   
   public class InfoStandRentableBotData
   {
      
      private var _SafeStr_2533:int = 0;
      
      private var _name:String = "";
      
      private var _SafeStr_2223:Array = [];
      
      private var _SafeStr_9587:int = 0;
      
      private var _SafeStr_9479:int = 0;
      
      private var _SafeStr_9084:Boolean;
      
      private var _SafeStr_9046:Boolean;
      
      private var _botSkills:Array;
      
      public function InfoStandRentableBotData()
      {
         super();
      }
      
      public function set userId(param1:int) : void
      {
         _SafeStr_2533 = param1;
      }
      
      public function set name(param1:String) : void
      {
         _name = param1;
      }
      
      public function set badges(param1:Array) : void
      {
         _SafeStr_2223 = param1;
      }
      
      public function set carryItem(param1:int) : void
      {
         _SafeStr_9587 = param1;
      }
      
      public function set userRoomId(param1:int) : void
      {
         _SafeStr_9479 = param1;
      }
      
      public function set amIOwner(param1:Boolean) : void
      {
         _SafeStr_9084 = param1;
      }
      
      public function set amIAnyRoomController(param1:Boolean) : void
      {
         _SafeStr_9046 = param1;
      }
      
      public function get userId() : int
      {
         return _SafeStr_2533;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get badges() : Array
      {
         return _SafeStr_2223.slice();
      }
      
      public function get carryItem() : int
      {
         return _SafeStr_9587;
      }
      
      public function get userRoomId() : int
      {
         return _SafeStr_9479;
      }
      
      public function get amIOwner() : Boolean
      {
         return _SafeStr_9084;
      }
      
      public function get amIAnyRoomController() : Boolean
      {
         return _SafeStr_9046;
      }
      
      public function get botSkills() : Array
      {
         return _botSkills;
      }
      
      public function set botSkills(param1:Array) : void
      {
         _botSkills = param1;
      }
      
      public function setData(param1:RoomWidgetRentableBotInfoUpdateEvent) : void
      {
         userId = param1.webID;
         name = param1.name;
         badges = param1.badges;
         carryItem = param1.carryItem;
         userRoomId = param1.userRoomId;
         amIOwner = param1.amIOwner;
         amIAnyRoomController = param1.amIAnyRoomController;
         botSkills = param1.botSkills;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2223 = "_-LQ"
 * @identifier _SafeStr_2533 = "_-g1E"
 * @identifier _SafeStr_9046 = "_-21o"
 * @identifier _SafeStr_9084 = "_-ww"
 * @identifier _SafeStr_9479 = "_-Mx"
 * @identifier _SafeStr_9587 = "_-122"
 */
