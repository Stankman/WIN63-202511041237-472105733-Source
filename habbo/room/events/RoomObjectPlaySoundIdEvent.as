package com.sulake.habbo.room.events
{
   import com.sulake.room.object.IRoomObject;
   
   public class RoomObjectPlaySoundIdEvent extends RoomObjectFurnitureActionEvent
   {
      
      public static const PLAY_SOUND:String = "ROPSIE_PLAY_SOUND";
      
      public static const PLAY_SOUND_AT_PITCH:String = "ROPSIE_PLAY_SOUND_AT_PITCH";
      
      private var _SafeStr_9928:String;
      
      private var _SafeStr_8145:Number;
      
      public function RoomObjectPlaySoundIdEvent(param1:String, param2:IRoomObject, param3:String, param4:Number = 1, param5:Boolean = false, param6:Boolean = false)
      {
         super(param1,param2,param5,param6);
         _SafeStr_9928 = param3;
         _SafeStr_8145 = param4;
      }
      
      public function get soundId() : String
      {
         return _SafeStr_9928;
      }
      
      public function get pitch() : Number
      {
         return _SafeStr_8145;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_8145 = "_-MD"
 * @identifier _SafeStr_9928 = "_-O1U"
 */
