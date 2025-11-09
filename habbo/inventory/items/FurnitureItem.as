package com.sulake.habbo.inventory.items
{
   import _SafePkg_318._SafeCls_2026;
   import com.sulake.habbo.room.IStuffData;
   import flash.utils.getTimer;
   
   public class FurnitureItem implements _SafeCls_6011
   {
      
      private var _SafeStr_3227:int;
      
      private var _SafeStr_2936:Boolean;
      
      private var _SafeStr_2600:int;
      
      private var _SafeStr_2298:Boolean;
      
      private var _SafeStr_2485:int;
      
      private var _SafeStr_8793:int;
      
      private var _SafeStr_2537:int;
      
      private var _SafeStr_2391:int;
      
      private var _SafeStr_3054:IStuffData;
      
      private var _SafeStr_2830:Number;
      
      private var _SafeStr_8849:Boolean;
      
      private var _SafeStr_8784:Boolean;
      
      private var _SafeStr_8985:Boolean;
      
      private var _SafeStr_3483:Boolean;
      
      private var _SafeStr_2806:int;
      
      private var _SafeStr_3234:Boolean;
      
      private var _SafeStr_3639:int;
      
      private var _creationMonth:int;
      
      private var _SafeStr_3229:int;
      
      private var _SafeStr_3258:String;
      
      private var _SafeStr_2503:Boolean;
      
      private var _flatId:int;
      
      public function FurnitureItem(param1:_SafeCls_2026)
      {
         super();
         _SafeStr_2485 = param1.itemId;
         _SafeStr_2391 = param1.itemTypeId;
         _SafeStr_8793 = param1.roomItemId;
         _SafeStr_2537 = param1.category;
         _SafeStr_8985 = param1.isGroupable && !param1.isRented;
         _SafeStr_8784 = param1.isTradeable;
         _SafeStr_8849 = param1.isRecyclable;
         _SafeStr_3483 = param1.isSellable;
         _SafeStr_3054 = param1.stuffData;
         _SafeStr_2830 = param1.extra;
         _SafeStr_2806 = param1.secondsToExpiration;
         _SafeStr_3227 = param1.expirationTimeStamp;
         _SafeStr_3234 = param1.hasRentPeriodStarted;
         _SafeStr_3639 = param1.creationDay;
         _creationMonth = param1.creationMonth;
         _SafeStr_3229 = param1.creationYear;
         _SafeStr_3258 = param1.slotId;
         _SafeStr_2600 = param1.songId;
         _flatId = param1.flatId;
         _SafeStr_2503 = param1.isRented;
         _SafeStr_2936 = param1.isWallItem;
      }
      
      public function get isRented() : Boolean
      {
         return _SafeStr_2503;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get ref() : int
      {
         return _SafeStr_8793;
      }
      
      public function get category() : int
      {
         return _SafeStr_2537;
      }
      
      public function get type() : int
      {
         return _SafeStr_2391;
      }
      
      public function get stuffData() : IStuffData
      {
         return _SafeStr_3054;
      }
      
      public function set stuffData(param1:IStuffData) : void
      {
         _SafeStr_3054 = param1;
      }
      
      public function get extra() : Number
      {
         return _SafeStr_2830;
      }
      
      public function get recyclable() : Boolean
      {
         return _SafeStr_8849;
      }
      
      public function get tradeable() : Boolean
      {
         return _SafeStr_8784;
      }
      
      public function get groupable() : Boolean
      {
         return _SafeStr_8985;
      }
      
      public function get sellable() : Boolean
      {
         return _SafeStr_3483;
      }
      
      public function get secondsToExpiration() : int
      {
         if(_SafeStr_2806 == -1)
         {
            return -1;
         }
         var _loc1_:int = -1;
         if(_SafeStr_3234)
         {
            _loc1_ = _SafeStr_2806 - (getTimer() - _SafeStr_3227) / 1000;
            if(_loc1_ < 0)
            {
               _loc1_ = 0;
            }
         }
         else
         {
            _loc1_ = _SafeStr_2806;
         }
         return _loc1_;
      }
      
      public function get creationDay() : int
      {
         return _SafeStr_3639;
      }
      
      public function get creationMonth() : int
      {
         return _creationMonth;
      }
      
      public function get creationYear() : int
      {
         return _SafeStr_3229;
      }
      
      public function get slotId() : String
      {
         return _SafeStr_3258;
      }
      
      public function get songId() : int
      {
         return _SafeStr_2600;
      }
      
      public function get locked() : Boolean
      {
         return _SafeStr_2298;
      }
      
      public function set locked(param1:Boolean) : void
      {
         _SafeStr_2298 = param1;
      }
      
      public function get flatId() : int
      {
         return _flatId;
      }
      
      public function get isWallItem() : Boolean
      {
         return _SafeStr_2936;
      }
      
      public function get hasRentPeriodStarted() : Boolean
      {
         return _SafeStr_3234;
      }
      
      public function get expirationTimeStamp() : int
      {
         return _SafeStr_3227;
      }
      
      public function update(param1:_SafeCls_2026) : void
      {
         _SafeStr_2391 = param1.itemTypeId;
         _SafeStr_8793 = param1.roomItemId;
         _SafeStr_2537 = param1.category;
         _SafeStr_8985 = param1.isGroupable && !param1.isRented;
         _SafeStr_8784 = param1.isTradeable;
         _SafeStr_8849 = param1.isRecyclable;
         _SafeStr_3483 = param1.isSellable;
         _SafeStr_3054 = param1.stuffData;
         _SafeStr_2830 = param1.extra;
         _SafeStr_2806 = param1.secondsToExpiration;
         _SafeStr_3227 = param1.expirationTimeStamp;
         _SafeStr_3234 = param1.hasRentPeriodStarted;
         _SafeStr_3639 = param1.creationDay;
         _creationMonth = param1.creationMonth;
         _SafeStr_3229 = param1.creationYear;
         _SafeStr_3258 = param1.slotId;
         _SafeStr_2600 = param1.songId;
         _flatId = param1.flatId;
         _SafeStr_2503 = param1.isRented;
         _SafeStr_2936 = param1.isWallItem;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2026 = "_-C2z"
 * @identifier _SafeCls_6011 = "_-zr"
 * @identifier _SafePkg_318 = "_-pD"
 * @identifier _SafeStr_2298 = "_-Th"
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_2503 = "_-v"
 * @identifier _SafeStr_2537 = "_-mx"
 * @identifier _SafeStr_2600 = "_-52B"
 * @identifier _SafeStr_2806 = "_-52c"
 * @identifier _SafeStr_2830 = "_-84"
 * @identifier _SafeStr_2936 = "_-9w"
 * @identifier _SafeStr_3054 = "_-l1z"
 * @identifier _SafeStr_3227 = "_-CR"
 * @identifier _SafeStr_3229 = "_-I1q"
 * @identifier _SafeStr_3234 = "_-N2d"
 * @identifier _SafeStr_3258 = "_-O1C"
 * @identifier _SafeStr_3483 = "_-i4"
 * @identifier _SafeStr_3639 = "_-s13"
 * @identifier _SafeStr_8784 = "_-62E"
 * @identifier _SafeStr_8793 = "_-L21"
 * @identifier _SafeStr_8849 = "_-DX"
 * @identifier _SafeStr_8985 = "_-41M"
 */
