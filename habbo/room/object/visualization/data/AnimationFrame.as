package com.sulake.habbo.room.object.visualization.data
{
   public class AnimationFrame
   {
      
      public static const FRAME_REPEAT_FOREVER:int = -1;
      
      public static const _SafeStr_10409:int = -1;
      
      private static const POOL_SIZE_LIMIT:int = 6000;
      
      private static const _SafeStr_8462:Array = [];
      
      private var _SafeStr_2485:int = 0;
      
      private var _SafeStr_2146:int = 0;
      
      private var _SafeStr_2143:int = 0;
      
      private var _SafeStr_2500:int = 1;
      
      private var _SafeStr_8351:int = 1;
      
      private var _SafeStr_9127:int = 1;
      
      private var _SafeStr_10130:int = -1;
      
      private var _activeSequenceOffset:int = 0;
      
      private var _isLastFrame:Boolean = false;
      
      private var _SafeStr_9183:Boolean = false;
      
      public function AnimationFrame()
      {
         super();
      }
      
      public static function allocate(param1:int, param2:int, param3:int, param4:int, param5:int, param6:Boolean, param7:int = -1, param8:int = 0) : AnimationFrame
      {
         var _loc9_:AnimationFrame = _SafeStr_8462.length > 0 ? _SafeStr_8462.pop() : new AnimationFrame();
         _loc9_._SafeStr_9183 = false;
         _loc9_._SafeStr_2485 = param1;
         _loc9_._SafeStr_2146 = param2;
         _loc9_._SafeStr_2143 = param3;
         _loc9_._isLastFrame = param6;
         if(param4 < 1)
         {
            param4 = 1;
         }
         _loc9_._SafeStr_2500 = param4;
         if(param5 < 0)
         {
            param5 = -1;
         }
         _loc9_._SafeStr_8351 = param5;
         _loc9_._SafeStr_9127 = param5;
         if(param7 >= 0)
         {
            _loc9_._SafeStr_10130 = param7;
            _loc9_._activeSequenceOffset = param8;
         }
         return _loc9_;
      }
      
      public function get id() : int
      {
         if(_SafeStr_2485 >= 0)
         {
            return _SafeStr_2485;
         }
         return -_SafeStr_2485 * Math.random();
      }
      
      public function get x() : int
      {
         return _SafeStr_2146;
      }
      
      public function get y() : int
      {
         return _SafeStr_2143;
      }
      
      public function get repeats() : int
      {
         return _SafeStr_2500;
      }
      
      public function get frameRepeats() : int
      {
         return _SafeStr_8351;
      }
      
      public function get isLastFrame() : Boolean
      {
         return _isLastFrame;
      }
      
      public function get remainingFrameRepeats() : int
      {
         if(_SafeStr_8351 < 0)
         {
            return -1;
         }
         return _SafeStr_9127;
      }
      
      public function set remainingFrameRepeats(param1:int) : void
      {
         if(param1 < 0)
         {
            param1 = 0;
         }
         if(_SafeStr_8351 > 0 && param1 > _SafeStr_8351)
         {
            param1 = _SafeStr_8351;
         }
         _SafeStr_9127 = param1;
      }
      
      public function get activeSequence() : int
      {
         return _SafeStr_10130;
      }
      
      public function get activeSequenceOffset() : int
      {
         return _activeSequenceOffset;
      }
      
      public function recycle() : void
      {
         if(!_SafeStr_9183)
         {
            _SafeStr_9183 = true;
            if(_SafeStr_8462.length < 6000)
            {
               _SafeStr_8462.push(this);
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2143 = "_-35"
 * @identifier _SafeStr_2146 = "_-B2y"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_2500 = "_-Z4"
 * @identifier _SafeStr_8351 = "_-52W"
 * @identifier _SafeStr_8462 = "_-Ul"
 * @identifier _SafeStr_9127 = "_-C1u"
 * @identifier _SafeStr_9183 = "_-H1j"
 * @identifier _SafeStr_10130 = "_-Lm"
 * @identifier _SafeStr_10409 = "_-52m"
 */
