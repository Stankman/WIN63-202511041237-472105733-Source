package com.sulake.habbo.friendlist.domain
{
   import _SafePkg_220._SafeCls_2033;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.friendlist._SafeCls_6034;
   import flash.display.BitmapData;
   
   public class Friend implements _SafeCls_6034, _SafeCls_47
   {
      
      public static const GENDER_FEMALE:int = "F".charCodeAt(0);
      
      public static const GENDER_MALE:int = "M".charCodeAt(0);
      
      private var _SafeStr_2485:int;
      
      private var _name:String;
      
      private var _SafeStr_2253:int;
      
      private var _SafeStr_3243:Boolean;
      
      private var _SafeStr_3766:Boolean;
      
      private var _SafeStr_2519:String;
      
      private var _SafeStr_3256:String;
      
      private var _SafeStr_3817:String;
      
      private var _SafeStr_2629:int;
      
      private var _selected:Boolean;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_6543:_SafeCls_5986;
      
      private var _SafeStr_7112:BitmapData;
      
      private var _realName:String;
      
      private var _SafeStr_3758:Boolean;
      
      private var _SafeStr_3808:Boolean;
      
      private var _SafeStr_3796:Boolean;
      
      private var _relationshipStatus:int;
      
      public function Friend(param1:_SafeCls_2033)
      {
         super();
         if(param1 == null)
         {
            return;
         }
         _SafeStr_2485 = param1.id;
         _name = param1.name;
         _SafeStr_2253 = param1.gender;
         _SafeStr_3243 = param1.online;
         _SafeStr_3766 = param1.followingAllowed && param1.online;
         _SafeStr_2519 = param1.figure;
         _SafeStr_3256 = param1.motto;
         _SafeStr_3817 = param1.lastAccess;
         _SafeStr_2629 = 0;
         _realName = param1.realName;
         _SafeStr_3758 = param1.persistedMessageUser;
         _SafeStr_3796 = param1.vipMember;
         _SafeStr_3808 = param1.pocketHabboUser;
         _relationshipStatus = param1.relationshipStatus;
         _SafeCls_48.log("Creating friend: " + id + ", " + name + ", " + gender + ", " + online + ", " + followingAllowed + ", " + figure + ", " + categoryId);
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         if(_SafeStr_7112 != null)
         {
            _SafeStr_7112.dispose();
            _SafeStr_7112 = null;
         }
         _disposed = true;
         _SafeStr_6543 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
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
      
      public function get followingAllowed() : Boolean
      {
         return _SafeStr_3766;
      }
      
      public function get figure() : String
      {
         return _SafeStr_2519;
      }
      
      public function get motto() : String
      {
         return _SafeStr_3256;
      }
      
      public function get lastAccess() : String
      {
         return _SafeStr_3817;
      }
      
      public function get categoryId() : int
      {
         return _SafeStr_2629;
      }
      
      public function get selected() : Boolean
      {
         return _selected;
      }
      
      public function get view() : _SafeCls_5986
      {
         return _SafeStr_6543;
      }
      
      public function get face() : BitmapData
      {
         return _SafeStr_7112;
      }
      
      public function get realName() : String
      {
         return _realName;
      }
      
      public function get persistedMessageUser() : Boolean
      {
         return _SafeStr_3758;
      }
      
      public function get pocketHabboUser() : Boolean
      {
         return _SafeStr_3808;
      }
      
      public function get relationshipStatus() : int
      {
         return _relationshipStatus;
      }
      
      public function get vipMember() : Boolean
      {
         return _SafeStr_3796;
      }
      
      public function set id(param1:int) : void
      {
         _SafeStr_2485 = param1;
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
      
      public function set followingAllowed(param1:Boolean) : void
      {
         _SafeStr_3766 = param1;
      }
      
      public function set figure(param1:String) : void
      {
         _SafeStr_2519 = param1;
      }
      
      public function set motto(param1:String) : void
      {
         _SafeStr_3256 = param1;
      }
      
      public function set lastAccess(param1:String) : void
      {
         _SafeStr_3817 = param1;
      }
      
      public function set categoryId(param1:int) : void
      {
         _SafeStr_2629 = param1;
      }
      
      public function set selected(param1:Boolean) : void
      {
         _selected = param1;
      }
      
      public function set view(param1:_SafeCls_5986) : void
      {
         _SafeStr_6543 = param1;
      }
      
      public function set face(param1:BitmapData) : void
      {
         _SafeStr_7112 = param1;
      }
      
      public function set realName(param1:String) : void
      {
         _realName = param1;
      }
      
      public function set persistedMessageUser(param1:Boolean) : void
      {
         _SafeStr_3758 = param1;
      }
      
      public function set pocketHabboUser(param1:Boolean) : void
      {
         _SafeStr_3808 = param1;
      }
      
      public function set vipMember(param1:Boolean) : void
      {
         _SafeStr_3796 = param1;
      }
      
      public function isGroupFriend() : Boolean
      {
         return _SafeStr_2485 < 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_2033 = "_-iz"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6034 = "_-Qk"
 * @identifier _SafePkg_220 = "_-9Z"
 * @identifier _SafeStr_2253 = "_-qV"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_2519 = "_-81N"
 * @identifier _SafeStr_2629 = "_-E1c"
 * @identifier _SafeStr_3243 = "_-L15"
 * @identifier _SafeStr_3256 = "_-w2"
 * @identifier _SafeStr_3758 = "_-GQ"
 * @identifier _SafeStr_3766 = "_-K29"
 * @identifier _SafeStr_3796 = "_-r1S"
 * @identifier _SafeStr_3808 = "_-51e"
 * @identifier _SafeStr_3817 = "_-S1A"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_7112 = "_-2W"
 */
