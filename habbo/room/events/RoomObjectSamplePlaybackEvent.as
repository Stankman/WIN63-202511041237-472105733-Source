package com.sulake.habbo.room.events
{
   import com.sulake.room.object.IRoomObject;
   
   public class RoomObjectSamplePlaybackEvent extends RoomObjectFurnitureActionEvent
   {
      
      public static const ROOM_OBJECT_INITIALIZED:String = "ROPSPE_ROOM_OBJECT_INITIALIZED";
      
      public static const ROOM_OBJECT_DISPOSED:String = "ROPSPE_ROOM_OBJECT_DISPOSED";
      
      public static const PLAY_SAMPLE:String = "ROPSPE_PLAY_SAMPLE";
      
      public static const CHANGE_PITCH:String = "ROPSPE_CHANGE_PITCH";
      
      private var _SafeStr_8506:int;
      
      private var _SafeStr_8145:Number;
      
      public function RoomObjectSamplePlaybackEvent(param1:String, param2:IRoomObject, param3:int, param4:Number = 1, param5:Boolean = false, param6:Boolean = false)
      {
         super(param1,param2,param5,param6);
         _SafeStr_8506 = param3;
         _SafeStr_8145 = param4;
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
