package com.sulake.habbo.game.events
{
   import flash.events.Event;
   
   public class GameChatEvent extends Event
   {
      
      public static const GAME_CHAT:String = "gce_game_chat";
      
      private var _SafeStr_2533:int;
      
      private var _SafeStr_2512:String;
      
      private var _SafeStr_2962:int;
      
      private var _color:uint;
      
      private var _SafeStr_2519:String;
      
      private var _SafeStr_2253:String;
      
      private var _name:String;
      
      private var _SafeStr_2984:int;
      
      private var _SafeStr_7797:Boolean;
      
      public function GameChatEvent(param1:String, param2:int, param3:String, param4:int, param5:uint, param6:String, param7:String, param8:String, param9:int, param10:Boolean, param11:Boolean = false, param12:Boolean = false)
      {
         super(param1,param11,param12);
         _SafeStr_2533 = param2;
         _SafeStr_2512 = param3;
         _SafeStr_2962 = param4;
         _color = param5;
         _SafeStr_2519 = param6;
         _SafeStr_2253 = param7;
         _name = param8;
         _SafeStr_2984 = param9;
         _SafeStr_7797 = param10;
      }
      
      public function get userId() : int
      {
         return _SafeStr_2533;
      }
      
      public function get message() : String
      {
         return _SafeStr_2512;
      }
      
      public function get locX() : int
      {
         return _SafeStr_2962;
      }
      
      public function get color() : uint
      {
         return _color;
      }
      
      public function get figure() : String
      {
         return _SafeStr_2519;
      }
      
      public function get gender() : String
      {
         return _SafeStr_2253;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get teamId() : int
      {
         return _SafeStr_2984;
      }
      
      public function get notify() : Boolean
      {
         return _SafeStr_7797;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2253 = "_-qV"
 * @identifier _SafeStr_2512 = "_-zR"
 * @identifier _SafeStr_2519 = "_-81N"
 * @identifier _SafeStr_2533 = "_-g1E"
 * @identifier _SafeStr_2962 = "_-H2B"
 * @identifier _SafeStr_2984 = "_-s1U"
 * @identifier _SafeStr_7797 = "_-92h"
 */
