package com.sulake.habbo.help.cfh.registry.user
{
   public class UserRegistryItem
   {
      
      private var _SafeStr_2533:int;
      
      private var _userName:String = "";
      
      private var _roomName:String = "";
      
      private var _SafeStr_2519:String = "";
      
      private var _SafeStr_2585:int;
      
      public function UserRegistryItem(param1:int, param2:String, param3:String, param4:int, param5:String = "")
      {
         super();
         _SafeStr_2533 = param1;
         _userName = param2;
         _SafeStr_2585 = param4;
         _roomName = param5;
         _SafeStr_2519 = param3;
      }
      
      public function get userId() : int
      {
         return _SafeStr_2533;
      }
      
      public function get userName() : String
      {
         return _userName;
      }
      
      public function get roomName() : String
      {
         return _roomName;
      }
      
      public function set roomName(param1:String) : void
      {
         _roomName = param1;
      }
      
      public function get figure() : String
      {
         return _SafeStr_2519;
      }
      
      public function get roomId() : int
      {
         return _SafeStr_2585;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2519 = "_-81N"
 * @identifier _SafeStr_2533 = "_-g1E"
 * @identifier _SafeStr_2585 = "_-s1W"
 */
