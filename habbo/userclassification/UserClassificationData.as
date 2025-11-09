package com.sulake.habbo.userclassification
{
   public class UserClassificationData
   {
      
      public static var _SafeStr_10918:uint = 1;
      
      public static var _SafeStr_10869:uint = 2;
      
      public static var _SafeStr_10709:uint = 3;
      
      public static var PAYING_USER_CLASSIFICATION:uint = 4;
      
      private var _SafeStr_2533:int;
      
      private var _username:String;
      
      private var _SafeStr_9113:String;
      
      public function UserClassificationData(param1:int, param2:String, param3:String)
      {
         super();
         _SafeStr_2533 = param1;
         _username = param2;
         _SafeStr_9113 = param3;
      }
      
      public function get userId() : int
      {
         return _SafeStr_2533;
      }
      
      public function get username() : String
      {
         return _username;
      }
      
      public function get classType() : String
      {
         return _SafeStr_9113;
      }
      
      public function toString() : String
      {
         return "[" + _SafeStr_2533 + ", " + _username + "] [" + _SafeStr_9113 + "]";
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2533 = "_-g1E"
 * @identifier _SafeStr_9113 = "_-62K"
 * @identifier _SafeStr_10709 = "_-ZD"
 * @identifier _SafeStr_10869 = "_-fG"
 * @identifier _SafeStr_10918 = "_-z1t"
 */
