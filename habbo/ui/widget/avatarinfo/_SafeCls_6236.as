package com.sulake.habbo.ui.widget.avatarinfo
{
   import _SafePkg_1689._SafeCls_2060;
   import com.sulake.habbo.ui.widget.events.RoomWidgetRentableBotInfoUpdateEvent;
   
   public class _SafeCls_6236
   {
      
      private var _SafeStr_2485:int = -1;
      
      private var _SafeStr_2934:int;
      
      private var _SafeStr_9002:Boolean = false;
      
      private var _SafeStr_9084:Boolean = false;
      
      private var _SafeStr_9046:Boolean = false;
      
      private var _SafeStr_9005:int = 0;
      
      private var _botSkills:Array;
      
      private var _SafeStr_7755:Array = new Array(0);
      
      private var _name:String;
      
      public function _SafeCls_6236()
      {
         super();
      }
      
      public function set id(param1:int) : void
      {
         _SafeStr_2485 = param1;
      }
      
      public function set roomIndex(param1:int) : void
      {
         _SafeStr_2934 = param1;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get roomIndex() : int
      {
         return _SafeStr_2934;
      }
      
      public function get isIgnored() : Boolean
      {
         return _SafeStr_9002;
      }
      
      public function get amIOwner() : Boolean
      {
         return _SafeStr_9084;
      }
      
      public function get amIAnyRoomController() : Boolean
      {
         return _SafeStr_9046;
      }
      
      public function get carryItemType() : int
      {
         return _SafeStr_9005;
      }
      
      public function set isIgnored(param1:Boolean) : void
      {
         _SafeStr_9002 = param1;
      }
      
      public function set amIOwner(param1:Boolean) : void
      {
         _SafeStr_9084 = param1;
      }
      
      public function set amIAnyRoomController(param1:Boolean) : void
      {
         _SafeStr_9046 = param1;
      }
      
      public function set carryItemType(param1:int) : void
      {
         _SafeStr_9005 = param1;
      }
      
      public function get botSkills() : Array
      {
         return _botSkills;
      }
      
      public function set botSkills(param1:Array) : void
      {
         _botSkills = param1;
      }
      
      public function get botSkillsWithCommands() : Array
      {
         return _SafeStr_7755;
      }
      
      public function set botSkillsWithCommands(param1:Array) : void
      {
         _SafeStr_7755 = param1;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function populate(param1:RoomWidgetRentableBotInfoUpdateEvent) : void
      {
         if(param1.webID != id)
         {
            _SafeStr_7755 = new Array(0);
         }
         id = param1.webID;
         roomIndex = param1.userRoomId;
         amIOwner = param1.amIOwner;
         amIAnyRoomController = param1.amIAnyRoomController;
         carryItemType = param1.carryItem;
         botSkills = param1.botSkills;
         _name = param1.name;
      }
      
      public function cloneAndSetSkillsWithCommands(param1:Array) : void
      {
         _botSkills = [];
         for each(var _loc2_ in param1)
         {
            botSkills.push(_loc2_.id);
         }
         _SafeStr_7755 = param1.concat();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2060 = "_-Dh"
 * @identifier _SafeCls_6236 = "_-72z"
 * @identifier _SafePkg_1689 = "_-ge"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_2934 = "_-U16"
 * @identifier _SafeStr_7755 = "_-C2A"
 * @identifier _SafeStr_9002 = "_-w1Z"
 * @identifier _SafeStr_9005 = "_-21R"
 * @identifier _SafeStr_9046 = "_-21o"
 * @identifier _SafeStr_9084 = "_-ww"
 */
