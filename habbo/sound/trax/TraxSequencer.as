package com.sulake.habbo.sound.trax
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.habbo.sound._SafeCls_5988;
   import com.sulake.habbo.sound.events.SoundCompleteEvent;
   import flash.events.IEventDispatcher;
   import flash.events.SampleDataEvent;
   import flash.events.TimerEvent;
   import flash.media.Sound;
   import flash.media.SoundChannel;
   import flash.media.SoundTransform;
   import flash.utils.ByteArray;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   public class TraxSequencer implements _SafeCls_5988, _SafeCls_47
   {
      
      private static const SAMPLES_PER_SECOND:Number = 44100;
      
      private static const BUFFER_LENGTH:uint = 8192;
      
      private static const SAMPLES_BAR_LENGTH:uint = 88000;
      
      private static const BAR_LENGTH:uint = 88000;
      
      private static const MIXING_BUFFER:Vector.<int> = new Vector.<int>(8192,true);
      
      private static const INTERPOLATION_BUFFER:Vector.<int> = new Vector.<int>(8192,true);
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_2128:IEventDispatcher;
      
      private var _volume:Number;
      
      private var _sound:Sound;
      
      private var _SafeStr_7125:SoundChannel;
      
      private var _SafeStr_7201:TraxData;
      
      private var _SafeStr_8416:_SafeCls_58;
      
      private var _SafeStr_2296:Boolean;
      
      private var _SafeStr_2600:int;
      
      private var _SafeStr_8900:int = 0;
      
      private var _SafeStr_6792:uint;
      
      private var _SafeStr_6984:Array;
      
      private var _SafeStr_8225:Boolean;
      
      private var _SafeStr_7374:Boolean = true;
      
      private var _SafeStr_6882:uint;
      
      private var _SafeStr_9135:uint = 30;
      
      private var _SafeStr_7544:Boolean;
      
      private var _SafeStr_7261:Boolean;
      
      private var _SafeStr_7571:int;
      
      private var _SafeStr_7185:int;
      
      private var _SafeStr_7670:int;
      
      private var _SafeStr_6936:int;
      
      private var _SafeStr_7492:Timer;
      
      private var _SafeStr_7219:Timer;
      
      private var _SafeStr_8614:Boolean;
      
      private var _SafeStr_7893:int = 0;
      
      private var _SafeStr_8896:int = 0;
      
      public function TraxSequencer(param1:int, param2:TraxData, param3:_SafeCls_58, param4:IEventDispatcher)
      {
         super();
         _SafeStr_2128 = param4;
         _SafeStr_2600 = param1;
         _volume = 1;
         _sound = new Sound();
         _SafeStr_7125 = null;
         _SafeStr_8416 = param3;
         _SafeStr_7201 = param2;
         _SafeStr_2296 = true;
         _SafeStr_6792 = 0;
         _SafeStr_6984 = [];
         _SafeStr_8225 = false;
         _SafeStr_6882 = 0;
         _SafeStr_7374 = false;
         _SafeStr_7544 = false;
         _SafeStr_7261 = false;
         _SafeStr_7571 = 0;
         _SafeStr_7185 = 0;
         _SafeStr_7670 = 0;
         _SafeStr_6936 = 0;
      }
      
      public function set position(param1:Number) : void
      {
         _SafeStr_6792 = param1 * 44100;
      }
      
      public function get volume() : Number
      {
         return _volume;
      }
      
      public function get position() : Number
      {
         return _SafeStr_6792 / 44100;
      }
      
      public function get ready() : Boolean
      {
         return _SafeStr_2296;
      }
      
      public function set ready(param1:Boolean) : void
      {
         _SafeStr_2296 = param1;
      }
      
      public function get finished() : Boolean
      {
         return _SafeStr_7374;
      }
      
      public function get fadeOutSeconds() : Number
      {
         return _SafeStr_7185 / 44100;
      }
      
      public function set fadeOutSeconds(param1:Number) : void
      {
         _SafeStr_7185 = param1 * 44100;
      }
      
      public function get fadeInSeconds() : Number
      {
         return _SafeStr_7571 / 44100;
      }
      
      public function set fadeInSeconds(param1:Number) : void
      {
         _SafeStr_7571 = param1 * 44100;
      }
      
      public function get traxData() : TraxData
      {
         return _SafeStr_7201;
      }
      
      public function set volume(param1:Number) : void
      {
         _volume = param1;
         if(_SafeStr_7125 != null)
         {
            _SafeStr_7125.soundTransform = new SoundTransform(_volume);
         }
      }
      
      public function get length() : Number
      {
         return _SafeStr_6882 / 44100;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            stopImmediately();
            _SafeStr_7201 = null;
            _SafeStr_8416 = null;
            _SafeStr_6984 = null;
            _SafeStr_2128 = null;
            _sound = null;
            _disposed = true;
         }
      }
      
      public function prepare() : Boolean
      {
         if(!_SafeStr_2296)
         {
            _SafeCls_48.log("Cannot start trax playback until samples ready!");
            return false;
         }
         if(!_SafeStr_8225)
         {
            if(_SafeStr_7201 != null)
            {
               _SafeStr_8614 = false;
               if(_SafeStr_7201.hasMetaData)
               {
                  _SafeStr_8614 = _SafeStr_7201.metaCutMode;
               }
               if(_SafeStr_8614)
               {
                  if(!prepareSequence())
                  {
                     _SafeCls_48.log("Cannot start playback, prepare sequence failed!");
                     return false;
                  }
               }
               else if(!prepareLegacySequence())
               {
                  _SafeCls_48.log("Cannot start playback, prepare legacy sequence failed!");
                  return false;
               }
            }
         }
         return true;
      }
      
      private function prepareLegacySequence() : Boolean
      {
         var _loc8_:int = 0;
         var _loc3_:_SafeCls_58 = null;
         var _loc7_:TraxChannel = null;
         var _loc4_:* = 0;
         var _loc2_:* = 0;
         var _loc9_:int = 0;
         var _loc5_:int = 0;
         var _loc12_:TraxSample = null;
         var _loc11_:int = 0;
         var _loc6_:int = 0;
         var _loc10_:int = 0;
         if(_SafeStr_6984 == null)
         {
            return false;
         }
         var _loc1_:uint = uint(getTimer());
         _loc8_ = 0;
         while(_loc8_ < _SafeStr_7201.channels.length)
         {
            _loc3_ = new _SafeCls_58();
            _loc7_ = _SafeStr_7201.channels[_loc8_] as TraxChannel;
            _loc4_ = 0;
            _loc2_ = 0;
            _loc9_ = 0;
            while(_loc9_ < _loc7_.itemCount)
            {
               _loc5_ = _loc7_.getItem(_loc9_).id;
               _loc12_ = _SafeStr_8416.getValue(_loc5_) as TraxSample;
               _loc12_.setUsageFromSong(_SafeStr_2600,_loc1_);
               if(_loc12_ == null)
               {
                  _SafeCls_48.log("Error in prepareLegacySequence(), sample was null!");
                  return false;
               }
               _loc11_ = getSampleBars(_loc12_.length);
               _loc6_ = _loc7_.getItem(_loc9_).length / _loc11_;
               _loc10_ = 0;
               while(_loc10_ < _loc6_)
               {
                  if(_loc5_ != 0)
                  {
                     _loc3_.add(_loc4_,_loc12_);
                  }
                  _loc2_ += _loc11_;
                  _loc4_ = _loc2_ * 88000;
                  _loc10_++;
               }
               if(_SafeStr_6882 < _loc4_)
               {
                  _SafeStr_6882 = _loc4_;
               }
               _loc9_++;
            }
            _SafeStr_6984.push(_loc3_);
            _loc8_++;
         }
         _SafeStr_8225 = true;
         return true;
      }
      
      private function prepareSequence() : Boolean
      {
         var _loc6_:int = 0;
         var _loc12_:_SafeCls_58 = null;
         var _loc5_:TraxChannel = null;
         var _loc2_:* = 0;
         var _loc11_:* = 0;
         var _loc13_:Boolean = false;
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc9_:TraxSample = null;
         var _loc3_:int = 0;
         var _loc14_:int = 0;
         var _loc8_:int = 0;
         var _loc1_:int = 0;
         if(_SafeStr_6984 == null)
         {
            return false;
         }
         var _loc10_:uint = uint(getTimer());
         _loc6_ = 0;
         while(_loc6_ < _SafeStr_7201.channels.length)
         {
            _loc12_ = new _SafeCls_58();
            _loc5_ = _SafeStr_7201.channels[_loc6_] as TraxChannel;
            _loc2_ = 0;
            _loc11_ = 0;
            _loc13_ = false;
            _loc7_ = 0;
            while(_loc7_ < _loc5_.itemCount)
            {
               _loc4_ = _loc5_.getItem(_loc7_).id;
               _loc9_ = _SafeStr_8416.getValue(_loc4_) as TraxSample;
               _loc9_.setUsageFromSong(_SafeStr_2600,_loc10_);
               if(_loc9_ == null)
               {
                  _SafeCls_48.log("Error in prepareSequence(), sample was null!");
                  return false;
               }
               _loc3_ = int(_loc11_);
               _loc14_ = int(_loc2_);
               _loc8_ = getSampleBars(_loc9_.length);
               _loc1_ = _loc5_.getItem(_loc7_).length;
               while(_loc3_ < _loc11_ + _loc1_)
               {
                  if(_loc4_ != 0 || _loc13_)
                  {
                     _loc12_.add(_loc14_,_loc9_);
                     _loc13_ = false;
                  }
                  _loc3_ += _loc8_;
                  _loc14_ = _loc3_ * 88000;
                  if(_loc3_ > _loc11_ + _loc1_)
                  {
                     _loc13_ = true;
                  }
               }
               _loc11_ += _loc5_.getItem(_loc7_).length;
               _loc2_ = _loc11_ * 88000;
               if(_SafeStr_6882 < _loc2_)
               {
                  _SafeStr_6882 = _loc2_;
               }
               _loc7_++;
            }
            _SafeStr_6984.push(_loc12_);
            _loc6_++;
         }
         _SafeStr_8225 = true;
         return true;
      }
      
      public function play(param1:Number = 0) : Boolean
      {
         if(!prepare())
         {
            return false;
         }
         removeFadeoutStopTimer();
         if(_SafeStr_7125 != null)
         {
            stopImmediately();
         }
         if(_SafeStr_7571 > 0)
         {
            _SafeStr_7544 = true;
            _SafeStr_7670 = 0;
         }
         _SafeStr_7261 = false;
         _SafeStr_6936 = 0;
         _SafeStr_7374 = false;
         _sound.addEventListener("sampleData",onSampleData);
         _SafeStr_8900 = param1 * 44100;
         _SafeStr_7893 = 0;
         _SafeStr_8896 = 0;
         _SafeStr_7125 = _sound.play();
         volume = _volume;
         return true;
      }
      
      public function render(param1:SampleDataEvent) : Boolean
      {
         if(!prepare())
         {
            return false;
         }
         while(!_SafeStr_7374)
         {
            onSampleData(param1);
         }
         return true;
      }
      
      public function stop() : Boolean
      {
         if(_SafeStr_7185 > 0 && !_SafeStr_7374)
         {
            stopWithFadeout();
         }
         else
         {
            playingComplete();
         }
         return true;
      }
      
      private function stopImmediately() : void
      {
         removeStopTimer();
         if(_SafeStr_7125 != null)
         {
            _SafeStr_7125.stop();
            _SafeStr_7125 = null;
         }
         if(_sound != null)
         {
            _sound.removeEventListener("sampleData",onSampleData);
         }
      }
      
      private function stopWithFadeout() : void
      {
         if(_SafeStr_7492 == null)
         {
            _SafeStr_7261 = true;
            _SafeStr_6936 = 0;
            _SafeStr_7492 = new Timer(_SafeStr_9135 + _SafeStr_7185 / (44100 / 1000),1);
            _SafeStr_7492.start();
            _SafeStr_7492.addEventListener("timerComplete",onFadeOutComplete);
         }
      }
      
      private function getSampleBars(param1:uint) : int
      {
         if(_SafeStr_8614)
         {
            return Math.round(param1 / 88000);
         }
         return Math.ceil(param1 / 88000);
      }
      
      private function getChannelSequenceOffsets() : Array
      {
         var _loc1_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:_SafeCls_58 = null;
         var _loc4_:int = 0;
         var _loc2_:Array = [];
         if(_SafeStr_6984 != null)
         {
            _loc1_ = int(_SafeStr_6984.length);
            _loc3_ = 0;
            while(_loc3_ < _loc1_)
            {
               _loc5_ = _SafeStr_6984[_loc3_];
               _loc4_ = 0;
               while(_loc4_ < _loc5_.length && _loc5_.getKey(_loc4_) < _SafeStr_6792)
               {
                  _loc4_++;
               }
               _loc2_.push(_loc4_ - 1);
               _loc3_++;
            }
         }
         return _loc2_;
      }
      
      private function mixChannelsIntoBuffer() : void
      {
         var _loc6_:int = 0;
         var _loc7_:_SafeCls_58 = null;
         var _loc14_:int = 0;
         var _loc8_:TraxSample = null;
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc13_:int = 0;
         var _loc11_:int = 0;
         var _loc3_:* = 0;
         var _loc10_:int = 0;
         var _loc9_:int = 0;
         if(_SafeStr_6984 == null)
         {
            return;
         }
         var _loc4_:Array = getChannelSequenceOffsets();
         var _loc1_:int = int(_SafeStr_6984.length);
         var _loc12_:TraxChannelSample = null;
         _loc6_ = _loc1_ - 1;
         while(_loc6_ >= 0)
         {
            _loc7_ = _SafeStr_6984[_loc6_];
            _loc14_ = int(_loc4_[_loc6_]);
            _loc8_ = _loc7_.getWithIndex(_loc14_);
            if(_loc8_ == null)
            {
               _loc12_ = null;
            }
            else
            {
               _loc2_ = _loc7_.getKey(_loc14_);
               _loc5_ = _SafeStr_6792 - _loc2_;
               if(_loc8_.id == 0 || _loc5_ < 0)
               {
                  _loc12_ = null;
               }
               else
               {
                  _loc12_ = new TraxChannelSample(_loc8_,_loc5_);
               }
            }
            _loc13_ = 8192;
            if(_SafeStr_6882 - _SafeStr_6792 < _loc13_)
            {
               _loc13_ = _SafeStr_6882 - _SafeStr_6792;
            }
            _loc11_ = 0;
            while(_loc11_ < _loc13_)
            {
               _loc3_ = _loc13_;
               if(_loc14_ < _loc7_.length - 1)
               {
                  _loc10_ = _loc7_.getKey(_loc14_ + 1);
                  if(_loc13_ + _SafeStr_6792 >= _loc10_)
                  {
                     _loc3_ = _loc10_ - _SafeStr_6792;
                  }
               }
               if(_loc3_ > _loc13_ - _loc11_)
               {
                  _loc3_ = _loc13_ - _loc11_;
               }
               if(_loc6_ == _loc1_ - 1)
               {
                  if(_loc12_ != null)
                  {
                     _loc12_.setSample(MIXING_BUFFER,_loc11_,_loc3_);
                     _loc11_ += _loc3_;
                  }
                  else
                  {
                     _loc9_ = 0;
                     while(_loc9_ < _loc3_)
                     {
                        MIXING_BUFFER[_loc11_++] = 0;
                        _loc9_++;
                     }
                  }
               }
               else
               {
                  if(_loc12_ != null)
                  {
                     _loc12_.addSample(MIXING_BUFFER,_loc11_,_loc3_);
                  }
                  _loc11_ += _loc3_;
               }
               if(_loc11_ < _loc13_)
               {
                  _loc8_ = _loc7_.getWithIndex(++_loc14_);
                  if(_loc8_ == null || _loc8_.id == 0)
                  {
                     _loc12_ = null;
                  }
                  else
                  {
                     _loc12_ = new TraxChannelSample(_loc8_,0);
                  }
               }
            }
            _loc6_--;
         }
      }
      
      private function checkSongFinishing() : void
      {
         var _loc1_:int = int(_SafeStr_6882 < _SafeStr_8900 ? _SafeStr_6882 : (_SafeStr_8900 > 0 ? _SafeStr_8900 : _SafeStr_6882));
         if(_SafeStr_6792 > _loc1_ + _SafeStr_9135 * (44100 / 1000) && !_SafeStr_7374)
         {
            _SafeStr_7374 = true;
            if(_SafeStr_7219 != null)
            {
               _SafeStr_7219.reset();
               _SafeStr_7219.removeEventListener("timerComplete",onPlayingComplete);
            }
            _SafeStr_7219 = new Timer(2,1);
            _SafeStr_7219.start();
            _SafeStr_7219.addEventListener("timerComplete",onPlayingComplete);
         }
         else if(_SafeStr_6792 > _loc1_ - _SafeStr_7185 && !_SafeStr_7261)
         {
            _SafeStr_7544 = false;
            _SafeStr_7261 = true;
            _SafeStr_6936 = 0;
         }
      }
      
      private function onSampleData(param1:SampleDataEvent) : void
      {
         if(param1.position > _SafeStr_7893)
         {
            _SafeStr_8896 = _SafeStr_8896 + 1;
            _SafeCls_48.log("Audio buffer under run...");
            _SafeStr_7893 = param1.position;
         }
         if(volume > 0)
         {
            mixChannelsIntoBuffer();
         }
         var _loc2_:int = 8192;
         if(_SafeStr_6882 - _SafeStr_6792 < _loc2_)
         {
            _loc2_ = _SafeStr_6882 - _SafeStr_6792;
            if(_loc2_ < 0)
            {
               _loc2_ = 0;
            }
         }
         if(volume <= 0)
         {
            _loc2_ = 0;
         }
         writeAudioToOutputStream(param1.data,_loc2_);
         _SafeStr_6792 += 8192;
         _SafeStr_7893 += 8192;
         if(_SafeStr_7125 != null)
         {
            _SafeStr_9135 = param1.position / 44100 * 1000 - _SafeStr_7125.position;
         }
         checkSongFinishing();
      }
      
      private function writeAudioToOutputStream(param1:ByteArray, param2:int) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc6_:* = 0;
         if(param2 > 0)
         {
            if(!_SafeStr_7544 && !_SafeStr_7261)
            {
               writeMixingBufferToOutputStream(param1,param2);
            }
            else
            {
               if(_SafeStr_7544)
               {
                  _loc3_ = 1 / _SafeStr_7571;
                  _loc4_ = _SafeStr_7670 / _SafeStr_7571;
                  _SafeStr_7670 += 8192;
                  if(_SafeStr_7670 > _SafeStr_7571)
                  {
                     _SafeStr_7544 = false;
                  }
               }
               else if(_SafeStr_7261)
               {
                  _loc3_ = -1 / _SafeStr_7185;
                  _loc4_ = 1 - _SafeStr_6936 / _SafeStr_7185;
                  _SafeStr_6936 += 8192;
                  if(_SafeStr_6936 > _SafeStr_7185)
                  {
                     _SafeStr_6936 = _SafeStr_7185;
                  }
               }
               writeMixingBufferToOutputStreamWithFade(param1,param2,_loc4_,_loc3_);
            }
         }
         var _loc5_:Number = 0;
         _loc6_ = param2;
         while(_loc6_ < 8192)
         {
            param1.writeFloat(_loc5_);
            param1.writeFloat(_loc5_);
            _loc6_++;
         }
      }
      
      private function writeMixingBufferToOutputStream(param1:ByteArray, param2:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:Number = 0;
         _loc3_ = 0;
         while(_loc3_ < param2)
         {
            _loc4_ = MIXING_BUFFER[_loc3_] * 0.000030517578125;
            param1.writeFloat(_loc4_);
            param1.writeFloat(_loc4_);
            _loc3_++;
         }
      }
      
      private function writeMixingBufferToOutputStreamWithFade(param1:ByteArray, param2:int, param3:Number, param4:Number) : void
      {
         var _loc6_:Number = 0;
         var _loc5_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < param2)
         {
            if(param3 < 0 || param3 > 1)
            {
               break;
            }
            _loc6_ = MIXING_BUFFER[_loc5_] * 0.000030517578125 * param3;
            param3 += param4;
            param1.writeFloat(_loc6_);
            param1.writeFloat(_loc6_);
            _loc5_++;
         }
         if(param3 < 0)
         {
            while(_loc5_ < param2)
            {
               param1.writeFloat(0);
               param1.writeFloat(0);
               _loc5_++;
            }
         }
         else if(param3 > 1)
         {
            while(_loc5_ < param2)
            {
               _loc6_ = MIXING_BUFFER[_loc5_] * 0.000030517578125;
               param3 += param4;
               param1.writeFloat(_loc6_);
               param1.writeFloat(_loc6_);
               _loc5_++;
            }
         }
      }
      
      private function onPlayingComplete(param1:TimerEvent) : void
      {
         if(_SafeStr_7374)
         {
            playingComplete();
         }
      }
      
      private function onFadeOutComplete(param1:TimerEvent) : void
      {
         removeFadeoutStopTimer();
         playingComplete();
      }
      
      private function playingComplete() : void
      {
         stopImmediately();
         _SafeStr_2128.dispatchEvent(new SoundCompleteEvent("SCE_TRAX_SONG_COMPLETE",_SafeStr_2600));
      }
      
      private function removeFadeoutStopTimer() : void
      {
         if(_SafeStr_7492 != null)
         {
            _SafeStr_7492.removeEventListener("timerComplete",onFadeOutComplete);
            _SafeStr_7492.reset();
            _SafeStr_7492 = null;
         }
      }
      
      private function removeStopTimer() : void
      {
         if(_SafeStr_7219 != null)
         {
            _SafeStr_7219.reset();
            _SafeStr_7219.removeEventListener("timerComplete",onPlayingComplete);
            _SafeStr_7219 = null;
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
 * @identifier _SafeCls_5988 = "_-SY"
 * @identifier _SafeStr_2128 = "_-125"
 * @identifier _SafeStr_2296 = "_-3U"
 * @identifier _SafeStr_2600 = "_-52B"
 * @identifier _SafeStr_6792 = "_-H2G"
 * @identifier _SafeStr_6882 = "_-M2x"
 * @identifier _SafeStr_6936 = "_-kK"
 * @identifier _SafeStr_6984 = "_-4C"
 * @identifier _SafeStr_7125 = "_-012"
 * @identifier _SafeStr_7185 = "_-m1H"
 * @identifier _SafeStr_7201 = "_-K20"
 * @identifier _SafeStr_7219 = "_-c1c"
 * @identifier _SafeStr_7261 = "_-N17"
 * @identifier _SafeStr_7374 = "_-S14"
 * @identifier _SafeStr_7492 = "_-4e"
 * @identifier _SafeStr_7544 = "_-QU"
 * @identifier _SafeStr_7571 = "_-Q1d"
 * @identifier _SafeStr_7670 = "_-rU"
 * @identifier _SafeStr_7893 = "_-uO"
 * @identifier _SafeStr_8225 = "_-N1b"
 * @identifier _SafeStr_8416 = "_-gh"
 * @identifier _SafeStr_8614 = "_-mE"
 * @identifier _SafeStr_8896 = "_-X1F"
 * @identifier _SafeStr_8900 = "_-9N"
 * @identifier _SafeStr_9135 = "_-M2v"
 */
