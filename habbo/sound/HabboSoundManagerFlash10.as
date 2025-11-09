package com.sulake.habbo.sound
{
   import _SafePkg_314._SafeCls_313;
   import _SafePkg_1713._SafeCls_1712;
   import _SafePkg_190._SafeCls_881;
   import _SafePkg_207._SafeCls_692;
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime.IID;
   import com.sulake.core.runtime.IUnknown;
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.notifications._SafeCls_4763;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.events.RoomEngineObjectPlaySoundEvent;
   import com.sulake.habbo.sound.events.TraxSongLoadEvent;
   import com.sulake.habbo.sound.furni.FurniSamplePlaybackManager;
   import com.sulake.habbo.sound.music.HabboMusicController;
   import com.sulake.habbo.sound.music.TraxSampleManager;
   import com.sulake.habbo.sound.trax.TraxData;
   import com.sulake.habbo.sound.trax.TraxSequencer;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboNotifications;
   import com.sulake.iid.IIDRoomEngine;
   import flash.events.Event;
   import flash.media.Sound;
   
   public class HabboSoundManagerFlash10 extends _SafeCls_54 implements _SafeCls_4770, _SafeCls_75
   {
      
      private var _communication:_SafeCls_59;
      
      private var _SafeStr_2139:IConnection;
      
      private var _roomEngine:IRoomEngine;
      
      private var _notifications:_SafeCls_4763;
      
      private var _genericVolume:Number = 0;
      
      private var _traxVolume:Number = 1;
      
      private var _furniVolume:Number = 1;
      
      private var _SafeStr_7754:_SafeCls_58 = new _SafeCls_58();
      
      private var _SafeStr_7654:int = -1;
      
      private var _SafeStr_7136:TraxSequencer;
      
      private var _SafeStr_6891:_SafeCls_6030;
      
      private var _SafeStr_7242:TraxSampleManager;
      
      private var _SafeStr_7988:FurniSamplePlaybackManager;
      
      private var _SafeStr_8662:_SafeCls_58 = new _SafeCls_58();
      
      private var _SafeStr_9425:Boolean = false;
      
      public function HabboSoundManagerFlash10(param1:_SafeCls_65, param2:uint = 0, param3:_SafeCls_55 = null, param4:Boolean = true)
      {
         super(param1,param2,param3);
         if(param4)
         {
            queueInterface(new IIDHabboCommunicationManager(),onCommunicationManagerReady);
            queueInterface(new IIDRoomEngine(),onRoomEngineReady);
            queueInterface(new IIDHabboNotifications(),onNotificationsReady);
         }
         events.addEventListener("TSLE_TRAX_LOAD_COMPLETE",onTraxLoadComplete);
         registerUpdateReceiver(this,1);
         _SafeCls_48.log("Sound manager 10 init");
      }
      
      public function get musicController() : _SafeCls_6030
      {
         return _SafeStr_6891;
      }
      
      public function get genericVolume() : Number
      {
         return _genericVolume;
      }
      
      public function set genericVolume(param1:Number) : void
      {
         updateVolumeSetting(param1,_furniVolume,_traxVolume);
         storeVolumeSetting();
      }
      
      public function get traxVolume() : Number
      {
         return _traxVolume;
      }
      
      public function set traxVolume(param1:Number) : void
      {
         updateVolumeSetting(_genericVolume,_furniVolume,param1);
         storeVolumeSetting();
      }
      
      public function get furniVolume() : Number
      {
         return _furniVolume;
      }
      
      public function set furniVolume(param1:Number) : void
      {
         updateVolumeSetting(_genericVolume,param1,_traxVolume);
         storeVolumeSetting();
      }
      
      public function previewVolume(param1:Number, param2:Number, param3:Number) : void
      {
         updateVolumeSetting(param1,param2,param3);
      }
      
      override public function dispose() : void
      {
         _SafeStr_2139 = null;
         if(_SafeStr_6891)
         {
            _SafeStr_6891.dispose();
            _SafeStr_6891 = null;
         }
         if(_SafeStr_7242)
         {
            _SafeStr_7242.dispose();
            _SafeStr_7242 = null;
         }
         if(_SafeStr_7754)
         {
            _SafeStr_7754.dispose();
            _SafeStr_7754 = null;
         }
         if(_SafeStr_7988)
         {
            _SafeStr_7988.dispose();
            _SafeStr_7988 = null;
         }
         if(_communication)
         {
            _communication.release(new IIDHabboCommunicationManager());
            _communication = null;
         }
         if(_roomEngine)
         {
            _roomEngine.events.removeEventListener("REPSE_PLAY_SOUND",onRoomEngineObjectPlaySound);
            _roomEngine.events.removeEventListener("REPSE_PLAY_SOUND_AT_PITCH",onRoomEngineObjectPlaySound);
            _roomEngine.release(new IIDRoomEngine());
            _roomEngine = null;
         }
         if(_notifications)
         {
            _notifications.release(new IIDHabboNotifications());
            _notifications = null;
         }
         super.dispose();
      }
      
      public function playSound(param1:String, param2:int = 0) : void
      {
         var _loc3_:_SafeCls_5988 = _SafeStr_7754.getValue(param1);
         if(_loc3_ == null)
         {
            var _loc4_:Sound = getSoundBySoundId(param1);
            if(_loc4_ != null)
            {
               _loc3_ = new HabboSoundBase(null,param2);
               _SafeStr_7754.add(param1,_SafeCls_5988(_loc3_));
            }
         }
         _loc3_.volume = _genericVolume;
         _loc3_.play();
      }
      
      public function playSoundAtPitch(param1:String, param2:Number) : _SafeCls_5988
      {
         var _loc4_:Sound = getSoundBySoundId(param1);
         if(_loc4_ == null)
         {
            return null;
         }
         var _loc3_:HabboSoundWithPitch = new HabboSoundWithPitch(_loc4_,param2);
         _loc3_.volume = _genericVolume;
         _loc3_.play();
         return _loc3_;
      }
      
      public function stopSound(param1:String) : void
      {
         var _loc2_:_SafeCls_5988 = _SafeStr_7754.getValue(param1);
         if(_loc2_ != null)
         {
            _loc2_.stop();
         }
      }
      
      public function get loadingSongId() : int
      {
         return _SafeStr_7654;
      }
      
      private function onSampleLoadError() : void
      {
         _SafeStr_7654 = -1;
         _SafeStr_7136 = null;
      }
      
      private function getSoundBySoundId(param1:String) : Sound
      {
         var _loc2_:* = "";
         switch(param1)
         {
            case "HBST_call_for_help":
               _loc2_ = "sound_call_for_help";
               break;
            case "HBST_guide_invitation":
               _loc2_ = "sound_guide_received_invitation";
               break;
            case "HBST_guide_request":
               _loc2_ = "sound_guide_help_requested";
               break;
            case "HBST_message_received":
               _loc2_ = "sound_console_new_message";
               break;
            case "HBST_message_sent":
               _loc2_ = "sound_console_message_sent";
               break;
            case "HBST_pixels":
               _loc2_ = "sound_catalogue_duckets";
               break;
            case "HBST_purchase":
               _loc2_ = "sound_catalogue_cash";
               break;
            case "HBST_respect":
               _loc2_ = "sound_respect_received";
               break;
            case "CAMERA_shutter":
               _loc2_ = "sound_camera_shutter";
               break;
            case "HBSTG_snowwar_get_snowball":
            case "HBSTG_snowwar_hit1":
            case "HBSTG_snowwar_hit2":
            case "HBSTG_snowwar_hit3":
            case "HBSTG_snowwar_make_snowball":
            case "HBSTG_snowwar_miss":
            case "HBSTG_snowwar_throw":
            case "HBSTG_snowwar_walk":
            case "HBSTG_ig_countdown":
            case "HBSTG_ig_winning":
            case "HBSTG_ig_losing":
               _loc2_ = param1;
               break;
            case "FURNITURE_cuckoo_clock":
               _loc2_ = param1;
               break;
            default:
               _SafeCls_48.log("HabboSoundManagerFlash10: Unknown sound request: " + param1);
               return null;
         }
         return getSoundByAssetName(_loc2_);
      }
      
      private function getSoundByAssetName(param1:String) : Sound
      {
         var _loc2_:IAsset = assets.getAssetByName(param1);
         return _loc2_.content as Sound;
      }
      
      public function loadTraxSong(param1:int, param2:String) : _SafeCls_5988
      {
         if(_SafeStr_7136 != null)
         {
            return addTraxSongForDownload(param1,param2);
         }
         var _loc3_:TraxSequencer = createTraxInstance(param1,param2);
         if(!_loc3_.ready)
         {
            _SafeStr_7136 = _loc3_;
            _SafeStr_7654 = param1;
         }
         return _loc3_ as _SafeCls_5988;
      }
      
      private function addTraxSongForDownload(param1:int, param2:String) : _SafeCls_5988
      {
         var _loc3_:TraxSequencer = createTraxInstance(param1,param2,false);
         if(!_loc3_.ready)
         {
            _SafeStr_8662.add(param1,_loc3_);
         }
         return _loc3_;
      }
      
      private function createTraxInstance(param1:int, param2:String, param3:Boolean = true) : TraxSequencer
      {
         var _loc5_:TraxData = new TraxData(param2);
         var _loc4_:TraxSequencer = new TraxSequencer(param1,_loc5_,_SafeStr_7242.traxSamples,events);
         _loc4_.volume = _genericVolume;
         validateSampleAvailability(_loc4_,param3);
         return _loc4_;
      }
      
      private function validateSampleAvailability(param1:TraxSequencer, param2:Boolean) : void
      {
         var _loc4_:int = 0;
         var _loc6_:TraxData = param1.traxData;
         var _loc5_:Array = _loc6_.getSampleIds();
         var _loc3_:Boolean = false;
         _loc4_ = 0;
         while(_loc4_ < _loc5_.length)
         {
            if(_SafeStr_7242.traxSamples.getValue(int(_loc5_[_loc4_])) == null)
            {
               if(param2)
               {
                  _SafeStr_7242.loadSample(int(_loc5_[_loc4_]));
               }
               _loc3_ = true;
            }
            _loc4_++;
         }
         if(_loc3_)
         {
            param1.ready = false;
         }
         else
         {
            param1.ready = true;
         }
      }
      
      public function notifyPlayedSong(param1:String, param2:String) : void
      {
         if(_notifications == null)
         {
            return;
         }
         _notifications.addSongPlayingNotification(param1,param2);
      }
      
      private function onCommunicationManagerReady(param1:IID = null, param2:IUnknown = null) : void
      {
         if(param2 != null)
         {
            _communication = _SafeCls_59(param2);
            var _loc3_:IConnection = _communication.connection;
         }
      }
      
      private function onRoomEngineReady(param1:IID = null, param2:IUnknown = null) : void
      {
         if(param2 == null)
         {
            return;
         }
         _roomEngine = IRoomEngine(param2);
         init();
      }
      
      private function onNotificationsReady(param1:IID = null, param2:IUnknown = null) : void
      {
         if(param2 == null)
         {
            return;
         }
         _notifications = _SafeCls_4763(param2);
      }
      
      private function onConnectionReady(param1:IConnection) : void
      {
         if(disposed)
         {
            return;
         }
         if(param1 != null)
         {
            _SafeStr_2139 = param1;
         }
         init();
      }
      
      private function init() : void
      {
         if(_SafeStr_2139 == null || _roomEngine == null || _SafeStr_6891 != null)
         {
            return;
         }
         _SafeStr_6891 = new HabboMusicController(this,events,_roomEngine.events,_SafeStr_2139);
         _SafeStr_7242 = new TraxSampleManager(this,onSampleLoadError);
         _SafeStr_7988 = new FurniSamplePlaybackManager(this,_roomEngine.events);
         _roomEngine.events.addEventListener("REPSE_PLAY_SOUND",onRoomEngineObjectPlaySound);
         _roomEngine.events.addEventListener("REPSE_PLAY_SOUND_AT_PITCH",onRoomEngineObjectPlaySound);
         _SafeStr_2139.addMessageEvent(new _SafeCls_313(onSoundSettingsEvent));
         _SafeStr_2139.send(new _SafeCls_881());
      }
      
      protected function setMusicController(param1:_SafeCls_6030) : void
      {
         _SafeStr_6891 = param1;
      }
      
      private function onTraxLoadComplete(param1:Event) : void
      {
         var _loc2_:TraxSongLoadEvent = param1 as TraxSongLoadEvent;
         if(_loc2_ == null)
         {
            return;
         }
         if(_SafeStr_7136 == null)
         {
            return;
         }
         _SafeStr_7136.ready = true;
         if(_SafeStr_6891 == null)
         {
            return;
         }
         _SafeStr_6891.onSongLoaded(_loc2_.id);
         _SafeStr_7136 = null;
         _SafeStr_7654 = -1;
      }
      
      private function storeVolumeSetting() : void
      {
         if(_SafeStr_2139 != null)
         {
            _SafeStr_2139.send(new _SafeCls_692(int(_traxVolume * 100),int(_furniVolume * 100),int(_genericVolume * 100)));
         }
      }
      
      private function updateVolumeSetting(param1:Number, param2:Number, param3:Number) : void
      {
         if(_SafeStr_9425)
         {
            _genericVolume = 0;
            _furniVolume = 0;
            _traxVolume = 0;
            _SafeStr_6891.updateVolume(0);
            _SafeStr_7988.updateVolume(0);
         }
         else
         {
            _genericVolume = param1;
            _furniVolume = param2;
            _traxVolume = param3;
            _SafeStr_6891.updateVolume(param3);
            _SafeStr_7988.updateVolume(param2);
         }
      }
      
      private function onSoundSettingsEvent(param1:IMessageEvent) : void
      {
         var _loc3_:_SafeCls_313 = param1 as _SafeCls_313;
         var _loc2_:_SafeCls_1712 = _loc3_.getParser() as _SafeCls_1712;
         var _loc4_:Number = _loc2_.uiVolume;
         if(_loc4_ == 1)
         {
            _loc4_ = 100;
         }
         updateVolumeSetting(_loc4_ / 100,_loc2_.furniVolume / 100,_loc2_.traxVolume / 100);
      }
      
      private function loadNextSong() : void
      {
         var _loc2_:int = 0;
         var _loc1_:TraxSequencer = null;
         if(_SafeStr_7136 == null && _SafeStr_8662.length > 0)
         {
            _loc2_ = _SafeStr_8662.getKey(0);
            _loc1_ = _SafeStr_8662.remove(_loc2_);
            if(_loc1_ != null && !_loc1_.disposed)
            {
               validateSampleAvailability(_loc1_,true);
               if(_loc1_.ready)
               {
                  events.dispatchEvent(new TraxSongLoadEvent("TSLE_TRAX_LOAD_COMPLETE",_loc2_));
               }
               else
               {
                  _SafeStr_7136 = _loc1_;
                  _SafeStr_7654 = _loc2_;
               }
            }
         }
      }
      
      private function onRoomEngineObjectPlaySound(param1:Event) : void
      {
         var _loc2_:RoomEngineObjectPlaySoundEvent = RoomEngineObjectPlaySoundEvent(param1);
         if(param1.type == "REPSE_PLAY_SOUND")
         {
            playSound(_loc2_.soundId);
         }
         if(param1.type == "REPSE_PLAY_SOUND_AT_PITCH")
         {
            playSoundAtPitch(_loc2_.soundId,_loc2_.pitch);
         }
      }
      
      public function update(param1:uint) : void
      {
         if(_SafeStr_7242 != null)
         {
            _SafeStr_7242.update(param1);
         }
         loadNextSong();
      }
      
      public function mute(param1:Boolean) : void
      {
         _SafeStr_9425 = param1;
         updateVolumeSetting(_genericVolume,_furniVolume,_traxVolume);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_65 = "_-g1t"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_313 = "_-T1f"
 * @identifier _SafeCls_692 = "_-D26"
 * @identifier _SafeCls_881 = "_-B1u"
 * @identifier _SafeCls_1712 = "_-U1d"
 * @identifier _SafeCls_4763 = "_-N21"
 * @identifier _SafeCls_4770 = "_-51W"
 * @identifier _SafeCls_5988 = "_-SY"
 * @identifier _SafeCls_6030 = "_-xt"
 * @identifier _SafePkg_190 = "_-G2x"
 * @identifier _SafePkg_207 = "_-Gy"
 * @identifier _SafePkg_314 = "_-21r"
 * @identifier _SafePkg_1713 = "_-71d"
 * @identifier _SafeStr_2139 = "_-2R"
 * @identifier _SafeStr_6891 = "_-22Z"
 * @identifier _SafeStr_7136 = "_-Y1D"
 * @identifier _SafeStr_7242 = "_-hX"
 * @identifier _SafeStr_7654 = "_-C1C"
 * @identifier _SafeStr_7754 = "_-rd"
 * @identifier _SafeStr_7988 = "_-K10"
 * @identifier _SafeStr_8662 = "_-22j"
 * @identifier _SafeStr_9425 = "_-X1d"
 */
