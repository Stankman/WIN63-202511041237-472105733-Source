package com.sulake.habbo.sound
{
   import com.sulake.core.runtime._SafeCls_75;
   import flash.media.Sound;
   import flash.media.SoundTransform;
   import flash.utils.ByteArray;
   
   public class HabboSoundWithPitch extends HabboSoundBase implements _SafeCls_75
   {
      
      private const SILENCE_MS:uint = 50;
      
      private const FADEIN_MS:uint = 175;
      
      private var _SafeStr_8145:Number;
      
      private var _SafeStr_8453:Sound;
      
      private var _SafeStr_6919:ByteArray;
      
      private var _SafeStr_9812:int;
      
      private var _SafeStr_8743:uint = 0;
      
      private var _SafeStr_8967:uint = 0;
      
      private var _SafeStr_8782:Boolean = false;
      
      public function HabboSoundWithPitch(param1:Sound, param2:Number = 1)
      {
         super(param1);
         _SafeStr_8145 = param2;
         _SafeStr_8453 = new Sound();
         extractMonoSamples();
         setPitch(_SafeStr_8145);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _SafeStr_8453 = null;
         if(_SafeStr_6919 != null)
         {
            _SafeStr_6919.clear();
            _SafeStr_6919 = null;
         }
      }
      
      override public function play(param1:Number = 0) : Boolean
      {
         stop();
         _SafeStr_8967 = _SafeStr_8743;
         _SafeStr_8782 = false;
         setComplete(false);
         setSoundChannel(_SafeStr_8453.play(0,0,new SoundTransform(0)));
         return true;
      }
      
      override public function stop() : Boolean
      {
         if(getSoundChannel() != null)
         {
            getSoundChannel().stop();
         }
         return true;
      }
      
      public function update(param1:uint) : void
      {
         _SafeStr_8743 += param1;
         var _loc2_:uint = uint(_SafeStr_8743 - _SafeStr_8967);
         if(_SafeStr_8967 > 0 && _loc2_ < 50)
         {
            setChannelVolume(0);
         }
         else if(_SafeStr_8967 > 0 && _loc2_ >= 50 && _loc2_ < 175)
         {
            setChannelVolume(volume * (_loc2_ / 175));
         }
         else if(!_SafeStr_8782)
         {
            setChannelVolume(volume);
            _SafeStr_8782 = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_6919 == null;
      }
      
      public function setPitch(param1:Number) : void
      {
         var _loc5_:Number = NaN;
         _SafeStr_8145 = param1;
         var _loc6_:ByteArray = new ByteArray();
         var _loc3_:uint = uint(int(_SafeStr_6919.length / 4 * _SafeStr_8145));
         var _loc2_:Number = 0;
         var _loc4_:int = 0;
         while(0 < _loc3_ && int(_loc2_) * 4 < _SafeStr_6919.length)
         {
            _SafeStr_6919.position = int(_loc2_) * 4;
            _loc5_ = _SafeStr_6919.readFloat();
            _loc6_.writeFloat(_loc5_);
            _loc6_.writeFloat(_loc5_);
            _loc2_ += _SafeStr_8145;
            _loc4_++;
         }
         _loc6_.position = 0;
         _SafeStr_8453.loadPCMFromByteArray(_loc6_,_loc6_.length / 8,"float");
      }
      
      private function extractMonoSamples() : void
      {
         var _loc3_:Number = NaN;
         var _loc1_:ByteArray = new ByteArray();
         _soundObject.extract(_loc1_,int(_soundObject.length * 44.1),0);
         _SafeStr_6919 = new ByteArray();
         _SafeStr_9812 = _loc1_.length / 8;
         _loc1_.position = 0;
         var _loc2_:int = 0;
         while(0 < _SafeStr_9812)
         {
            _loc3_ = _loc1_.readFloat();
            _loc1_.readFloat();
            _SafeStr_6919.writeFloat(_loc3_);
            _loc2_++;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeStr_6919 = "_-D17"
 * @identifier _SafeStr_8145 = "_-MD"
 * @identifier _SafeStr_8453 = "_-f1w"
 * @identifier _SafeStr_8743 = "_-iu"
 * @identifier _SafeStr_8782 = "_-X1p"
 * @identifier _SafeStr_8967 = "_-n1d"
 * @identifier _SafeStr_9812 = "_-2M"
 */
