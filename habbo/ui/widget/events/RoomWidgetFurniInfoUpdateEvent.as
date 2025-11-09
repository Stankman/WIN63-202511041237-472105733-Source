package com.sulake.habbo.ui.widget.events
{
   import com.sulake.habbo.room.IStuffData;
   import flash.display.BitmapData;
   
   public class RoomWidgetFurniInfoUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const FURNI:String = "RWFIUE_FURNI";
      
      private var _SafeStr_2485:int = 0;
      
      private var _SafeStr_2537:int = 0;
      
      private var _name:String = "";
      
      private var _SafeStr_2525:String = "";
      
      private var _SafeStr_2940:BitmapData = null;
      
      private var _SafeStr_2592:int = 0;
      
      private var _SafeStr_2936:Boolean = false;
      
      private var _SafeStr_9779:Boolean = false;
      
      private var _SafeStr_8571:Boolean = false;
      
      private var _SafeStr_3783:int = 0;
      
      private var _SafeStr_9742:Boolean = false;
      
      private var _SafeStr_9906:int = -1;
      
      private var _SafeStr_10500:int = -1;
      
      private var _SafeStr_9835:int = -1;
      
      private var _SafeStr_2730:String = "";
      
      private var _SafeStr_2757:Boolean = false;
      
      private var _SafeStr_3054:IStuffData = null;
      
      private var _groupId:int = 0;
      
      private var _SafeStr_3064:int = 0;
      
      private var _ownerName:String = "";
      
      private var _SafeStr_3214:int = 0;
      
      private var _SafeStr_10440:int = -1;
      
      private var _SafeStr_9787:int = -1;
      
      private var _purchaseCouldBeUsedForBuyout:Boolean;
      
      private var _rentCouldBeUsedForBuyout:Boolean;
      
      private var _SafeStr_9933:Boolean;
      
      private var _SafeStr_9659:Boolean;
      
      private var _SafeStr_9981:int = -1;
      
      public function RoomWidgetFurniInfoUpdateEvent(param1:String, param2:Boolean = false, param3:Boolean = false)
      {
         super(param1,param2,param3);
      }
      
      public function set id(param1:int) : void
      {
         _SafeStr_2485 = param1;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function set category(param1:int) : void
      {
         _SafeStr_2537 = param1;
      }
      
      public function get category() : int
      {
         return _SafeStr_2537;
      }
      
      public function set name(param1:String) : void
      {
         _name = param1;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function set description(param1:String) : void
      {
         _SafeStr_2525 = param1;
      }
      
      public function get description() : String
      {
         return _SafeStr_2525;
      }
      
      public function set image(param1:BitmapData) : void
      {
         _SafeStr_2940 = param1;
      }
      
      public function get image() : BitmapData
      {
         return _SafeStr_2940;
      }
      
      public function set isWallItem(param1:Boolean) : void
      {
         _SafeStr_2936 = param1;
      }
      
      public function get isWallItem() : Boolean
      {
         return _SafeStr_2936;
      }
      
      public function set isStickie(param1:Boolean) : void
      {
         _SafeStr_9779 = param1;
      }
      
      public function get isStickie() : Boolean
      {
         return _SafeStr_9779;
      }
      
      public function set isRoomOwner(param1:Boolean) : void
      {
         _SafeStr_8571 = param1;
      }
      
      public function get isRoomOwner() : Boolean
      {
         return _SafeStr_8571;
      }
      
      public function set roomControllerLevel(param1:int) : void
      {
         _SafeStr_3783 = param1;
      }
      
      public function get roomControllerLevel() : int
      {
         return _SafeStr_3783;
      }
      
      public function set isAnyRoomController(param1:Boolean) : void
      {
         _SafeStr_9742 = param1;
      }
      
      public function get isAnyRoomController() : Boolean
      {
         return _SafeStr_9742;
      }
      
      public function set expiration(param1:int) : void
      {
         _SafeStr_9906 = param1;
      }
      
      public function get expiration() : int
      {
         return _SafeStr_9906;
      }
      
      public function set purchaseOfferId(param1:int) : void
      {
         _SafeStr_9835 = param1;
      }
      
      public function get purchaseOfferId() : int
      {
         return _SafeStr_9835;
      }
      
      public function get bcOfferId() : int
      {
         return _SafeStr_9981;
      }
      
      public function set bcOfferId(param1:int) : void
      {
         _SafeStr_9981 = param1;
      }
      
      public function set extraParam(param1:String) : void
      {
         _SafeStr_2730 = param1;
      }
      
      public function get extraParam() : String
      {
         return _SafeStr_2730;
      }
      
      public function set isOwner(param1:Boolean) : void
      {
         _SafeStr_2757 = param1;
      }
      
      public function get isOwner() : Boolean
      {
         return _SafeStr_2757;
      }
      
      public function set stuffData(param1:IStuffData) : void
      {
         _SafeStr_3054 = param1;
      }
      
      public function get stuffData() : IStuffData
      {
         return _SafeStr_3054;
      }
      
      public function set groupId(param1:int) : void
      {
         _groupId = param1;
      }
      
      public function get groupId() : int
      {
         return _groupId;
      }
      
      public function set ownerId(param1:int) : void
      {
         _SafeStr_3064 = param1;
      }
      
      public function get ownerId() : int
      {
         return _SafeStr_3064;
      }
      
      public function set ownerName(param1:String) : void
      {
         _ownerName = param1;
      }
      
      public function get ownerName() : String
      {
         return _ownerName;
      }
      
      public function set usagePolicy(param1:int) : void
      {
         _SafeStr_3214 = param1;
      }
      
      public function get usagePolicy() : int
      {
         return _SafeStr_3214;
      }
      
      public function set rentOfferId(param1:int) : void
      {
         _SafeStr_9787 = param1;
      }
      
      public function get rentOfferId() : int
      {
         return _SafeStr_9787;
      }
      
      public function get purchaseCouldBeUsedForBuyout() : Boolean
      {
         return _purchaseCouldBeUsedForBuyout;
      }
      
      public function set purchaseCouldBeUsedForBuyout(param1:Boolean) : void
      {
         _purchaseCouldBeUsedForBuyout = param1;
      }
      
      public function get rentCouldBeUsedForBuyout() : Boolean
      {
         return _rentCouldBeUsedForBuyout;
      }
      
      public function set rentCouldBeUsedForBuyout(param1:Boolean) : void
      {
         _rentCouldBeUsedForBuyout = param1;
      }
      
      public function get availableForBuildersClub() : Boolean
      {
         return _SafeStr_9933;
      }
      
      public function set availableForBuildersClub(param1:Boolean) : void
      {
         _SafeStr_9933 = param1;
      }
      
      public function get isNft() : Boolean
      {
         return _SafeStr_9659;
      }
      
      public function set isNft(param1:Boolean) : void
      {
         _SafeStr_9659 = param1;
      }
      
      public function get classId() : int
      {
         return _SafeStr_2592;
      }
      
      public function set classId(param1:int) : void
      {
         _SafeStr_2592 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_2525 = "_-61b"
 * @identifier _SafeStr_2537 = "_-mx"
 * @identifier _SafeStr_2592 = "_-P5"
 * @identifier _SafeStr_2730 = "_-A2G"
 * @identifier _SafeStr_2757 = "_-xQ"
 * @identifier _SafeStr_2936 = "_-9w"
 * @identifier _SafeStr_2940 = "_-41T"
 * @identifier _SafeStr_3054 = "_-l1z"
 * @identifier _SafeStr_3064 = "_-NL"
 * @identifier _SafeStr_3214 = "_-518"
 * @identifier _SafeStr_3783 = "_-T1S"
 * @identifier _SafeStr_8571 = "_-g2"
 * @identifier _SafeStr_9659 = "_-R1Q"
 * @identifier _SafeStr_9742 = "_-Q1Y"
 * @identifier _SafeStr_9779 = "_-T14"
 * @identifier _SafeStr_9787 = "_-LN"
 * @identifier _SafeStr_9835 = "_-tS"
 * @identifier _SafeStr_9906 = "_-N3"
 * @identifier _SafeStr_9933 = "_-x1C"
 * @identifier _SafeStr_9981 = "_-S5"
 * @identifier _SafeStr_10440 = "_-GD"
 * @identifier _SafeStr_10500 = "_-212"
 */
