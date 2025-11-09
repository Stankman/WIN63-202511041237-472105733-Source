package com.sulake.habbo.messenger
{
   import com.sulake.habbo.friendlist._SafeCls_6034;
   
   public class DummyFriend implements _SafeCls_6034
   {
      
      private var _SafeStr_2533:int;
      
      private var _userName:String;
      
      private var _SafeStr_2519:String;
      
      public function DummyFriend(param1:int, param2:String, param3:String)
      {
         super();
         _SafeStr_2533 = param1;
         _userName = param2;
         _SafeStr_2519 = param3;
      }
      
      public function get id() : int
      {
         return _SafeStr_2533;
      }
      
      public function get name() : String
      {
         return _userName;
      }
      
      public function get gender() : int
      {
         return 0;
      }
      
      public function get online() : Boolean
      {
         return true;
      }
      
      public function get followingAllowed() : Boolean
      {
         return true;
      }
      
      public function get figure() : String
      {
         return _SafeStr_2519;
      }
      
      public function get realName() : String
      {
         return "";
      }
      
      public function get persistedMessageUser() : Boolean
      {
         return true;
      }
      
      public function get pocketHabboUser() : Boolean
      {
         return false;
      }
      
      public function get relationshipStatus() : int
      {
         return 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6034 = "_-Qk"
 * @identifier _SafeStr_2519 = "_-81N"
 * @identifier _SafeStr_2533 = "_-g1E"
 */
