package com.sulake.habbo.navigator.roomsettings
{
   import _SafePkg_447._SafeCls_2057;
   
   public class FriendEntryData implements _SafeCls_2057
   {
      
      private var _SafeStr_2533:int;
      
      private var _userName:String;
      
      public function FriendEntryData(param1:int, param2:String)
      {
         super();
         _SafeStr_2533 = param1;
         _userName = param2;
      }
      
      public function get userId() : int
      {
         return _SafeStr_2533;
      }
      
      public function get userName() : String
      {
         return _userName;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2057 = "_-mA"
 * @identifier _SafePkg_447 = "_-e19"
 * @identifier _SafeStr_2533 = "_-g1E"
 */
