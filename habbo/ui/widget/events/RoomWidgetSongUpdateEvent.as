package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetSongUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const SONG_PLAYING_CHANGED:String = "RWSUE_PLAYING_CHANGED";
      
      public static const SONG_DATA_RECEIVED:String = "RWSUE_DATA_RECEIVED";
      
      private var _SafeStr_2600:int;
      
      private var _songName:String;
      
      private var _SafeStr_9472:String;
      
      public function RoomWidgetSongUpdateEvent(param1:String, param2:int, param3:String, param4:String, param5:Boolean = false, param6:Boolean = false)
      {
         super(param1,param5,param6);
         _SafeStr_2600 = param2;
         _songName = param3;
         _SafeStr_9472 = param4;
      }
      
      public function get songId() : int
      {
         return _SafeStr_2600;
      }
      
      public function get songName() : String
      {
         return _songName;
      }
      
      public function get songAuthor() : String
      {
         return _SafeStr_9472;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2600 = "_-52B"
 * @identifier _SafeStr_9472 = "_-m9"
 */
