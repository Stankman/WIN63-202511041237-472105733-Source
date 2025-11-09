package com.sulake.habbo.ui.widget.infostand
{
   import com.sulake.habbo.ui.widget.events.RoomWidgetPetInfoUpdateEvent;
   import flash.display.BitmapData;
   
   public class InfoStandPetData
   {
      
      private var _SafeStr_2467:int;
      
      private var _SafeStr_9537:int;
      
      private var _SafeStr_3455:int;
      
      private var _SafeStr_9745:int;
      
      private var _SafeStr_3252:int;
      
      private var _SafeStr_9876:int;
      
      private var _SafeStr_3674:int;
      
      private var _SafeStr_9898:int;
      
      private var _SafeStr_9614:int;
      
      private var _name:String = "";
      
      private var _SafeStr_2601:int = -1;
      
      private var _SafeStr_2391:int;
      
      private var _SafeStr_9748:int;
      
      private var _SafeStr_2940:BitmapData;
      
      private var _SafeStr_9468:Boolean;
      
      private var _SafeStr_3064:int;
      
      private var _ownerName:String;
      
      private var _SafeStr_9763:Boolean;
      
      private var _SafeStr_2934:int;
      
      private var _SafeStr_3595:int;
      
      private var _SafeStr_3304:int;
      
      private var _SafeStr_2623:Array;
      
      private var _SafeStr_3514:int;
      
      private var _SafeStr_3091:int;
      
      private var _SafeStr_3509:Boolean;
      
      private var _SafeStr_3681:int;
      
      private var _SafeStr_3098:int;
      
      private var _SafeStr_3224:int;
      
      public function InfoStandPetData()
      {
         super();
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get id() : int
      {
         return _SafeStr_2601;
      }
      
      public function get type() : int
      {
         return _SafeStr_2391;
      }
      
      public function get race() : int
      {
         return _SafeStr_9748;
      }
      
      public function get image() : BitmapData
      {
         return _SafeStr_2940;
      }
      
      public function get isOwnPet() : Boolean
      {
         return _SafeStr_9468;
      }
      
      public function get ownerId() : int
      {
         return _SafeStr_3064;
      }
      
      public function get ownerName() : String
      {
         return _ownerName;
      }
      
      public function get canRemovePet() : Boolean
      {
         return _SafeStr_9763;
      }
      
      public function get age() : int
      {
         return _SafeStr_3595;
      }
      
      public function get breedId() : int
      {
         return _SafeStr_3304;
      }
      
      public function get skillTresholds() : Array
      {
         return _SafeStr_2623;
      }
      
      public function get accessRights() : int
      {
         return _SafeStr_3514;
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
      
      public function get petRespect() : int
      {
         return _SafeStr_9614;
      }
      
      public function get roomIndex() : int
      {
         return _SafeStr_2934;
      }
      
      public function get rarityLevel() : int
      {
         return _SafeStr_3091;
      }
      
      public function get maxWellBeingSeconds() : int
      {
         return _SafeStr_3681;
      }
      
      public function get remainingWellBeingSeconds() : int
      {
         return _SafeStr_3098;
      }
      
      public function get remainingGrowingSeconds() : int
      {
         return _SafeStr_3224;
      }
      
      public function get hasBreedingPermission() : Boolean
      {
         return _SafeStr_3509;
      }
      
      public function setData(param1:RoomWidgetPetInfoUpdateEvent) : void
      {
         _name = param1.name;
         _SafeStr_2601 = param1.id;
         _SafeStr_2391 = param1.petType;
         _SafeStr_9748 = param1.petRace;
         _SafeStr_2940 = param1.image;
         _SafeStr_9468 = param1.isOwnPet;
         _SafeStr_3064 = param1.ownerId;
         _ownerName = param1.ownerName;
         _SafeStr_9763 = param1.canRemovePet;
         _SafeStr_2467 = param1.level;
         _SafeStr_9537 = param1.levelMax;
         _SafeStr_3455 = param1.experience;
         _SafeStr_9745 = param1.experienceMax;
         _SafeStr_3252 = param1.energy;
         _SafeStr_9876 = param1.energyMax;
         _SafeStr_3674 = param1.nutrition;
         _SafeStr_9898 = param1.nutritionMax;
         _SafeStr_9614 = param1.petRespect;
         _SafeStr_2934 = param1.roomIndex;
         _SafeStr_3595 = param1.age;
         _SafeStr_3304 = param1.breedId;
         _SafeStr_2623 = param1.skillTresholds;
         _SafeStr_3514 = param1.accessRights;
         _SafeStr_3681 = param1.maxWellBeingSeconds;
         _SafeStr_3098 = param1.remainingWellBeingSeconds;
         _SafeStr_3224 = param1.remainingGrowingSeconds;
         _SafeStr_3091 = param1.rarityLevel;
         _SafeStr_3509 = param1.hasBreedingPermission;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_2467 = "_-o5"
 * @identifier _SafeStr_2601 = "_-Zd"
 * @identifier _SafeStr_2623 = "_-61c"
 * @identifier _SafeStr_2934 = "_-U16"
 * @identifier _SafeStr_2940 = "_-41T"
 * @identifier _SafeStr_3064 = "_-NL"
 * @identifier _SafeStr_3091 = "_-TG"
 * @identifier _SafeStr_3098 = "_-p1l"
 * @identifier _SafeStr_3224 = "_-dr"
 * @identifier _SafeStr_3252 = "_-h1g"
 * @identifier _SafeStr_3304 = "_-L3"
 * @identifier _SafeStr_3455 = "_-NY"
 * @identifier _SafeStr_3509 = "_-F2P"
 * @identifier _SafeStr_3514 = "_-32Q"
 * @identifier _SafeStr_3595 = "_-SQ"
 * @identifier _SafeStr_3674 = "_-32c"
 * @identifier _SafeStr_3681 = "_-EP"
 * @identifier _SafeStr_9468 = "_-vF"
 * @identifier _SafeStr_9537 = "_-NZ"
 * @identifier _SafeStr_9614 = "_-pt"
 * @identifier _SafeStr_9745 = "_-X1Q"
 * @identifier _SafeStr_9748 = "_-L1J"
 * @identifier _SafeStr_9763 = "_-91x"
 * @identifier _SafeStr_9876 = "_-51w"
 * @identifier _SafeStr_9898 = "_-Cb"
 */
