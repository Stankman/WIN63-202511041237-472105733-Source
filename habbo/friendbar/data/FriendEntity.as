package com.sulake.habbo.friendbar.data
{
   public class FriendEntity implements _SafeCls_6274
   {
      
      private static var ROLLING_LOG_EVENT_ID:int = 0;
      
      private var _SafeStr_2485:int;
      
      private var _name:String;
      
      private var _SafeStr_2253:int;
      
      private var _SafeStr_3243:Boolean;
      
      private var _allowFollow:Boolean;
      
      private var _SafeStr_2519:String;
      
      private var _SafeStr_2629:int;
      
      private var _SafeStr_3256:String;
      
      private var _SafeStr_3817:String;
      
      private var _realName:String;
      
      private var _notifications:Vector.<_SafeCls_6148>;
      
      private var _SafeStr_9930:int = -1;
      
      public function FriendEntity(param1:int, param2:String, param3:String, param4:String, param5:int, param6:Boolean, param7:Boolean, param8:String, param9:int, param10:String)
      {
         super();
         _SafeStr_2485 = param1;
         _name = param2;
         _realName = param3;
         _SafeStr_3256 = param4;
         _SafeStr_2253 = param5;
         _SafeStr_3243 = param6;
         _allowFollow = param7;
         _SafeStr_2519 = param8;
         _SafeStr_2629 = param9;
         _SafeStr_3817 = param10;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get gender() : int
      {
         return _SafeStr_2253;
      }
      
      public function get online() : Boolean
      {
         return _SafeStr_3243;
      }
      
      public function get allowFollow() : Boolean
      {
         return _allowFollow;
      }
      
      public function get figure() : String
      {
         return _SafeStr_2519;
      }
      
      public function get categoryId() : int
      {
         return _SafeStr_2629;
      }
      
      public function get motto() : String
      {
         return _SafeStr_3256;
      }
      
      public function get lastAccess() : String
      {
         return _SafeStr_3817;
      }
      
      public function get realName() : String
      {
         return _realName;
      }
      
      public function get logEventId() : int
      {
         return _SafeStr_9930;
      }
      
      public function get notifications() : Vector.<_SafeCls_6148>
      {
         if(!_notifications)
         {
            _notifications = new Vector.<_SafeCls_6148>();
         }
         return _notifications;
      }
      
      public function set name(param1:String) : void
      {
         _name = param1;
      }
      
      public function set gender(param1:int) : void
      {
         _SafeStr_2253 = param1;
      }
      
      public function set online(param1:Boolean) : void
      {
         _SafeStr_3243 = param1;
      }
      
      public function set allowFollow(param1:Boolean) : void
      {
         _allowFollow = param1;
      }
      
      public function set figure(param1:String) : void
      {
         _SafeStr_2519 = param1;
      }
      
      public function set categoryId(param1:int) : void
      {
         _SafeStr_2629 = param1;
      }
      
      public function set motto(param1:String) : void
      {
         _SafeStr_3256 = param1;
      }
      
      public function set lastAccess(param1:String) : void
      {
         _SafeStr_3817 = param1;
      }
      
      public function set realName(param1:String) : void
      {
         _realName = param1;
      }
      
      public function set logEventId(param1:int) : void
      {
         _SafeStr_9930 = param1;
      }
      
      public function getNextLogEventId() : int
      {
         return ++ROLLING_LOG_EVENT_ID;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6148 = "_-w1I"
 * @identifier _SafeCls_6274 = "_-ez"
 * @identifier _SafeStr_2253 = "_-qV"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_2519 = "_-81N"
 * @identifier _SafeStr_2629 = "_-E1c"
 * @identifier _SafeStr_3243 = "_-L15"
 * @identifier _SafeStr_3256 = "_-w2"
 * @identifier _SafeStr_3817 = "_-S1A"
 * @identifier _SafeStr_9930 = "_-j1j"
 */
