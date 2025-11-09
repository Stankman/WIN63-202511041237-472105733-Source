package com.sulake.habbo.sound
{
   import flash.events.Event;
   import flash.media.Sound;
   import flash.media.SoundChannel;
   import flash.media.SoundTransform;
   
   public class HabboSoundBase implements _SafeCls_5988
   {
      
      private var _SafeStr_7125:SoundChannel = null;
      
      private var _SafeStr_6745:Boolean;
      
      private var _volume:Number;
      
      private var _SafeStr_8901:int;
      
      protected var _soundObject:Sound = null;
      
      public function HabboSoundBase(param1:Sound, param2:int = 0)
      {
         super();
         _soundObject = param1;
         _soundObject.addEventListener("complete",onComplete);
         _volume = 1;
         _SafeStr_6745 = false;
         _SafeStr_8901 = param2;
      }
      
      protected function getSoundObject() : Sound
      {
         return _soundObject;
      }
      
      protected function getSoundChannel() : SoundChannel
      {
         return _SafeStr_7125;
      }
      
      protected function setSoundChannel(param1:SoundChannel) : void
      {
         _SafeStr_7125 = param1;
      }
      
      protected function setComplete(param1:Boolean) : void
      {
         _SafeStr_6745 = param1;
      }
      
      public function dispose() : void
      {
         stop();
         _SafeStr_7125 = null;
         _soundObject = null;
      }
      
      public function play(param1:Number = 0) : Boolean
      {
         _SafeStr_6745 = false;
         _SafeStr_7125 = _soundObject.play(0,_SafeStr_8901);
         setChannelVolume(_volume);
         return true;
      }
      
      public function stop() : Boolean
      {
         if(_SafeStr_7125)
         {
            _SafeStr_7125.stop();
         }
         return true;
      }
      
      public function get volume() : Number
      {
         return _volume;
      }
      
      public function set volume(param1:Number) : void
      {
         _volume = param1;
         setChannelVolume(param1);
      }
      
      protected function setChannelVolume(param1:Number) : void
      {
         if(_SafeStr_7125 != null)
         {
            _SafeStr_7125.soundTransform = new SoundTransform(param1);
         }
      }
      
      public function get position() : Number
      {
         return _SafeStr_7125.position;
      }
      
      public function set position(param1:Number) : void
      {
      }
      
      public function get length() : Number
      {
         return _soundObject.length;
      }
      
      public function get ready() : Boolean
      {
         return !_soundObject.isBuffering;
      }
      
      public function get finished() : Boolean
      {
         return !_SafeStr_6745;
      }
      
      public function get fadeOutSeconds() : Number
      {
         return 0;
      }
      
      public function set fadeOutSeconds(param1:Number) : void
      {
      }
      
      public function get fadeInSeconds() : Number
      {
         return 0;
      }
      
      public function set fadeInSeconds(param1:Number) : void
      {
      }
      
      private function onComplete(param1:Event) : void
      {
         _SafeStr_6745 = true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5988 = "_-SY"
 * @identifier _SafeStr_6745 = "_-AS"
 * @identifier _SafeStr_7125 = "_-012"
 * @identifier _SafeStr_8901 = "_-52C"
 */
