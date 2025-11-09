package com.sulake.habbo.sound.music
{
   import _SafePkg_190._SafeCls_261;
   import _SafePkg_190._SafeCls_967;
   import _SafePkg_190._SafeCls_1215;
   import _SafePkg_525._SafeCls_2091;
   import _SafePkg_525._SafeCls_1262;
   import _SafePkg_525._SafeCls_1284;
   import _SafePkg_1396._SafeCls_1395;
   import _SafePkg_1396._SafeCls_1551;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.habbo.sound.*;
   import com.sulake.habbo.sound.events.NowPlayingEvent;
   import com.sulake.habbo.sound.events.SongDiskInventoryReceivedEvent;
   import com.sulake.habbo.sound.events.SongInfoReceivedEvent;
   import com.sulake.habbo.sound.events.SoundCompleteEvent;
   import com.sulake.habbo.sound.trax.TraxSequencer;
   import flash.events.Event;
   import flash.events.IEventDispatcher;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   public class HabboMusicController implements _SafeCls_6030, _SafeCls_47
   {
      
      public static const SKIP_POSITION_SET:int = -1;
      
      private static const MAXIMUM_NOTIFY_PRIORITY:int = 0;
      
      private var _soundManager:HabboSoundManagerFlash10;
      
      private var _SafeStr_2139:IConnection;
      
      private var _SafeStr_2128:IEventDispatcher;
      
      private var _roomEvents:IEventDispatcher;
      
      private var _SafeStr_6957:_SafeCls_58 = new _SafeCls_58();
      
      private var _SafeStr_7401:_SafeCls_58 = new _SafeCls_58();
      
      private var _SafeStr_7407:Array = [];
      
      private var _SafeStr_7124:_SafeCls_6240 = null;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_7051:Array = [];
      
      private var _SafeStr_7781:Array = [];
      
      private var _SafeStr_6851:int = -1;
      
      private var _SafeStr_8515:int = -1;
      
      private var _SafeStr_8717:int = -1;
      
      private var _SafeStr_8282:Timer;
      
      private var _SafeStr_2243:_SafeCls_58 = new _SafeCls_58();
      
      private var _SafeStr_7980:Array = [];
      
      private var _messageEvents:Array = [];
      
      private var _SafeStr_9543:int = -1;
      
      private var _previousNotificationTime:int = -1;
      
      public function HabboMusicController(param1:HabboSoundManagerFlash10, param2:IEventDispatcher, param3:IEventDispatcher, param4:IConnection)
      {
         super();
         _soundManager = param1;
         _SafeStr_2128 = param2;
         _roomEvents = param3;
         _SafeStr_2139 = param4;
         _messageEvents.push(new _SafeCls_1262(onSongInfoMessage));
         _messageEvents.push(new _SafeCls_1284(onSongDiskInventoryMessage));
         for each(var _loc6_ in _messageEvents)
         {
            _SafeStr_2139.addMessageEvent(_loc6_);
         }
         _roomEvents.addEventListener("ROSM_JUKEBOX_INIT",onJukeboxInit);
         _roomEvents.addEventListener("ROSM_JUKEBOX_DISPOSE",onJukeboxDispose);
         _roomEvents.addEventListener("ROSM_SOUND_MACHINE_INIT",onSoundMachineInit);
         _roomEvents.addEventListener("ROSM_SOUND_MACHINE_DISPOSE",onSoundMachineDispose);
         _SafeStr_8282 = new Timer(1000);
         _SafeStr_8282.start();
         _SafeStr_8282.addEventListener("timer",sendNextSongRequestMessage);
         _SafeStr_2128.addEventListener("SCE_TRAX_SONG_COMPLETE",onSongFinishedPlayingEvent);
         var _loc5_:int = 0;
         while(true)
         {
            _SafeStr_7051[0] = null;
            _SafeStr_7781[0] = 0;
            _loc5_++;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get events() : IEventDispatcher
      {
         return _SafeStr_2128;
      }
      
      protected function onSongFinishedPlayingEvent(param1:SoundCompleteEvent) : void
      {
         var _loc2_:int = 0;
         _SafeCls_48.log("Song " + param1.id + " finished playing");
         if(getSongIdPlayingAtPriority(_SafeStr_6851) == param1.id)
         {
            if(getTopRequestPriority() == _SafeStr_6851 && getSongRequestCountAtPriority(_SafeStr_6851) == _SafeStr_8717)
            {
               resetSongStartRequest(_SafeStr_6851);
            }
            _loc2_ = _SafeStr_6851;
            playSongWithHighestPriority();
            if(_loc2_ >= 2)
            {
               _SafeStr_2128.dispatchEvent(new NowPlayingEvent("NPW_USER_STOP_SONG",_loc2_,param1.id,-1));
            }
         }
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            _soundManager = null;
            _SafeStr_7407 = null;
            if(_SafeStr_2139)
            {
               for each(var _loc4_ in _messageEvents)
               {
                  _SafeStr_2139.removeMessageEvent(_loc4_);
                  _loc4_.dispose();
               }
               _messageEvents = null;
               _SafeStr_2139 = null;
            }
            if(_SafeStr_7124)
            {
               _SafeStr_7124.dispose();
               _SafeStr_7124 = null;
            }
            if(_SafeStr_6957)
            {
               var _loc3_:int = 0;
               while(0 < _SafeStr_6957.length)
               {
                  var _loc1_:SongDataEntry = _SafeStr_6957.getWithIndex(0) as SongDataEntry;
                  var _loc2_:_SafeCls_5988 = null.soundObject as _SafeCls_5988;
                  null.soundObject = null;
                  _loc3_++;
               }
               _SafeStr_6957.dispose();
               _SafeStr_6957 = null;
            }
            if(_SafeStr_7401 != null)
            {
               _SafeStr_7401.dispose();
               _SafeStr_7401 = null;
            }
            _SafeStr_8282.stop();
            _SafeStr_8282 = null;
            if(_roomEvents)
            {
               _roomEvents.removeEventListener("ROSM_JUKEBOX_INIT",onJukeboxInit);
               _roomEvents.removeEventListener("ROSM_JUKEBOX_DISPOSE",onJukeboxDispose);
               _roomEvents.removeEventListener("ROSM_SOUND_MACHINE_INIT",onSoundMachineInit);
               _roomEvents.removeEventListener("ROSM_SOUND_MACHINE_DISPOSE",onSoundMachineDispose);
            }
            if(_SafeStr_2243 != null)
            {
               _SafeStr_2243.dispose();
               _SafeStr_2243 = null;
            }
            _disposed = true;
         }
      }
      
      public function getRoomItemPlaylist(param1:int = -1) : _SafeCls_6240
      {
         return _SafeStr_7124;
      }
      
      private function addSongStartRequest(param1:int, param2:int, param3:Number, param4:Number, param5:Number, param6:Number) : Boolean
      {
         if(param1 < 0 || param1 >= 4)
         {
            return false;
         }
         var _loc7_:SongStartRequestData = new SongStartRequestData(param2,param3,param4,param5,param6);
         _SafeStr_7051[param1] = _loc7_;
         _SafeStr_7781[param1] += 1;
         return true;
      }
      
      private function getSongStartRequest(param1:int) : SongStartRequestData
      {
         return _SafeStr_7051[param1];
      }
      
      private function getSongIdRequestedAtPriority(param1:int) : int
      {
         if(param1 < 0 || param1 >= 4)
         {
            return -1;
         }
         if(_SafeStr_7051[param1] == null)
         {
            return -1;
         }
         var _loc2_:SongStartRequestData = _SafeStr_7051[param1];
         return _loc2_.songId;
      }
      
      private function getSongRequestCountAtPriority(param1:int) : int
      {
         if(param1 < 0 || param1 >= 4)
         {
            return -1;
         }
         return _SafeStr_7781[param1];
      }
      
      private function getTopRequestPriority() : int
      {
         var _loc1_:int = 0;
         _loc1_ = _SafeStr_7051.length - 1;
         while(_loc1_ >= 0)
         {
            if(_SafeStr_7051[_loc1_] != null)
            {
               return _loc1_;
            }
            _loc1_--;
         }
         return -1;
      }
      
      private function resetSongStartRequest(param1:int) : void
      {
         if(param1 >= 0 && param1 < 4)
         {
            _SafeStr_7051[param1] = null;
         }
      }
      
      private function reRequestSongAtPriority(param1:int) : void
      {
         var _loc2_:* = param1;
         var _loc3_:* = _SafeStr_7781[_loc2_] + 1;
         _SafeStr_7781[_loc2_] = _loc3_;
      }
      
      private function processSongEntryForPlaying(param1:int, param2:Boolean = true) : Boolean
      {
         var _loc4_:SongDataEntry = getSongDataEntry(param1);
         if(_loc4_ == null)
         {
            addSongInfoRequest(param1);
            return false;
         }
         if(_loc4_.soundObject == null)
         {
            _loc4_.soundObject = _soundManager.loadTraxSong(_loc4_.id,_loc4_.songData);
         }
         var _loc3_:_SafeCls_5988 = _loc4_.soundObject;
         if(!_loc3_.ready)
         {
            return false;
         }
         return true;
      }
      
      public function playSong(param1:int, param2:int, param3:Number = 0, param4:Number = 0, param5:Number = 0.5, param6:Number = 0.5) : Boolean
      {
         _SafeCls_48.log("Requesting " + param1 + " for playing");
         if(!addSongStartRequest(param2,param1,param3,param4,param5,param6))
         {
            return false;
         }
         if(!processSongEntryForPlaying(param1))
         {
            return false;
         }
         if(param2 >= _SafeStr_6851)
         {
            playSongObject(param2,param1);
         }
         else
         {
            _SafeCls_48.log("Higher priority song blocked playing. Stored song " + param1 + " for priority " + param2);
         }
         return true;
      }
      
      private function playSongWithHighestPriority() : void
      {
         _SafeStr_6851 = -1;
         _SafeStr_8515 = -1;
         _SafeStr_8717 = -1;
         var _loc1_:int = getTopRequestPriority();
         var _loc2_:* = _loc1_;
         while(true)
         {
            var _loc3_:int = getSongIdRequestedAtPriority(0);
            if(playSongObject(0,0))
            {
               break;
            }
            _loc2_--;
         }
      }
      
      public function stop(param1:int) : void
      {
         var _loc2_:* = param1 == _SafeStr_6851;
         var _loc3_:* = getTopRequestPriority() == param1;
         if(_loc2_)
         {
            resetSongStartRequest(param1);
            stopSongAtPriority(param1);
         }
         else
         {
            resetSongStartRequest(param1);
            if(_loc3_)
            {
               reRequestSongAtPriority(_SafeStr_6851);
            }
         }
      }
      
      private function stopSongAtPriority(param1:int) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:SongDataEntry = null;
         if(param1 == _SafeStr_6851 && _SafeStr_6851 >= 0)
         {
            _loc3_ = getSongIdPlayingAtPriority(param1);
            if(_loc3_ >= 0)
            {
               _loc2_ = getSongDataEntry(_loc3_);
               stopSongDataEntry(_loc2_);
               return true;
            }
         }
         return false;
      }
      
      private function stopSongDataEntry(param1:SongDataEntry) : void
      {
         if(param1 != null)
         {
            _SafeCls_48.log("Stopping current song " + param1.id);
            var _loc2_:_SafeCls_5988 = param1.soundObject;
         }
      }
      
      private function getSongDataEntry(param1:int) : SongDataEntry
      {
         if(_SafeStr_6957 != null)
         {
            var _loc2_:SongDataEntry = _SafeStr_6957.getValue(param1) as SongDataEntry;
         }
         return null;
      }
      
      public function updateVolume(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            _loc4_ = getSongIdPlayingAtPriority(_loc3_);
            if(_loc4_ >= 0)
            {
               var _loc2_:SongDataEntry = getSongDataEntry(_loc4_) as SongDataEntry;
            }
            _loc3_++;
         }
      }
      
      public function onSongLoaded(param1:int) : void
      {
         _SafeCls_48.log("Song loaded : " + param1);
         var _loc2_:int = getTopRequestPriority();
         if(_loc2_ >= 0)
         {
            var _loc3_:int = getSongIdRequestedAtPriority(_loc2_);
            if(param1 == 0)
            {
               playSongObject(_loc2_,param1);
            }
         }
      }
      
      public function addSongInfoRequest(param1:int) : void
      {
         requestSong(param1,true);
      }
      
      public function requestSongInfoWithoutSamples(param1:int) : void
      {
         requestSong(param1,false);
      }
      
      private function requestSong(param1:int, param2:Boolean) : void
      {
         if(_SafeStr_7401.getValue(param1) == null)
         {
            _SafeStr_7401.add(param1,param2);
            _SafeStr_7407.push(param1);
         }
      }
      
      public function getSongInfo(param1:int) : ISongInfo
      {
         var _loc2_:SongDataEntry = getSongDataEntry(param1);
         if(_loc2_ == null)
         {
            requestSongInfoWithoutSamples(param1);
         }
         return _loc2_;
      }
      
      public function requestUserSongDisks() : void
      {
         if(_SafeStr_2139 == null)
         {
            return;
         }
         _SafeStr_2139.send(new _SafeCls_1215());
      }
      
      public function getSongDiskInventorySize() : int
      {
         return _SafeStr_2243.length;
      }
      
      public function getSongDiskInventoryDiskId(param1:int) : int
      {
         if(param1 >= 0 && param1 < _SafeStr_2243.length)
         {
            return _SafeStr_2243.getKey(param1);
         }
         return -1;
      }
      
      public function getSongDiskInventorySongId(param1:int) : int
      {
         if(param1 >= 0 && param1 < _SafeStr_2243.length)
         {
            return _SafeStr_2243.getWithIndex(param1);
         }
         return -1;
      }
      
      public function getSongIdPlayingAtPriority(param1:int) : int
      {
         if(param1 != _SafeStr_6851)
         {
            return -1;
         }
         return _SafeStr_8515;
      }
      
      public function samplesUnloaded(param1:Array) : void
      {
         var _loc5_:int = 0;
         var _loc3_:SongDataEntry = null;
         var _loc4_:TraxSequencer = null;
         var _loc2_:Array = null;
         var _loc6_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < _SafeStr_6957.length)
         {
            _loc3_ = _SafeStr_6957.getWithIndex(_loc5_) as SongDataEntry;
            _loc4_ = _loc3_.soundObject as TraxSequencer;
            if(_loc3_.id != _SafeStr_8515 && _loc4_ != null && _loc4_.ready)
            {
               _loc2_ = _loc4_.traxData.getSampleIds();
               _loc6_ = 0;
               while(_loc6_ < param1.length)
               {
                  if(_loc2_.indexOf(param1[_loc6_]) != -1)
                  {
                     _loc3_.soundObject = null;
                     _loc4_.dispose();
                     _SafeCls_48.log("Unloaded " + _loc3_.name + " by " + _loc3_.creator);
                  }
                  _loc6_++;
               }
            }
            _loc5_++;
         }
      }
      
      public function get samplesIdsInUse() : Array
      {
         var _loc5_:int = 0;
         var _loc4_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < _SafeStr_7051.length)
         {
            if(_SafeStr_7051[_loc5_] != null)
            {
               var _loc3_:SongStartRequestData = _SafeStr_7051[_loc5_];
               var _loc2_:SongDataEntry = _SafeStr_6957.getValue(null.songId);
            }
            _loc5_++;
         }
         return _loc4_;
      }
      
      private function sendNextSongRequestMessage(param1:TimerEvent) : void
      {
         if(_SafeStr_7407.length < 1)
         {
            return;
         }
         if(_SafeStr_2139 == null)
         {
            return;
         }
         _SafeStr_2139.send(new _SafeCls_967(_SafeStr_7407));
         _SafeCls_48.log("Requested song info\'s : " + _SafeStr_7407);
         _SafeStr_7407 = [];
      }
      
      private function onSongInfoMessage(param1:IMessageEvent) : void
      {
         var _loc8_:int = 0;
         var _loc9_:_SafeCls_2091 = null;
         var _loc10_:* = false;
         var _loc4_:Boolean = false;
         var _loc11_:_SafeCls_5988 = null;
         var _loc12_:SongDataEntry = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:_SafeCls_1262 = param1 as _SafeCls_1262;
         var _loc2_:_SafeCls_1395 = _loc3_.getParser() as _SafeCls_1395;
         var _loc7_:Array = _loc2_.songs;
         _loc8_ = 0;
         while(_loc8_ < _loc7_.length)
         {
            _loc9_ = _loc7_[_loc8_];
            _loc10_ = getSongDataEntry(_loc9_.id) == null;
            _loc4_ = areSamplesRequested(_loc9_.id);
            if(_loc10_)
            {
               _loc11_ = null;
               if(_loc4_)
               {
                  _loc11_ = _soundManager.loadTraxSong(_loc9_.id,_loc9_.data);
               }
               _loc12_ = new SongDataEntry(_loc9_.id,_loc9_.length,_loc9_.name,_loc9_.creator,_loc11_);
               _loc12_.songData = _loc9_.data;
               _SafeStr_6957.add(_loc9_.id,_loc12_);
               _loc5_ = getTopRequestPriority();
               _loc6_ = getSongIdRequestedAtPriority(_loc5_);
               if(_loc11_ != null && _loc11_.ready && _loc9_.id == _loc6_)
               {
                  playSongObject(_loc5_,_loc6_);
               }
               _SafeStr_2128.dispatchEvent(new SongInfoReceivedEvent("SIR_TRAX_SONG_INFO_RECEIVED",_loc9_.id));
               while(_SafeStr_7980.indexOf(_loc9_.id) != -1)
               {
                  _SafeStr_7980.splice(_SafeStr_7980.indexOf(_loc9_.id),1);
                  if(_SafeStr_7980.length == 0)
                  {
                     _SafeStr_2128.dispatchEvent(new SongDiskInventoryReceivedEvent("SDIR_SONG_DISK_INVENTORY_RECEIVENT_EVENT"));
                  }
               }
               _SafeCls_48.log("Received song info : " + _loc9_.id);
            }
            _loc8_++;
         }
      }
      
      private function playSongObject(param1:int, param2:int) : Boolean
      {
         if(param2 == -1 || param1 < 0 || param1 >= 4)
         {
            return false;
         }
         var _loc6_:Boolean = false;
         if(stopSongAtPriority(_SafeStr_6851))
         {
            _loc6_ = true;
         }
         var _loc5_:SongDataEntry = getSongDataEntry(param2);
         if(_loc5_ == null)
         {
            _SafeCls_48.log("WARNING: Unable to find song entry id " + param2 + " that was supposed to be loaded.");
            return false;
         }
         var _loc3_:_SafeCls_5988 = _loc5_.soundObject;
         if(_loc3_ == null || !_loc3_.ready)
         {
            return false;
         }
         if(_loc6_)
         {
            _SafeCls_48.log("Waiting previous song to stop before playing song " + param2);
            return true;
         }
         _loc3_.volume = _soundManager.traxVolume;
         var _loc9_:Number = -1;
         var _loc7_:Number = 0;
         var _loc4_:Number = 2;
         var _loc8_:Number = 1;
         var _loc10_:SongStartRequestData = getSongStartRequest(param1);
         if(_loc10_ != null)
         {
            _loc9_ = _loc10_.startPos;
            _loc7_ = _loc10_.playLength;
            _loc4_ = _loc10_.fadeInSeconds;
            _loc8_ = _loc10_.fadeOutSeconds;
         }
         if(_loc9_ >= _loc5_.length / 1000)
         {
            return false;
         }
         if(_loc9_ == -1)
         {
            _loc9_ = 0;
         }
         _loc3_.fadeInSeconds = _loc4_;
         _loc3_.fadeOutSeconds = _loc8_;
         _loc3_.position = _loc9_;
         _loc3_.play(_loc7_);
         _SafeStr_6851 = param1;
         _SafeStr_8717 = getSongRequestCountAtPriority(param1);
         _SafeStr_8515 = param2;
         if(_SafeStr_6851 <= 0)
         {
            notifySongPlaying(_loc5_);
         }
         if(param1 > 0)
         {
            _SafeStr_2128.dispatchEvent(new NowPlayingEvent("NPE_USER_PLAY_SONG",param1,_loc5_.id,-1));
         }
         _SafeCls_48.log("Started playing song " + param2 + " at position " + _loc9_ + " for " + _loc7_ + " seconds (length " + _loc5_.length / 1000 + ") with priority " + param1);
         return true;
      }
      
      private function notifySongPlaying(param1:SongDataEntry) : void
      {
         var _loc3_:int = getTimer();
         if(param1.length >= 8000 && (_SafeStr_9543 != param1.id || _loc3_ > _previousNotificationTime + 8000))
         {
            _soundManager.notifyPlayedSong(param1.name,param1.creator);
            _SafeStr_9543 = param1.id;
            _previousNotificationTime = _loc3_;
         }
      }
      
      private function areSamplesRequested(param1:int) : Boolean
      {
         if(_SafeStr_7401.getValue(param1) == null)
         {
            return false;
         }
         return _SafeStr_7401.getValue(param1);
      }
      
      private function onSongDiskInventoryMessage(param1:IMessageEvent) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:_SafeCls_1284 = param1 as _SafeCls_1284;
         var _loc2_:_SafeCls_1551 = _loc3_.getParser() as _SafeCls_1551;
         _SafeStr_2243.reset();
         _loc4_ = 0;
         while(_loc4_ < _loc2_.songDiskCount)
         {
            _loc5_ = _loc2_.getDiskId(_loc4_);
            _loc6_ = _loc2_.getSongId(_loc4_);
            _SafeStr_2243.add(_loc5_,_loc6_);
            if(_SafeStr_6957.getValue(_loc6_) == null)
            {
               _SafeStr_7980.push(_loc6_);
               requestSongInfoWithoutSamples(_loc6_);
            }
            _loc4_++;
         }
         if(_SafeStr_7980.length == 0)
         {
            _SafeStr_2128.dispatchEvent(new SongDiskInventoryReceivedEvent("SDIR_SONG_DISK_INVENTORY_RECEIVENT_EVENT"));
         }
      }
      
      private function onSoundMachineInit(param1:Event) : void
      {
         disposeRoomPlaylist();
         _SafeStr_7124 = new SoundMachinePlayListController(_soundManager,this,_SafeStr_2128,_roomEvents,_SafeStr_2139) as _SafeCls_6240;
      }
      
      private function onSoundMachineDispose(param1:Event) : void
      {
         disposeRoomPlaylist();
      }
      
      private function onJukeboxInit(param1:Event) : void
      {
         disposeRoomPlaylist();
         _SafeStr_7124 = new JukeboxPlayListController(_soundManager,this,_SafeStr_2128,_SafeStr_2139) as _SafeCls_6240;
         _SafeStr_2139.send(new _SafeCls_261());
      }
      
      private function onJukeboxDispose(param1:Event) : void
      {
         disposeRoomPlaylist();
      }
      
      private function disposeRoomPlaylist() : void
      {
         if(_SafeStr_7124 != null)
         {
            _SafeStr_7124.dispose();
            _SafeStr_7124 = null;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_261 = "_-6R"
 * @identifier _SafeCls_967 = "_-C2U"
 * @identifier _SafeCls_1215 = "_-w15"
 * @identifier _SafeCls_1262 = "_-ta"
 * @identifier _SafeCls_1284 = "_-z1g"
 * @identifier _SafeCls_1395 = "_-TQ"
 * @identifier _SafeCls_1551 = "_-bd"
 * @identifier _SafeCls_2091 = "_-M1B"
 * @identifier _SafeCls_5988 = "_-SY"
 * @identifier _SafeCls_6030 = "_-xt"
 * @identifier _SafeCls_6240 = "_-j1P"
 * @identifier _SafePkg_190 = "_-G2x"
 * @identifier _SafePkg_525 = "_-J1Z"
 * @identifier _SafePkg_1396 = "_-hn"
 * @identifier _SafeStr_2128 = "_-125"
 * @identifier _SafeStr_2139 = "_-2R"
 * @identifier _SafeStr_2243 = "_-Rb"
 * @identifier _SafeStr_6851 = "_-1w"
 * @identifier _SafeStr_6957 = "_-z9"
 * @identifier _SafeStr_7051 = "_-c16"
 * @identifier _SafeStr_7124 = "_-Lz"
 * @identifier _SafeStr_7401 = "_-Xv"
 * @identifier _SafeStr_7407 = "_-B1Z"
 * @identifier _SafeStr_7781 = "_-LW"
 * @identifier _SafeStr_7980 = "_-U6"
 * @identifier _SafeStr_8282 = "_-pG"
 * @identifier _SafeStr_8515 = "_-Z1p"
 * @identifier _SafeStr_8717 = "_-wB"
 * @identifier _SafeStr_9543 = "_-A1R"
 */
