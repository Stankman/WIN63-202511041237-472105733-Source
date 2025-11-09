package com.sulake.habbo.room.object.logic.furniture
{
   import com.sulake.habbo.room.events.RoomObjectSamplePlaybackEvent;
   import com.sulake.habbo.room.messages.RoomObjectDataUpdateMessage;
   import com.sulake.room.messages.RoomObjectUpdateMessage;
   import com.sulake.room.utils.IVector3d;
   
   public class _SafeCls_6071 extends FurnitureMultiStateLogic
   {
      
      private static const _SafeStr_10998:int = 12;
      
      private static const _SafeStr_10368:int = -12;
      
      private static const STATE_UNINITIALIZED:int = -1;
      
      private var _SafeStr_2288:int = -1;
      
      private var _SafeStr_8506:int = -1;
      
      private var _SafeStr_9672:Boolean = false;
      
      private var _SafeStr_9063:Number = 0;
      
      public function _SafeCls_6071()
      {
         super();
      }
      
      override public function dispose() : void
      {
         if(_SafeStr_2288 != -1)
         {
            eventDispatcher.dispatchEvent(new RoomObjectSamplePlaybackEvent("ROPSPE_ROOM_OBJECT_DISPOSED",object,_SafeStr_8506));
         }
         super.dispose();
      }
      
      override public function getEventTypes() : Array
      {
         var _loc1_:Array = ["ROPSPE_PLAY_SAMPLE","ROPSPE_ROOM_OBJECT_DISPOSED","ROPSPE_ROOM_OBJECT_INITIALIZED"];
         return getAllEventTypes(super.getEventTypes(),_loc1_);
      }
      
      override public function initialize(param1:XML) : void
      {
         super.initialize(param1);
         if(param1 == null)
         {
            return;
         }
         var _loc2_:XMLList = param1.sound;
         if(_loc2_.length() == 0)
         {
            return;
         }
         var _loc3_:XMLList = param1.sound.sample;
         if(_loc3_.length() == 0)
         {
            return;
         }
         _SafeStr_8506 = int(_loc3_.@id);
         _SafeStr_9672 = _loc3_.@nopitch == "true";
         object.getModelController().setNumber("furniture_soundblock_relative_animation_speed",1);
      }
      
      override public function processUpdateMessage(param1:RoomObjectUpdateMessage) : void
      {
         super.processUpdateMessage(param1);
         var _loc2_:IVector3d = object.getLocation();
         var _loc3_:RoomObjectDataUpdateMessage = param1 as RoomObjectDataUpdateMessage;
         if(_loc3_ != null)
         {
            if(_SafeStr_2288 == -1 && object.getModelController().getNumber("furniture_real_room_object") == 1)
            {
               _SafeStr_9063 = _loc2_.z;
               eventDispatcher.dispatchEvent(new RoomObjectSamplePlaybackEvent("ROPSPE_ROOM_OBJECT_INITIALIZED",object,_SafeStr_8506,getPitchForHeight(_loc2_.z)));
            }
            if(_SafeStr_2288 != -1 && _loc2_ != null)
            {
               if(_SafeStr_9063 != _loc2_.z)
               {
                  eventDispatcher.dispatchEvent(new RoomObjectSamplePlaybackEvent("ROPSPE_CHANGE_PITCH",object,_SafeStr_8506,getPitchForHeight(_loc2_.z)));
                  _SafeStr_9063 = _loc2_.z;
               }
            }
            if(_SafeStr_2288 != -1 && _loc3_.state != _SafeStr_2288 && _loc2_ != null)
            {
               playSoundAt(_loc2_.z);
            }
            _SafeStr_2288 = _loc3_.state;
         }
      }
      
      private function playSoundAt(param1:Number) : void
      {
         var _loc2_:Number = getPitchForHeight(param1);
         object.getModelController().setNumber("furniture_soundblock_relative_animation_speed",_loc2_);
         eventDispatcher.dispatchEvent(new RoomObjectSamplePlaybackEvent("ROPSPE_PLAY_SAMPLE",object,_SafeStr_8506,_loc2_));
      }
      
      private function getPitchForHeight(param1:Number) : Number
      {
         var _loc2_:int = param1 * 2;
         if(_loc2_ > 12)
         {
            _loc2_ = Math.min(0,-12 + (_loc2_ - 12 - 1));
         }
         return _SafeStr_9672 ? 1 : Math.pow(2,_loc2_ / 12);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6071 = "_-L1s"
 * @identifier _SafeStr_2288 = "_-6c"
 * @identifier _SafeStr_8506 = "_-Q1M"
 * @identifier _SafeStr_9063 = "_-RV"
 * @identifier _SafeStr_9672 = "_-51i"
 * @identifier _SafeStr_10368 = "_-EV"
 * @identifier _SafeStr_10998 = "_-tW"
 */
