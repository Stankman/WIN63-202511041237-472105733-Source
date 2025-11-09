package com.sulake.habbo.sound.music
{
   import _SafePkg_190._SafeCls_850;
   import _SafePkg_525._SafeCls_936;
   import _SafePkg_525._SafeCls_1967;
   import _SafePkg_525._SafeCls_524;
   import _SafePkg_1396._SafeCls_1691;
   import _SafePkg_1396._SafeCls_1682;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.habbo.sound.*;
   import com.sulake.habbo.sound.events.PlayListStatusEvent;
   import com.sulake.habbo.sound.events.SongInfoReceivedEvent;
   import com.sulake.habbo.sound.events.SoundCompleteEvent;
   import flash.events.Event;
   import flash.events.IEventDispatcher;
   
   public class SoundMachinePlayListController implements _SafeCls_6240
   {
      
      private var _soundManager:HabboSoundManagerFlash10;
      
      private var _SafeStr_6891:HabboMusicController;
      
      private var _SafeStr_2139:IConnection;
      
      private var _SafeStr_2128:IEventDispatcher;
      
      private var _roomEvents:IEventDispatcher;
      
      private var _SafeStr_7002:int = -1;
      
      private var _SafeStr_6614:Array = [];
      
      private var _SafeStr_2553:Boolean;
      
      private var _disposed:Boolean = false;
      
      private var _messageEvents:Array;
      
      public function SoundMachinePlayListController(param1:HabboSoundManagerFlash10, param2:HabboMusicController, param3:IEventDispatcher, param4:IEventDispatcher, param5:IConnection)
      {
         super();
         _soundManager = param1;
         _SafeStr_2128 = param3;
         _roomEvents = param4;
         _SafeStr_2139 = param5;
         _SafeStr_6891 = param2;
         _messageEvents = [];
         _messageEvents.push(new _SafeCls_936(onPlayListMessage));
         _messageEvents.push(new _SafeCls_524(onPlayListSongAddedMessage));
         for each(var _loc6_ in _messageEvents)
         {
            _SafeStr_2139.addMessageEvent(_loc6_);
         }
         _SafeStr_2128.addEventListener("SCE_TRAX_SONG_COMPLETE",onSongFinishedPlayingEvent);
         _SafeStr_2128.addEventListener("SIR_TRAX_SONG_INFO_RECEIVED",onSongInfoReceivedEvent);
         _roomEvents.addEventListener("ROSM_SOUND_MACHINE_SWITCHED_ON",onSoundMachinePlayEvent);
         _roomEvents.addEventListener("ROSM_SOUND_MACHINE_SWITCHED_OFF",onSoundMachineStopEvent);
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get priority() : int
      {
         return 0;
      }
      
      public function get length() : int
      {
         if(_SafeStr_6614 == null)
         {
            return 0;
         }
         return _SafeStr_6614.length;
      }
      
      public function get playPosition() : int
      {
         return -1;
      }
      
      public function get nowPlayingSongId() : int
      {
         return _SafeStr_7002;
      }
      
      public function get isPlaying() : Boolean
      {
         return _SafeStr_2553;
      }
      
      public function set playPosition(param1:int) : void
      {
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_SafeStr_2553)
            {
               stopPlaying();
            }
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
            _SafeStr_6614 = null;
            _SafeStr_6891 = null;
            if(_SafeStr_2128)
            {
               _SafeStr_2128.removeEventListener("SCE_TRAX_SONG_COMPLETE",onSongFinishedPlayingEvent);
               _SafeStr_2128 = null;
            }
            if(_roomEvents)
            {
               _roomEvents.removeEventListener("ROSM_SOUND_MACHINE_SWITCHED_ON",onSoundMachinePlayEvent);
               _roomEvents.removeEventListener("ROSM_SOUND_MACHINE_SWITCHED_OFF",onSoundMachineStopEvent);
               _roomEvents = null;
            }
            _disposed = true;
         }
      }
      
      private function onSoundMachinePlayEvent(param1:Event) : void
      {
         startPlaying();
      }
      
      private function onSoundMachineStopEvent(param1:Event) : void
      {
         stopPlaying();
      }
      
      public function startPlaying() : void
      {
         if(_SafeStr_2553)
         {
            return;
         }
         if(_SafeStr_6614 == null || _SafeStr_6614.length == 0)
         {
            requestPlayList();
            _SafeStr_2553 = true;
            return;
         }
         stopPlaying();
         _SafeStr_7002 = -1;
         _SafeStr_2553 = true;
         playNextSong();
      }
      
      public function checkSongPlayState(param1:int) : void
      {
         var _loc2_:SongDataEntry = null;
         if(_SafeStr_7002 == param1)
         {
            playCurrentSongAndNotify(_SafeStr_7002);
            _loc2_ = getNextEntry();
            if(_loc2_ != null)
            {
               _SafeStr_6891.addSongInfoRequest(_loc2_.id);
            }
         }
      }
      
      public function stopPlaying() : void
      {
         _SafeStr_7002 = -1;
         _SafeStr_2553 = false;
         _SafeStr_6891.stop(0);
      }
      
      public function updateVolume(param1:Number) : void
      {
      }
      
      public function addItem(param1:ISongInfo, param2:int = 0) : int
      {
         return -1;
      }
      
      public function moveItem(param1:int, param2:int) : void
      {
      }
      
      public function removeItem(param1:int) : void
      {
      }
      
      private function onSongFinishedPlayingEvent(param1:SoundCompleteEvent) : void
      {
         if(param1.id == _SafeStr_7002)
         {
            playNextSong();
         }
      }
      
      private function onSongInfoReceivedEvent(param1:SongInfoReceivedEvent) : void
      {
         var _loc2_:SongDataEntry = null;
         var _loc4_:int = 0;
         if(_SafeStr_6614 == null || _SafeStr_6614.length == 0)
         {
            return;
         }
         _loc4_ = 0;
         while(_loc4_ < _SafeStr_6614.length)
         {
            _loc2_ = _SafeStr_6614[_loc4_];
            if(_loc2_.id == param1.id)
            {
               var _loc3_:SongDataEntry = _SafeStr_6891.getSongInfo(param1.id) as SongDataEntry;
               return;
            }
            _loc4_++;
         }
      }
      
      private function playNextSong() : void
      {
         var _loc1_:SongDataEntry = getNextEntry();
         if(_loc1_ != null)
         {
            _SafeStr_7002 = _loc1_.id;
            playCurrentSongAndNotify(_SafeStr_7002);
         }
      }
      
      private function playCurrentSongAndNotify(param1:int) : void
      {
         var _loc2_:SongDataEntry = getEntryWithId(param1) as SongDataEntry;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:Number = _loc2_.startPlayHeadPos;
         _loc2_.startPlayHeadPos = 0;
         if(_SafeStr_6891.playSong(param1,0,_loc3_,0,0,0))
         {
            _SafeCls_48.log("Trax song started by playlist: " + _loc2_.name + " by " + _loc2_.creator);
         }
      }
      
      private function getNextEntry() : SongDataEntry
      {
         var _loc1_:SongDataEntry = null;
         var _loc2_:int = 0;
         if(_SafeStr_6614 == null || _SafeStr_6614.length == 0)
         {
            return null;
         }
         var _loc3_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _SafeStr_6614.length)
         {
            _loc1_ = _SafeStr_6614[_loc2_];
            if(_loc1_.id == _SafeStr_7002)
            {
               _loc3_ = _loc2_ + 1;
            }
            _loc2_++;
         }
         if(_loc3_ >= _SafeStr_6614.length)
         {
            _loc3_ = 0;
         }
         return _SafeStr_6614[_loc3_];
      }
      
      public function getEntry(param1:int) : ISongInfo
      {
         if(_SafeStr_6614 == null || param1 < 0 || param1 >= _SafeStr_6614.length)
         {
            return null;
         }
         return _SafeStr_6614[param1];
      }
      
      public function getEntryWithId(param1:int) : ISongInfo
      {
         var _loc2_:SongDataEntry = null;
         var _loc3_:int = 0;
         if(_SafeStr_6614 == null || _SafeStr_6614.length == 0)
         {
            return null;
         }
         _loc3_ = 0;
         while(_loc3_ < _SafeStr_6614.length)
         {
            _loc2_ = _SafeStr_6614[_loc3_];
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function requestPlayList() : void
      {
         if(_SafeStr_2139 == null)
         {
            return;
         }
         _SafeStr_2139.send(new _SafeCls_850());
      }
      
      private function convertParserPlayList(param1:Array) : Array
      {
         var _loc3_:Array = [];
         for each(var _loc2_ in param1)
         {
            _loc3_.push(new SongDataEntry(_loc2_.id,_loc2_.length,_loc2_.name,_loc2_.creator,null));
         }
         return _loc3_;
      }
      
      private function onPlayListMessage(param1:IMessageEvent) : void
      {
         var _loc5_:_SafeCls_936 = param1 as _SafeCls_936;
         var _loc4_:_SafeCls_1682 = _loc5_.getParser() as _SafeCls_1682;
         var _loc6_:int = _loc4_.synchronizationCount;
         var _loc3_:Array = convertParserPlayList(_loc4_.playList);
         if(_loc3_ == null || _loc3_.length == 0)
         {
            return;
         }
         _SafeStr_6614 = _loc3_;
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         while(0 < _loc3_.length)
         {
            var _loc2_:SongDataEntry = _SafeStr_6614[0];
            _loc8_ += null.length;
            _loc7_++;
         }
         if(_loc6_ < 0)
         {
            _loc6_ = 0;
         }
         _loc6_ %= _loc8_;
         _loc7_ = 0;
         while(0 < _loc3_.length)
         {
            _loc2_ = _SafeStr_6614[0];
            if(_loc6_ <= null.length)
            {
               _SafeStr_7002 = null.id;
               null.startPlayHeadPos = _loc6_ / 1000;
               break;
            }
            _loc6_ -= null.length;
            _loc7_++;
         }
         _SafeStr_2128.dispatchEvent(new PlayListStatusEvent("PLUE_PLAY_LIST_UPDATED"));
      }
      
      private function onPlayListSongAddedMessage(param1:IMessageEvent) : void
      {
         var _loc4_:_SafeCls_524 = param1 as _SafeCls_524;
         var _loc3_:_SafeCls_1691 = _loc4_.getParser() as _SafeCls_1691;
         var _loc2_:SongDataEntry = new SongDataEntry(_loc3_.entry.id,_loc3_.entry.length,_loc3_.entry.name,_loc3_.entry.creator,null);
         if(_loc2_ == null)
         {
            return;
         }
         _SafeStr_6614.push(_loc2_);
         _SafeStr_2128.dispatchEvent(new PlayListStatusEvent("PLUE_PLAY_LIST_UPDATED"));
         if(!_SafeStr_2553)
         {
            return;
         }
         if(_SafeStr_6614.length == 1)
         {
            playCurrentSongAndNotify(_loc2_.id);
         }
         else
         {
            checkSongPlayState(_loc2_.id);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_524 = "_-oG"
 * @identifier _SafeCls_850 = "_-A23"
 * @identifier _SafeCls_936 = "_-J2j"
 * @identifier _SafeCls_1682 = "_-yd"
 * @identifier _SafeCls_1691 = "_-9g"
 * @identifier _SafeCls_1967 = "_-b1G"
 * @identifier _SafeCls_6240 = "_-j1P"
 * @identifier _SafePkg_190 = "_-G2x"
 * @identifier _SafePkg_525 = "_-J1Z"
 * @identifier _SafePkg_1396 = "_-hn"
 * @identifier _SafeStr_2128 = "_-125"
 * @identifier _SafeStr_2139 = "_-2R"
 * @identifier _SafeStr_2553 = "_-n1j"
 * @identifier _SafeStr_6614 = "_-72u"
 * @identifier _SafeStr_6891 = "_-22Z"
 * @identifier _SafeStr_7002 = "_-Xe"
 */
