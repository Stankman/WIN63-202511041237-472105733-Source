package com.sulake.habbo.ui.widget.events
{
   import flash.display.BitmapData;
   
   public class RoomWidgetPetPackageUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const _SafeStr_10367:String = "RWOPPUE_OPEN_PET_PACKAGE_REQUESTED";
      
      public static const OPEN_PET_PACKAGE_RESULT:String = "RWOPPUE_OPEN_PET_PACKAGE_RESULT";
      
      public static const OPEN_PET_PACKAGE_UPDATE_PET_IMAGE:String = "RWOPPUE_OPEN_PET_PACKAGE_UPDATE_PET_IMAGE";
      
      private var _SafeStr_2599:int = -1;
      
      private var _SafeStr_3609:int = -1;
      
      private var _SafeStr_2940:BitmapData = null;
      
      private var _nameValidationStatus:int = 0;
      
      private var _nameValidationInfo:String = null;
      
      public function RoomWidgetPetPackageUpdateEvent(param1:String, param2:int, param3:BitmapData, param4:int, param5:String, param6:int, param7:Boolean = false, param8:Boolean = false)
      {
         super(param1,param7,param8);
         _SafeStr_2599 = param2;
         _SafeStr_2940 = param3;
         _nameValidationStatus = param4;
         _nameValidationInfo = param5;
         _SafeStr_3609 = param6;
      }
      
      public function get nameValidationStatus() : int
      {
         return _nameValidationStatus;
      }
      
      public function get nameValidationInfo() : String
      {
         return _nameValidationInfo;
      }
      
      public function get image() : BitmapData
      {
         return _SafeStr_2940;
      }
      
      public function get objectId() : int
      {
         return _SafeStr_2599;
      }
      
      public function get typeId() : int
      {
         return _SafeStr_3609;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2599 = "_-b1d"
 * @identifier _SafeStr_2940 = "_-41T"
 * @identifier _SafeStr_3609 = "_-71G"
 * @identifier _SafeStr_10367 = "_-79"
 */
