package com.sulake.habbo.session.furniture
{
   public class FurnitureData implements _SafeCls_5982
   {
      
      public static const _SafeStr_10462:String = "i";
      
      public static const _SafeStr_10667:String = "s";
      
      private var _SafeStr_2391:String;
      
      private var _SafeStr_2485:int;
      
      private var _className:String;
      
      private var _hasIndexedColor:Boolean;
      
      private var _SafeStr_9542:int;
      
      private var _SafeStr_9638:int;
      
      private var _SafeStr_9851:int;
      
      private var _SafeStr_10066:int;
      
      private var _SafeStr_9442:int;
      
      private var _colours:Array;
      
      private var _localizedName:String;
      
      private var _SafeStr_2525:String;
      
      private var _SafeStr_9687:String;
      
      private var _SafeStr_9835:int;
      
      private var _SafeStr_9787:int;
      
      private var _customParams:String;
      
      private var _SafeStr_2537:int;
      
      private var _purchaseCouldBeUsedForBuyout:Boolean;
      
      private var _rentCouldBeUsedForBuyout:Boolean;
      
      private var _SafeStr_9933:Boolean;
      
      private var _fullName:String;
      
      private var _SafeStr_3620:Boolean;
      
      private var _SafeStr_9504:Boolean;
      
      private var _SafeStr_9782:Boolean;
      
      private var _SafeStr_9777:Boolean;
      
      private var _SafeStr_9885:String;
      
      private var _SafeStr_9981:int;
      
      public function FurnitureData(param1:String, param2:int, param3:String, param4:String, param5:String, param6:String, param7:int, param8:int, param9:int, param10:int, param11:Array, param12:Boolean, param13:int, param14:String, param15:int, param16:Boolean, param17:int, param18:Boolean, param19:Boolean, param20:String, param21:int, param22:Boolean, param23:Boolean, param24:Boolean, param25:Boolean, param26:String, param27:int)
      {
         super();
         _SafeStr_2391 = param1;
         _SafeStr_2485 = param2;
         _fullName = param3;
         _className = param4;
         _SafeStr_9638 = param7;
         _SafeStr_9851 = param8;
         _SafeStr_10066 = param9;
         _SafeStr_9442 = param10;
         _colours = param11;
         _hasIndexedColor = param12;
         _SafeStr_9542 = param13;
         _localizedName = param5;
         _SafeStr_2525 = param6;
         _SafeStr_9687 = param14;
         _SafeStr_9835 = param15;
         _purchaseCouldBeUsedForBuyout = param16;
         _SafeStr_9787 = param17;
         _rentCouldBeUsedForBuyout = param18;
         _customParams = param20;
         _SafeStr_2537 = param21;
         _SafeStr_9933 = param19;
         _SafeStr_3620 = param22;
         _SafeStr_9504 = param23;
         _SafeStr_9782 = param24;
         _SafeStr_9777 = param25;
         _SafeStr_9885 = param26;
         _SafeStr_9981 = param27;
      }
      
      public function get type() : String
      {
         return _SafeStr_2391;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get className() : String
      {
         return _className;
      }
      
      public function get fullName() : String
      {
         return _fullName;
      }
      
      public function get hasIndexedColor() : Boolean
      {
         return _hasIndexedColor;
      }
      
      public function get colourIndex() : int
      {
         return _SafeStr_9542;
      }
      
      public function get revision() : int
      {
         return _SafeStr_9638;
      }
      
      public function get tileSizeX() : int
      {
         return _SafeStr_9851;
      }
      
      public function get tileSizeY() : int
      {
         return _SafeStr_10066;
      }
      
      public function get tileSizeZ() : int
      {
         return _SafeStr_9442;
      }
      
      public function get colours() : Array
      {
         return _colours;
      }
      
      public function get localizedName() : String
      {
         return _localizedName;
      }
      
      public function get description() : String
      {
         return _SafeStr_2525;
      }
      
      public function get adUrl() : String
      {
         return _SafeStr_9687;
      }
      
      public function get purchaseOfferId() : int
      {
         return _SafeStr_9835;
      }
      
      public function get bcOfferId() : int
      {
         return _SafeStr_9981;
      }
      
      public function get customParams() : String
      {
         return _customParams;
      }
      
      public function get category() : int
      {
         return _SafeStr_2537;
      }
      
      public function set className(param1:String) : void
      {
         _className = param1;
      }
      
      public function get rentOfferId() : int
      {
         return _SafeStr_9787;
      }
      
      public function get purchaseCouldBeUsedForBuyout() : Boolean
      {
         return _purchaseCouldBeUsedForBuyout;
      }
      
      public function get rentCouldBeUsedForBuyout() : Boolean
      {
         return _rentCouldBeUsedForBuyout;
      }
      
      public function get availableForBuildersClub() : Boolean
      {
         return _SafeStr_9933;
      }
      
      public function get canStandOn() : Boolean
      {
         return _SafeStr_3620;
      }
      
      public function get canSitOn() : Boolean
      {
         return _SafeStr_9504;
      }
      
      public function get canLayOn() : Boolean
      {
         return _SafeStr_9782;
      }
      
      public function get isExternalImageType() : Boolean
      {
         return _className.indexOf("external_image") != -1;
      }
      
      public function get excludedFromDynamic() : Boolean
      {
         return _SafeStr_9777;
      }
      
      public function get furniLine() : String
      {
         return _SafeStr_9885;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5982 = "_-111"
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_2525 = "_-61b"
 * @identifier _SafeStr_2537 = "_-mx"
 * @identifier _SafeStr_3620 = "_-p9"
 * @identifier _SafeStr_9442 = "_-C2R"
 * @identifier _SafeStr_9504 = "_-V13"
 * @identifier _SafeStr_9542 = "_-W1g"
 * @identifier _SafeStr_9638 = "_-41g"
 * @identifier _SafeStr_9687 = "_-DH"
 * @identifier _SafeStr_9777 = "_-r1Y"
 * @identifier _SafeStr_9782 = "_-51T"
 * @identifier _SafeStr_9787 = "_-LN"
 * @identifier _SafeStr_9835 = "_-tS"
 * @identifier _SafeStr_9851 = "_-zN"
 * @identifier _SafeStr_9885 = "_-81R"
 * @identifier _SafeStr_9933 = "_-x1C"
 * @identifier _SafeStr_9981 = "_-S5"
 * @identifier _SafeStr_10066 = "_-yR"
 * @identifier _SafeStr_10462 = "_-211"
 * @identifier _SafeStr_10667 = "_-41n"
 */
