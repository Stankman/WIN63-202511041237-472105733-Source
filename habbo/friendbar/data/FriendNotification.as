package com.sulake.habbo.friendbar.data
{
   public class FriendNotification implements _SafeCls_6148
   {
      
      public static const TYPE_MESSENGER:int = -1;
      
      public static const _SafeStr_10581:int = 0;
      
      public static const _SafeStr_10860:int = 1;
      
      public static const TYPE_QUEST:int = 2;
      
      public static const TYPE_PLAYING_GAME:int = 3;
      
      public static const TYPE_FINISHED_GAME:int = 4;
      
      private var _SafeStr_2811:int = -1;
      
      private var _SafeStr_2512:String;
      
      private var _SafeStr_9270:Boolean;
      
      public function FriendNotification(param1:int, param2:String, param3:Boolean)
      {
         super();
         this._SafeStr_2811 = param1;
         this._SafeStr_2512 = param2;
         this._SafeStr_9270 = param3;
      }
      
      public static function typeCodeToString(param1:int) : String
      {
         switch(param1 - -1)
         {
            case 0:
               return "instant_message";
            case 1:
               return "room_event";
            case 2:
               return "achievement";
            case 3:
               return "quest";
            case 4:
               return "playing_game";
            case 5:
               return "finished_game";
            default:
               return "unknown";
         }
      }
      
      public function get typeCode() : int
      {
         return _SafeStr_2811;
      }
      
      public function set typeCode(param1:int) : void
      {
         _SafeStr_2811 = param1;
      }
      
      public function get message() : String
      {
         return _SafeStr_2512;
      }
      
      public function set message(param1:String) : void
      {
         _SafeStr_2512 = param1;
      }
      
      public function get viewOnce() : Boolean
      {
         return _SafeStr_9270;
      }
      
      public function set viewOnce(param1:Boolean) : void
      {
         _SafeStr_9270 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6148 = "_-w1I"
 * @identifier _SafeStr_2512 = "_-zR"
 * @identifier _SafeStr_2811 = "_-Za"
 * @identifier _SafeStr_9270 = "_-Z1A"
 * @identifier _SafeStr_10581 = "_-d1i"
 * @identifier _SafeStr_10860 = "_-pk"
 */
