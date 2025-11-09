package com.sulake.habbo.room.object
{
   import flash.utils.Dictionary;
   
   public class RoomObjectUserTypes
   {
      
      public static const USER:String = "user";
      
      public static const PET:String = "pet";
      
      public static const BOT:String = "bot";
      
      public static const RENTABLE_BOT:String = "rentable_bot";
      
      public static const MONSTERPLANT:String = "monsterplant";
      
      private static const _SafeStr_7569:Dictionary = new Dictionary();
      
      _SafeStr_7569["user"] = 1;
      _SafeStr_7569["pet"] = 2;
      _SafeStr_7569["bot"] = 3;
      _SafeStr_7569["rentable_bot"] = 4;
      
      public function RoomObjectUserTypes()
      {
         super();
      }
      
      public static function getTypeId(param1:String) : int
      {
         return _SafeStr_7569[param1];
      }
      
      public static function getName(param1:int) : String
      {
         for(var _loc2_ in _SafeStr_7569)
         {
            if(_SafeStr_7569[_loc2_] == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public static function getVisualizationType(param1:String) : String
      {
         switch(param1)
         {
            case "bot":
            case "rentable_bot":
               return "user";
            default:
               return param1;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_7569 = "_-C1J"
 */
