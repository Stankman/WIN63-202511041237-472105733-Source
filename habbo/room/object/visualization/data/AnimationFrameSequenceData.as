package com.sulake.habbo.room.object.visualization.data
{
   public class AnimationFrameSequenceData
   {
      
      private var _SafeStr_6788:Array = [];
      
      private var _SafeStr_7272:Array = [];
      
      private var _SafeStr_8351:Array = [];
      
      private var _SafeStr_9137:Boolean = false;
      
      private var _SafeStr_8901:int = 1;
      
      public function AnimationFrameSequenceData(param1:int, param2:Boolean)
      {
         super();
         if(param1 < 1)
         {
            param1 = 1;
         }
         _SafeStr_8901 = param1;
         _SafeStr_9137 = param2;
      }
      
      public function get isRandom() : Boolean
      {
         return _SafeStr_9137;
      }
      
      public function get frameCount() : int
      {
         return _SafeStr_7272.length * _SafeStr_8901;
      }
      
      public function dispose() : void
      {
         _SafeStr_6788 = [];
      }
      
      public function initialize() : void
      {
         var _loc3_:int = 0;
         var _loc1_:int = 1;
         var _loc2_:int = -1;
         _loc3_ = _SafeStr_7272.length - 1;
         while(_loc3_ >= 0)
         {
            if(_SafeStr_7272[_loc3_] == _loc2_)
            {
               _loc1_++;
            }
            else
            {
               _loc2_ = int(_SafeStr_7272[_loc3_]);
               _loc1_ = 1;
            }
            _SafeStr_8351[_loc3_] = _loc1_;
            _loc3_--;
         }
      }
      
      public function addFrame(param1:int, param2:int, param3:int, param4:int, param5:int, param6:_SafeCls_6159) : void
      {
         var _loc8_:AnimationFrameData = null;
         if(_SafeStr_6788.length > 0)
         {
            _loc8_ = _SafeStr_6788[_SafeStr_6788.length - 1];
            if(_loc8_.id == param1 && !_loc8_.hasDirectionalOffsets() && _loc8_.x == param2 && _loc8_.y == param3 && _loc8_.randomX == param4 && param4 == 0 && _loc8_.randomY == param5 && param5 == 0)
            {
               var _loc7_:int = 1 + _loc8_.repeats;
               _SafeStr_6788.pop();
            }
         }
         var _loc9_:AnimationFrameData = null;
         if(param6 == null)
         {
            _loc9_ = new AnimationFrameData(param1,param2,param3,param4,param5,1);
         }
         else
         {
            _loc9_ = new AnimationFrameDirectionalData(param1,param2,param3,param4,param5,param6,1);
         }
         _SafeStr_6788.push(_loc9_);
         _SafeStr_7272.push(_SafeStr_6788.length - 1);
         _SafeStr_8351.push(1);
      }
      
      public function getFrame(param1:int) : AnimationFrameData
      {
         if(_SafeStr_6788.length == 0 || param1 < 0 || param1 >= frameCount)
         {
            return null;
         }
         param1 = int(_SafeStr_7272[param1 % _SafeStr_7272.length]);
         return _SafeStr_6788[param1] as AnimationFrameData;
      }
      
      public function getFrameIndex(param1:int) : int
      {
         if(param1 < 0 || param1 >= frameCount)
         {
            return -1;
         }
         if(_SafeStr_9137)
         {
            param1 = Math.random() * _SafeStr_7272.length;
            if(param1 == _SafeStr_7272.length)
            {
               param1--;
            }
         }
         return param1;
      }
      
      public function getRepeats(param1:int) : int
      {
         if(param1 < 0 || param1 >= frameCount)
         {
            return 0;
         }
         return _SafeStr_8351[param1 % _SafeStr_8351.length];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6159 = "_-51A"
 * @identifier _SafeStr_6788 = "_-V1k"
 * @identifier _SafeStr_7272 = "_-Fm"
 * @identifier _SafeStr_8351 = "_-52W"
 * @identifier _SafeStr_8901 = "_-52C"
 * @identifier _SafeStr_9137 = "_-ci"
 */
