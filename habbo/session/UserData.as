package com.sulake.habbo.session
{
   public class UserData implements _SafeCls_6113
   {
      
      private var _SafeStr_9667:int = -1;
      
      private var _name:String = "";
      
      private var _SafeStr_2391:int = 0;
      
      private var _SafeStr_2257:String = "";
      
      private var _SafeStr_2519:String = "";
      
      private var _SafeStr_3061:String = "";
      
      private var _achievementScore:int;
      
      private var _SafeStr_3642:int = 0;
      
      private var _SafeStr_3186:String = "";
      
      private var _groupStatus:int = 0;
      
      private var _groupName:String = "";
      
      private var _SafeStr_3064:int = 0;
      
      private var _ownerName:String = "";
      
      private var _SafeStr_3319:int = 0;
      
      private var _SafeStr_3091:int = 0;
      
      private var _SafeStr_2977:Boolean;
      
      private var _SafeStr_2980:Boolean;
      
      private var _SafeStr_3060:Boolean;
      
      private var _SafeStr_2965:Boolean;
      
      private var _SafeStr_2959:Boolean;
      
      private var _SafeStr_3509:Boolean;
      
      private var _botSkills:Array;
      
      private var _SafeStr_9440:Array;
      
      private var _SafeStr_3621:Boolean;
      
      public function UserData(param1:int)
      {
         super();
         _SafeStr_9667 = param1;
      }
      
      public function get roomObjectId() : int
      {
         return _SafeStr_9667;
      }
      
      public function get achievementScore() : int
      {
         return _achievementScore;
      }
      
      public function set achievementScore(param1:int) : void
      {
         _achievementScore = param1;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function set name(param1:String) : void
      {
         _name = param1;
      }
      
      public function get type() : int
      {
         return _SafeStr_2391;
      }
      
      public function set type(param1:int) : void
      {
         _SafeStr_2391 = param1;
      }
      
      public function get sex() : String
      {
         return _SafeStr_2257;
      }
      
      public function set sex(param1:String) : void
      {
         _SafeStr_2257 = param1;
      }
      
      public function get figure() : String
      {
         return _SafeStr_2519;
      }
      
      public function set figure(param1:String) : void
      {
         _SafeStr_2519 = param1;
      }
      
      public function get custom() : String
      {
         return _SafeStr_3061;
      }
      
      public function set custom(param1:String) : void
      {
         _SafeStr_3061 = param1;
      }
      
      public function get webID() : int
      {
         return _SafeStr_3642;
      }
      
      public function set webID(param1:int) : void
      {
         _SafeStr_3642 = param1;
      }
      
      public function get groupID() : String
      {
         return _SafeStr_3186;
      }
      
      public function set groupID(param1:String) : void
      {
         _SafeStr_3186 = param1;
      }
      
      public function get groupName() : String
      {
         return _groupName;
      }
      
      public function set groupName(param1:String) : void
      {
         _groupName = param1;
      }
      
      public function get groupStatus() : int
      {
         return _groupStatus;
      }
      
      public function set groupStatus(param1:int) : void
      {
         _groupStatus = param1;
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
      
      public function get rarityLevel() : int
      {
         return _SafeStr_3091;
      }
      
      public function set rarityLevel(param1:int) : void
      {
         _SafeStr_3091 = param1;
      }
      
      public function get hasSaddle() : Boolean
      {
         return _SafeStr_2977;
      }
      
      public function set hasSaddle(param1:Boolean) : void
      {
         _SafeStr_2977 = param1;
      }
      
      public function get isRiding() : Boolean
      {
         return _SafeStr_2980;
      }
      
      public function set isRiding(param1:Boolean) : void
      {
         _SafeStr_2980 = param1;
      }
      
      public function get canBreed() : Boolean
      {
         return _SafeStr_3060;
      }
      
      public function set canBreed(param1:Boolean) : void
      {
         _SafeStr_3060 = param1;
      }
      
      public function get canHarvest() : Boolean
      {
         return _SafeStr_2965;
      }
      
      public function set canHarvest(param1:Boolean) : void
      {
         _SafeStr_2965 = param1;
      }
      
      public function get canRevive() : Boolean
      {
         return _SafeStr_2959;
      }
      
      public function set canRevive(param1:Boolean) : void
      {
         _SafeStr_2959 = param1;
      }
      
      public function get hasBreedingPermission() : Boolean
      {
         return _SafeStr_3509;
      }
      
      public function set hasBreedingPermission(param1:Boolean) : void
      {
         _SafeStr_3509 = param1;
      }
      
      public function get petLevel() : int
      {
         return _SafeStr_3319;
      }
      
      public function set petLevel(param1:int) : void
      {
         _SafeStr_3319 = param1;
      }
      
      public function get botSkills() : Array
      {
         return _botSkills;
      }
      
      public function set botSkills(param1:Array) : void
      {
         _botSkills = param1;
      }
      
      public function get botSkillData() : Array
      {
         return _SafeStr_9440;
      }
      
      public function set botSkillData(param1:Array) : void
      {
         _SafeStr_9440 = param1;
      }
      
      public function get isModerator() : Boolean
      {
         return _SafeStr_3621;
      }
      
      public function set isModerator(param1:Boolean) : void
      {
         _SafeStr_3621 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6113 = "_-62m"
 * @identifier _SafeStr_2257 = "_-I1W"
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_2519 = "_-81N"
 * @identifier _SafeStr_2959 = "_-DM"
 * @identifier _SafeStr_2965 = "_-c1p"
 * @identifier _SafeStr_2977 = "_-O2B"
 * @identifier _SafeStr_2980 = "_-l4"
 * @identifier _SafeStr_3060 = "_-51H"
 * @identifier _SafeStr_3061 = "_-21g"
 * @identifier _SafeStr_3064 = "_-NL"
 * @identifier _SafeStr_3091 = "_-TG"
 * @identifier _SafeStr_3186 = "_-81V"
 * @identifier _SafeStr_3319 = "_-S1R"
 * @identifier _SafeStr_3509 = "_-F2P"
 * @identifier _SafeStr_3621 = "_-41f"
 * @identifier _SafeStr_3642 = "_-j1h"
 * @identifier _SafeStr_9440 = "_-G21"
 * @identifier _SafeStr_9667 = "_-cx"
 */
