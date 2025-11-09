package com.sulake.habbo.session
{
   public class PetInfo implements IPetInfo
   {
      
      private var _SafeStr_2601:int;
      
      private var _SafeStr_2467:int;
      
      private var _SafeStr_9537:int;
      
      private var _SafeStr_3455:int;
      
      private var _SafeStr_9745:int;
      
      private var _SafeStr_3252:int;
      
      private var _SafeStr_9876:int;
      
      private var _SafeStr_3674:int;
      
      private var _SafeStr_9898:int;
      
      private var _SafeStr_3064:int;
      
      private var _ownerName:String;
      
      private var _SafeStr_3508:int;
      
      private var _SafeStr_3595:int;
      
      private var _SafeStr_3304:int;
      
      private var _SafeStr_3007:Boolean;
      
      private var _SafeStr_2980:Boolean;
      
      private var _SafeStr_3060:Boolean;
      
      private var _SafeStr_2623:Array;
      
      private var _SafeStr_3514:int;
      
      private var _SafeStr_2965:Boolean;
      
      private var _SafeStr_2959:Boolean;
      
      private var _SafeStr_3681:int;
      
      private var _SafeStr_3098:int;
      
      private var _SafeStr_3224:int;
      
      private var _SafeStr_3091:int;
      
      private var _SafeStr_3509:Boolean;
      
      private var _SafeStr_10186:int = 7;
      
      public function PetInfo()
      {
         super();
      }
      
      public function get petId() : int
      {
         return _SafeStr_2601;
      }
      
      public function get level() : int
      {
         return _SafeStr_2467;
      }
      
      public function get levelMax() : int
      {
         return _SafeStr_9537;
      }
      
      public function get experience() : int
      {
         return _SafeStr_3455;
      }
      
      public function get experienceMax() : int
      {
         return _SafeStr_9745;
      }
      
      public function get energy() : int
      {
         return _SafeStr_3252;
      }
      
      public function get energyMax() : int
      {
         return _SafeStr_9876;
      }
      
      public function get nutrition() : int
      {
         return _SafeStr_3674;
      }
      
      public function get nutritionMax() : int
      {
         return _SafeStr_9898;
      }
      
      public function get ownerId() : int
      {
         return _SafeStr_3064;
      }
      
      public function get ownerName() : String
      {
         return _ownerName;
      }
      
      public function get respect() : int
      {
         return _SafeStr_3508;
      }
      
      public function get age() : int
      {
         return _SafeStr_3595;
      }
      
      public function get breedId() : int
      {
         return _SafeStr_3304;
      }
      
      public function get hasFreeSaddle() : Boolean
      {
         return _SafeStr_3007;
      }
      
      public function get isRiding() : Boolean
      {
         return _SafeStr_2980;
      }
      
      public function get skillTresholds() : Array
      {
         return _SafeStr_2623;
      }
      
      public function get accessRights() : int
      {
         return _SafeStr_3514;
      }
      
      public function get canBreed() : Boolean
      {
         return _SafeStr_3060;
      }
      
      public function get canHarvest() : Boolean
      {
         return _SafeStr_2965;
      }
      
      public function get canRevive() : Boolean
      {
         return _SafeStr_2959;
      }
      
      public function get rarityLevel() : int
      {
         return _SafeStr_3091;
      }
      
      public function set petId(param1:int) : void
      {
         _SafeStr_2601 = param1;
      }
      
      public function set level(param1:int) : void
      {
         _SafeStr_2467 = param1;
      }
      
      public function set levelMax(param1:int) : void
      {
         _SafeStr_9537 = param1;
      }
      
      public function set experience(param1:int) : void
      {
         _SafeStr_3455 = param1;
      }
      
      public function set experienceMax(param1:int) : void
      {
         _SafeStr_9745 = param1;
      }
      
      public function set energy(param1:int) : void
      {
         _SafeStr_3252 = param1;
      }
      
      public function set energyMax(param1:int) : void
      {
         _SafeStr_9876 = param1;
      }
      
      public function set nutrition(param1:int) : void
      {
         _SafeStr_3674 = param1;
      }
      
      public function set nutritionMax(param1:int) : void
      {
         _SafeStr_9898 = param1;
      }
      
      public function set ownerId(param1:int) : void
      {
         _SafeStr_3064 = param1;
      }
      
      public function set ownerName(param1:String) : void
      {
         _ownerName = param1;
      }
      
      public function set respect(param1:int) : void
      {
         _SafeStr_3508 = param1;
      }
      
      public function set age(param1:int) : void
      {
         _SafeStr_3595 = param1;
      }
      
      public function set breedId(param1:int) : void
      {
         _SafeStr_3304 = param1;
      }
      
      public function set hasFreeSaddle(param1:Boolean) : void
      {
         _SafeStr_3007 = param1;
      }
      
      public function set isRiding(param1:Boolean) : void
      {
         _SafeStr_2980 = param1;
      }
      
      public function set skillTresholds(param1:Array) : void
      {
         _SafeStr_2623 = param1;
      }
      
      public function set accessRights(param1:int) : void
      {
         _SafeStr_3514 = param1;
      }
      
      public function set canBreed(param1:Boolean) : void
      {
         _SafeStr_3060 = param1;
      }
      
      public function set canHarvest(param1:Boolean) : void
      {
         _SafeStr_2965 = param1;
      }
      
      public function set canRevive(param1:Boolean) : void
      {
         _SafeStr_2959 = param1;
      }
      
      public function get maxWellBeingSeconds() : int
      {
         return _SafeStr_3681;
      }
      
      public function set maxWellBeingSeconds(param1:int) : void
      {
         _SafeStr_3681 = param1;
      }
      
      public function get remainingWellBeingSeconds() : int
      {
         return _SafeStr_3098;
      }
      
      public function set remainingWellBeingSeconds(param1:int) : void
      {
         _SafeStr_3098 = param1;
      }
      
      public function get remainingGrowingSeconds() : int
      {
         return _SafeStr_3224;
      }
      
      public function set remainingGrowingSeconds(param1:int) : void
      {
         _SafeStr_3224 = param1;
      }
      
      public function set rarityLevel(param1:int) : void
      {
         _SafeStr_3091 = param1;
      }
      
      public function get hasBreedingPermission() : Boolean
      {
         return _SafeStr_3509;
      }
      
      public function set hasBreedingPermission(param1:Boolean) : void
      {
         _SafeStr_3509 = param1;
      }
      
      public function get adultLevel() : int
      {
         return _SafeStr_10186;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2467 = "_-o5"
 * @identifier _SafeStr_2601 = "_-Zd"
 * @identifier _SafeStr_2623 = "_-61c"
 * @identifier _SafeStr_2959 = "_-DM"
 * @identifier _SafeStr_2965 = "_-c1p"
 * @identifier _SafeStr_2980 = "_-l4"
 * @identifier _SafeStr_3007 = "_-61T"
 * @identifier _SafeStr_3060 = "_-51H"
 * @identifier _SafeStr_3064 = "_-NL"
 * @identifier _SafeStr_3091 = "_-TG"
 * @identifier _SafeStr_3098 = "_-p1l"
 * @identifier _SafeStr_3224 = "_-dr"
 * @identifier _SafeStr_3252 = "_-h1g"
 * @identifier _SafeStr_3304 = "_-L3"
 * @identifier _SafeStr_3455 = "_-NY"
 * @identifier _SafeStr_3508 = "_-Xm"
 * @identifier _SafeStr_3509 = "_-F2P"
 * @identifier _SafeStr_3514 = "_-32Q"
 * @identifier _SafeStr_3595 = "_-SQ"
 * @identifier _SafeStr_3674 = "_-32c"
 * @identifier _SafeStr_3681 = "_-EP"
 * @identifier _SafeStr_9537 = "_-NZ"
 * @identifier _SafeStr_9745 = "_-X1Q"
 * @identifier _SafeStr_9876 = "_-51w"
 * @identifier _SafeStr_9898 = "_-Cb"
 * @identifier _SafeStr_10186 = "_-BT"
 */
