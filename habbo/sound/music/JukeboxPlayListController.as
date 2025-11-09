package com.sulake.habbo.sound.music
{
   import _SafePkg_190._SafeCls_843;
   import _SafePkg_525._SafeCls_838;
   import _SafePkg_525._SafeCls_987;
   import _SafePkg_525._SafeCls_1281;
   import _SafePkg_1396._SafeCls_1674;
   import _SafePkg_1396._SafeCls_1698;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.habbo.sound.HabboSoundManagerFlash10;
   import com.sulake.habbo.sound.ISongInfo;
   import com.sulake.habbo.sound._SafeCls_6240;
   import com.sulake.habbo.sound._SafeCls_6030;
   import com.sulake.habbo.sound.events.NowPlayingEvent;
   import com.sulake.habbo.sound.events.PlayListStatusEvent;
   import com.sulake.habbo.sound.events.SongInfoReceivedEvent;
   import com.sulake.habbo.sound.events.SoundCompleteEvent;
   import flash.events.IEventDispatcher;
   
   public class JukeboxPlayListController implements _SafeCls_6240
   {
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_2553:Boolean = false;
      
      private var _SafeStr_2203:Array = [];
      
      private var _SafeStr_6891:_SafeCls_6030;
      
      private var _SafeStr_2128:IEventDispatcher;
      
      private var _SafeStr_2139:IConnection;
      
      private var _soundManager:HabboSoundManagerFlash10;
      
      private var _SafeStr_7002:int = -1;
      
      private var _missingSongInfo:Array = [];
      
      private var _messageEvents:Array;
      
      private var _SafeStr_9074:int = -1;
      
      public function JukeboxPlayListController(param1:HabboSoundManagerFlash10, param2:HabboMusicController, param3:IEventDispatcher, param4:IConnection)
      {
         super();
         _soundManager = param1;
         _SafeStr_6891 = param2;
         _SafeStr_2128 = param3;
         _SafeStr_2139 = param4;
         _messageEvents = [];
         _messageEvents.push(new _SafeCls_838(onNowPlayingMessage));
         _messageEvents.push(new _SafeCls_1281(onJukeboxSongDisksMessage));
         _messageEvents.push(new _SafeCls_987(onJukeboxPlayListFullMessage));
         for each(var _loc5_ in _messageEvents)
         {
            _SafeStr_2139.addMessageEvent(_loc5_);
         }
         _SafeStr_2128.addEventListener("SCE_TRAX_SONG_COMPLETE",onSongFinishedPlayingEvent);
         _SafeStr_6891.events.addEventListener("SIR_TRAX_SONG_INFO_RECEIVED",onSongInfoReceivedEvent);
      }
      
      public function get priority() : int
      {
         return 0;
      }
      
      public function get nowPlayingSongId() : int
      {
         return _SafeStr_7002;
      }
      
      public function get playPosition() : int
      {
         return _SafeStr_9074;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get isPlaying() : Boolean
      {
         return _SafeStr_2553;
      }
      
      public function get length() : int
      {
         if(_SafeStr_2203 == null)
         {
            return 0;
         }
         return _SafeStr_2203.length;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            stopPlaying();
            if(_SafeStr_6891.events)
            {
               _SafeStr_6891.events.removeEventListener("SIR_TRAX_SONG_INFO_RECEIVED",onSongInfoReceivedEvent);
            }
            _SafeStr_6891 = null;
            _soundManager = null;
            if(_SafeStr_2139)
            {
               for each(var _loc1_ in _messageEvents)
               {
                  _SafeStr_2139.removeMessageEvent(_loc1_);
                  _loc1_.dispose();
               }
               _messageEvents = null;
               _SafeStr_2139 = null;
            }
            if(_SafeStr_2128)
            {
               _SafeStr_2128.removeEventListener("SCE_TRAX_SONG_COMPLETE",onSongFinishedPlayingEvent);
               _SafeStr_2128 = null;
            }
            _disposed = true;
         }
      }
      
      public function stopPlaying() : void
      {
         _SafeStr_6891.stop(priority);
         _SafeStr_7002 = -1;
         _SafeStr_9074 = -1;
         _SafeStr_2553 = false;
      }
      
      public function requestPlayList() : void
      {
         if(_SafeStr_2139 == null)
         {
            return;
         }
         _SafeStr_2139.send(new _SafeCls_843());
      }
      
      public function getEntry(param1:int) : ISongInfo
      {
         if(param1 < 0 || param1 >= _SafeStr_2203.length)
         {
            return null;
         }
         return _SafeStr_2203[param1];
      }
      
      protected function onSongFinishedPlayingEvent(param1:SoundCompleteEvent) : void
      {
      }
      
      private function onNowPlayingMessage(param1:IMessageEvent) : void
      {
         var _loc3_:_SafeCls_838 = param1 as _SafeCls_838;
         var _loc2_:_SafeCls_1674 = _loc3_.getParser() as _SafeCls_1674;
         _SafeCls_48.log("Received Now Playing message with: " + _loc2_.currentSongId + ", " + _loc2_.nextSongId + ", " + _loc2_.syncCount);
         _SafeStr_2553 = _loc2_.currentSongId != -1;
         if(_loc2_.currentSongId >= 0)
         {
            _SafeStr_6891.playSong(_loc2_.currentSongId,0,_loc2_.syncCount / 1000,0,1,1);
            _SafeStr_7002 = _loc2_.currentSongId;
         }
         else
         {
            stopPlaying();
         }
         if(_loc2_.nextSongId >= 0)
         {
            _SafeStr_6891.addSongInfoRequest(_loc2_.nextSongId);
         }
         _SafeStr_9074 = _loc2_.currentPosition;
         _soundManager.events.dispatchEvent(new NowPlayingEvent("NPE_SONG_CHANGED",0,_loc2_.currentSongId,_loc2_.currentPosition));
      }
      
      private function onJukeboxSongDisksMessage(param1:IMessageEvent) : void
      {
         var _loc5_:_SafeCls_1281 = param1 as _SafeCls_1281;
         var _loc2_:_SafeCls_1698 = _loc5_.getParser() as _SafeCls_1698;
         _SafeCls_48.log("Received Jukebox song disks (=playlist) message, length of playlist: " + _loc2_.songDisks.length);
         _SafeStr_2203 = [];
         var _loc4_:int = 0;
         while(0 < _loc2_.songDisks.length)
         {
            var _loc7_:int = _loc2_.songDisks.getWithIndex(0);
            var _loc6_:int = _loc2_.songDisks.getKey(0);
            var _loc3_:SongDataEntry = _SafeStr_6891.getSongInfo(0) as SongDataEntry;
            _loc3_ = new SongDataEntry(0,-1,null,null,null);
            if(_missingSongInfo.indexOf(0) < 0)
            {
               _missingSongInfo.push(0);
               _SafeStr_6891.requestSongInfoWithoutSamples(0);
            }
            null.diskId = 0;
            _SafeStr_2203.push(null);
            _loc4_++;
         }
         if(_missingSongInfo.length == 0)
         {
            _SafeStr_2128.dispatchEvent(new PlayListStatusEvent("PLUE_PLAY_LIST_UPDATED"));
         }
      }
      
      private function onJukeboxPlayListFullMessage(param1:IMessageEvent) : void
      {
         _SafeCls_48.log("Received jukebox playlist full message.");
         _SafeStr_2128.dispatchEvent(new PlayListStatusEvent("PLUE_PLAY_LIST_FULL"));
      }
      
      private function onSongInfoReceivedEvent(param1:SongInfoReceivedEvent) : void
      {
         var _loc4_:int = 0;
         var _loc2_:ISongInfo = null;
         var _loc6_:int = 0;
         var _loc3_:SongDataEntry = null;
         _loc4_ = 0;
         while(_loc4_ < length)
         {
            _loc2_ = _SafeStr_2203[_loc4_];
            if(_loc2_.id == param1.id)
            {
               _loc6_ = _loc2_.diskId;
               _loc3_ = _SafeStr_6891.getSongInfo(param1.id) as SongDataEntry;
               if(_loc3_ != null)
               {
                  _loc3_.diskId = _loc6_;
                  _SafeStr_2203[_loc4_] = _loc3_;
               }
               break;
            }
            _loc4_++;
         }
         var _loc5_:int = int(_missingSongInfo.indexOf(param1.id));
         if(_loc5_ >= 0)
         {
            _missingSongInfo.splice(_loc5_,1);
         }
         if(_missingSongInfo.length == 0)
         {
            _SafeStr_2128.dispatchEvent(new PlayListStatusEvent("PLUE_PLAY_LIST_UPDATED"));
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_838 = "_-32X"
 * @identifier _SafeCls_843 = "_-O1t"
 * @identifier _SafeCls_987 = "_-S1s"
 * @identifier _SafeCls_1281 = "_-x7"
 * @identifier _SafeCls_1674 = "_-Z19"
 * @identifier _SafeCls_1698 = "_-ul"
 * @identifier _SafeCls_6030 = "_-xt"
 * @identifier _SafeCls_6240 = "_-j1P"
 * @identifier _SafePkg_190 = "_-G2x"
 * @identifier _SafePkg_525 = "_-J1Z"
 * @identifier _SafePkg_1396 = "_-hn"
 * @identifier _SafeStr_2128 = "_-125"
 * @identifier _SafeStr_2139 = "_-2R"
 * @identifier _SafeStr_2203 = "_-Rm"
 * @identifier _SafeStr_2553 = "_-n1j"
 * @identifier _SafeStr_6891 = "_-22Z"
 * @identifier _SafeStr_7002 = "_-Xe"
 * @identifier _SafeStr_9074 = "_-H2U"
 */
