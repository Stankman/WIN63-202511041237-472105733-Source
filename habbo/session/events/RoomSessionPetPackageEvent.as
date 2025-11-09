package com.sulake.habbo.session.events
{
   import _SafePkg_1391._SafeCls_1976;
   import com.sulake.habbo.session.IRoomSession;
   
   public class RoomSessionPetPackageEvent extends RoomSessionEvent
   {
      
      public static const ROOM_SESSION_OPEN_PET_PACKAGE_REQUESTED:String = "RSOPPE_OPEN_PET_PACKAGE_REQUESTED";
      
      public static const ROOM_SESSION_OPEN_PET_PACKAGE_RESULT:String = "RSOPPE_OPEN_PET_PACKAGE_RESULT";
      
      private var _SafeStr_2599:int = -1;
      
      private var _SafeStr_2249:_SafeCls_1976;
      
      private var _nameValidationStatus:int = 0;
      
      private var _nameValidationInfo:String = null;
      
      public function RoomSessionPetPackageEvent(param1:String, param2:IRoomSession, param3:int, param4:_SafeCls_1976, param5:int, param6:String, param7:Boolean = false, param8:Boolean = false)
      {
         super(param1,param2,param7,param8);
         _SafeStr_2599 = param3;
         _SafeStr_2249 = param4;
         _nameValidationStatus = param5;
         _nameValidationInfo = param6;
      }
      
      public function get objectId() : int
      {
         return _SafeStr_2599;
      }
      
      public function get figureData() : _SafeCls_1976
      {
         return _SafeStr_2249;
      }
      
      public function get nameValidationStatus() : int
      {
         return _nameValidationStatus;
      }
      
      public function get nameValidationInfo() : String
      {
         return _nameValidationInfo;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1976 = "_-D24"
 * @identifier _SafePkg_1391 = "_-mq"
 * @identifier _SafeStr_2249 = "_-j11"
 * @identifier _SafeStr_2599 = "_-b1d"
 */
