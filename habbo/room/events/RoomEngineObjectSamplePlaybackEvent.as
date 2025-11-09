package com.sulake.habbo.room.events
{
   public class RoomEngineObjectSamplePlaybackEvent extends RoomEngineObjectEvent
   {
      
      public static const ROOM_OBJECT_INITIALIZED:String = "REOSPE_ROOM_OBJECT_INITIALIZED";
      
      public static const ROOM_OBJECT_DISPOSED:String = "REOSPE_ROOM_OBJECT_DISPOSED";
      
      public static const PLAY_SAMPLE:String = "REOSPE_PLAY_SAMPLE";
      
      public static const CHANGE_PITCH:String = "REOSPE_CHANGE_PITCH";
      
      private var _SafeStr_8506:int;
      
      private var _SafeStr_8145:Number;
      
      public function RoomEngineObjectSamplePlaybackEvent(param1:String, param2:int, param3:int, param4:int, param5:int, param6:Number = 1, param7:Boolean = false, param8:Boolean = false)
      {
         super(param1,param2,param3,param4);
         _SafeStr_8506 = param5;
         _SafeStr_8145 = param6;
      }
      
      public function get sampleId() : int
      {
         return _SafeStr_8506;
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
 * @identifier _SafeStr_8506 = "_-Q1M"
 */
