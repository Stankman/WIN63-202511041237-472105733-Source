package com.sulake.habbo.room.object.data
{
   public class HighScoreData
   {
      
      private var _SafeStr_2618:int;
      
      private var _users:Array = [];
      
      public function HighScoreData()
      {
         super();
         _SafeStr_2618 = -1;
      }
      
      public function get score() : int
      {
         return _SafeStr_2618;
      }
      
      public function set score(param1:int) : void
      {
         _SafeStr_2618 = param1;
      }
      
      public function get users() : Array
      {
         return _users;
      }
      
      public function set users(param1:Array) : void
      {
         _users = param1;
      }
      
      public function addUser(param1:String) : void
      {
         _users.push(param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2618 = "_-G1Y"
 */
