package com.sulake.habbo.friendbar.data
{
   public class FriendRequest implements _SafeCls_6263
   {
      
      private var _SafeStr_2485:int;
      
      private var _name:String;
      
      private var _SafeStr_2519:String;
      
      public function FriendRequest(param1:int, param2:String, param3:String)
      {
         super();
         _SafeStr_2485 = param1;
         _name = param2;
         _SafeStr_2519 = param3;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get figure() : String
      {
         return _SafeStr_2519;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6263 = "_-Tb"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_2519 = "_-81N"
 */
