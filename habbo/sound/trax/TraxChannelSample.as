package com.sulake.habbo.sound.trax
{
   public class TraxChannelSample
   {
      
      private var _SafeStr_9244:TraxSample = null;
      
      private var _offset:int = 0;
      
      public function TraxChannelSample(param1:TraxSample, param2:int)
      {
         super();
         _SafeStr_9244 = param1;
         _offset = param2;
      }
      
      public function setSample(param1:Vector.<int>, param2:int, param3:int) : void
      {
         _offset = _SafeStr_9244.setSample(param1,param2,param3,_offset);
      }
      
      public function addSample(param1:Vector.<int>, param2:int, param3:int) : void
      {
         _offset = _SafeStr_9244.addSample(param1,param2,param3,_offset);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_9244 = "_-6q"
 */
