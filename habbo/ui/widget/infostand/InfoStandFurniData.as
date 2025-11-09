package com.sulake.habbo.ui.widget.infostand
{
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.habbo.ui.widget.events.RoomWidgetFurniInfoUpdateEvent;
   import flash.display.BitmapData;
   
   public class InfoStandFurniData
   {
      
      private var _SafeStr_2485:int = 0;
      
      private var _SafeStr_2537:int = 0;
      
      private var _name:String = "";
      
      private var _SafeStr_2525:String = "";
      
      private var _SafeStr_2940:BitmapData;
      
      private var _SafeStr_2592:int;
      
      private var _SafeStr_9835:int = -1;
      
      private var _SafeStr_2730:String = "";
      
      private var _SafeStr_3054:IStuffData = null;
      
      private var _groupId:int;
      
      private var _SafeStr_3064:int = 0;
      
      private var _ownerName:String = "";
      
      private var _SafeStr_9787:int = -1;
      
      private var _SafeStr_9933:Boolean = false;
      
      private var _SafeStr_9981:int = -1;
      
      public function InfoStandFurniData()
      {
         super();
      }
      
      public function set id(param1:int) : void
      {
         _SafeStr_2485 = param1;
      }
      
      public function set category(param1:int) : void
      {
         _SafeStr_2537 = param1;
      }
      
      public function set name(param1:String) : void
      {
         _name = param1;
      }
      
      public function set description(param1:String) : void
      {
         _SafeStr_2525 = param1;
      }
      
      public function set image(param1:BitmapData) : void
      {
         _SafeStr_2940 = param1;
      }
      
      public function set classId(param1:int) : void
      {
         _SafeStr_2592 = param1;
      }
      
      public function set purchaseOfferId(param1:int) : void
      {
         _SafeStr_9835 = param1;
      }
      
      public function set bcOfferId(param1:int) : void
      {
         _SafeStr_9981 = param1;
      }
      
      public function set extraParam(param1:String) : void
      {
         _SafeStr_2730 = param1;
      }
      
      public function set stuffData(param1:IStuffData) : void
      {
         _SafeStr_3054 = param1;
      }
      
      public function set groupId(param1:int) : void
      {
         _groupId = param1;
      }
      
      public function set ownerId(param1:int) : void
      {
         _SafeStr_3064 = param1;
      }
      
      public function set ownerName(param1:String) : void
      {
         _ownerName = param1;
      }
      
      public function set availableForBuildersClub(param1:Boolean) : void
      {
         _SafeStr_9933 = param1;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get category() : int
      {
         return _SafeStr_2537;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get description() : String
      {
         return _SafeStr_2525;
      }
      
      public function get classId() : int
      {
         return _SafeStr_2592;
      }
      
      public function get image() : BitmapData
      {
         return _SafeStr_2940;
      }
      
      public function get purchaseOfferId() : int
      {
         return _SafeStr_9835;
      }
      
      public function get bcOfferId() : int
      {
         return _SafeStr_9981;
      }
      
      public function get extraParam() : String
      {
         return _SafeStr_2730;
      }
      
      public function get stuffData() : IStuffData
      {
         return _SafeStr_3054;
      }
      
      public function get groupId() : int
      {
         return _groupId;
      }
      
      public function get ownerId() : int
      {
         return _SafeStr_3064;
      }
      
      public function get ownerName() : String
      {
         return _ownerName;
      }
      
      public function get rentOfferId() : int
      {
         return _SafeStr_9787;
      }
      
      public function set rentOfferId(param1:int) : void
      {
         _SafeStr_9787 = param1;
      }
      
      public function get availableForBuildersClub() : Boolean
      {
         return _SafeStr_9933;
      }
      
      public function setData(param1:RoomWidgetFurniInfoUpdateEvent) : void
      {
         id = param1.id;
         category = param1.category;
         name = param1.name;
         description = param1.description;
         image = param1.image;
         purchaseOfferId = param1.purchaseOfferId;
         extraParam = param1.extraParam;
         stuffData = param1.stuffData;
         groupId = param1.groupId;
         ownerName = param1.ownerName;
         ownerId = param1.ownerId;
         rentOfferId = param1.rentOfferId;
         availableForBuildersClub = param1.availableForBuildersClub;
         classId = param1.classId;
         bcOfferId = param1.bcOfferId;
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
 * @identifier _SafeStr_2940 = "_-41T"
 * @identifier _SafeStr_3054 = "_-l1z"
 * @identifier _SafeStr_3064 = "_-NL"
 * @identifier _SafeStr_9787 = "_-LN"
 * @identifier _SafeStr_9835 = "_-tS"
 * @identifier _SafeStr_9933 = "_-x1C"
 * @identifier _SafeStr_9981 = "_-S5"
 */
