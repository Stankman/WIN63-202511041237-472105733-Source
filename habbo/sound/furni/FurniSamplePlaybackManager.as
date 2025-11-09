package com.sulake.habbo.sound.furni
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.habbo.room.events.RoomEngineObjectSamplePlaybackEvent;
   import com.sulake.habbo.sound.HabboSoundManagerFlash10;
   import com.sulake.habbo.sound.HabboSoundWithPitch;
   import flash.events.Event;
   import flash.events.IEventDispatcher;
   import flash.events.IOErrorEvent;
   import flash.media.Sound;
   import flash.net.URLRequest;
   
   public class FurniSamplePlaybackManager implements _SafeCls_47
   {
      
      private var _soundManager:HabboSoundManagerFlash10;
      
      private var _roomEvents:IEventDispatcher;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_6919:_SafeCls_58 = new _SafeCls_58();
      
      private var _SafeStr_7243:_SafeCls_58 = new _SafeCls_58();
      
      private var _SafeStr_7514:_SafeCls_58 = new _SafeCls_58();
      
      private var _volume:Number = 1;
      
      public function FurniSamplePlaybackManager(param1:HabboSoundManagerFlash10, param2:IEventDispatcher)
      {
         super();
         _soundManager = param1;
         _roomEvents = param2;
         _roomEvents.addEventListener("REOSPE_ROOM_OBJECT_INITIALIZED",onRoomObjectInitializedEvent);
         _roomEvents.addEventListener("REOSPE_ROOM_OBJECT_DISPOSED",onRoomObjectDisposedEvent);
         _roomEvents.addEventListener("REOSPE_PLAY_SAMPLE",onRoomObjectPlaySampleEvent);
         _roomEvents.addEventListener("REOSPE_CHANGE_PITCH",onRoomObjectChangeSamplePitchEvent);
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_roomEvents)
            {
               _roomEvents.removeEventListener("REOSPE_ROOM_OBJECT_INITIALIZED",onRoomObjectInitializedEvent);
               _roomEvents.removeEventListener("REOSPE_ROOM_OBJECT_DISPOSED",onRoomObjectDisposedEvent);
               _roomEvents.removeEventListener("REOSPE_PLAY_SAMPLE",onRoomObjectPlaySampleEvent);
               _roomEvents.removeEventListener("REOSPE_CHANGE_PITCH",onRoomObjectChangeSamplePitchEvent);
               _roomEvents = null;
            }
            if(_SafeStr_6919)
            {
               _SafeStr_6919.dispose();
               _SafeStr_6919 = null;
            }
            if(_SafeStr_7243)
            {
               _SafeStr_7243.dispose();
               _SafeStr_7243 = null;
            }
            if(_SafeStr_7514)
            {
               _SafeStr_7514.dispose();
               _SafeStr_7514 = null;
            }
            _soundManager = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function updateVolume(param1:Number) : void
      {
         _volume = param1;
         for each(var _loc2_ in _SafeStr_6919.getValues())
         {
            _loc2_.volume = _volume;
         }
      }
      
      private function onRoomObjectInitializedEvent(param1:RoomEngineObjectSamplePlaybackEvent) : void
      {
         if(param1.sampleId != -1)
         {
            addSampleForFurni(param1.objectId,param1.sampleId);
            if(_SafeStr_7514.hasKey(param1.objectId))
            {
               _SafeStr_7514.remove(param1.objectId);
            }
            _SafeStr_7514.add(param1.objectId,param1.pitch);
         }
      }
      
      private function onRoomObjectDisposedEvent(param1:RoomEngineObjectSamplePlaybackEvent) : void
      {
         removeSampleForFurni(param1.objectId);
      }
      
      private function onRoomObjectPlaySampleEvent(param1:RoomEngineObjectSamplePlaybackEvent) : void
      {
         if(_SafeStr_6919.getValue(param1.objectId) != null)
         {
            playSample(param1.objectId);
         }
      }
      
      private function onRoomObjectChangeSamplePitchEvent(param1:RoomEngineObjectSamplePlaybackEvent) : void
      {
         if(_SafeStr_6919.getValue(param1.objectId) != null)
         {
            changeSamplePitch(param1.objectId,param1.pitch);
         }
      }
      
      private function addSampleForFurni(param1:int, param2:int) : void
      {
         if(_SafeStr_6919.getValue(param1) == null && _SafeStr_7243.getValues().indexOf(param2) == -1)
         {
            loadSample(param2,param1);
         }
      }
      
      private function removeSampleForFurni(param1:int) : void
      {
         var _loc2_:HabboSoundWithPitch = _SafeStr_6919.getValue(param1);
         if(_loc2_ != null)
         {
            _soundManager.removeUpdateReceiver(_loc2_);
            _loc2_.dispose();
            _SafeStr_6919.remove(param1);
         }
      }
      
      private function playSample(param1:int) : void
      {
         var _loc2_:HabboSoundWithPitch = _SafeStr_6919.getValue(param1);
         if(_loc2_ != null)
         {
            _loc2_.stop();
            _loc2_.play();
         }
      }
      
      private function changeSamplePitch(param1:int, param2:Number) : void
      {
         var _loc3_:HabboSoundWithPitch = _SafeStr_6919.getValue(param1);
         if(_loc3_ != null)
         {
            _loc3_.setPitch(param2);
         }
      }
      
      private function loadSample(param1:int, param2:int) : void
      {
         var _loc5_:String = _soundManager.getProperty("flash.dynamic.download.url");
         _loc5_ = _loc5_ + _soundManager.getProperty("flash.dynamic.download.samples.template");
         _loc5_ = _loc5_.replace(/%typeid%/,param1.toString());
         var _loc3_:URLRequest = new URLRequest(_loc5_);
         var _loc4_:Sound = new Sound();
         _loc4_.addEventListener("complete",onSampleLoadComplete);
         _loc4_.addEventListener("ioError",ioErrorHandler);
         _loc4_.load(_loc3_);
         _SafeStr_7243.add(_loc4_,param2);
      }
      
      private function onSampleLoadComplete(param1:Event) : void
      {
         if(disposed)
         {
            return;
         }
         var _loc4_:Sound = param1.target as Sound;
         if(_loc4_ == null || _SafeStr_7243.getValue(_loc4_) == null)
         {
            return;
         }
         var _loc3_:int = _SafeStr_7243.getValue(_loc4_);
         var _loc2_:HabboSoundWithPitch = new HabboSoundWithPitch(_loc4_,_SafeStr_7514.getValue(_loc3_));
         _soundManager.registerUpdateReceiver(_loc2_,0);
         _loc2_.volume = _volume;
         _SafeStr_6919.add(_loc3_,_loc2_);
         _SafeStr_7243.remove(_loc4_);
      }
      
      private function ioErrorHandler(param1:IOErrorEvent) : void
      {
         _SafeCls_48.log("Error loading sound " + param1.target + " text " + param1.text);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeStr_6919 = "_-D17"
 * @identifier _SafeStr_7243 = "_-x8"
 * @identifier _SafeStr_7514 = "_-52X"
 */
