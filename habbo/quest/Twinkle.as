package com.sulake.habbo.quest
{
   import com.sulake.core.runtime._SafeCls_47;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class Twinkle implements AnimationObject, _SafeCls_47
   {
      
      private static const FRAME_DURATION_IN_MSECS:int = 100;
      
      private static const FRAME_NOT_STARTED:int = -1;
      
      private static const FRAME_FINISHED:int = -2;
      
      private static const FRAME_SEQUENCE:Array = [1,2,3,4,5,6,5,4,3,2,1];
      
      private static const _SafeStr_9388:Point = new Point(44,44);
      
      private var _SafeStr_7762:TwinkleImages;
      
      private var _SafeStr_9525:int;
      
      private var _SafeStr_2942:Point;
      
      public function Twinkle(param1:TwinkleImages, param2:int)
      {
         super();
         _SafeStr_7762 = param1;
         _SafeStr_9525 = param2;
      }
      
      public function dispose() : void
      {
         _SafeStr_7762 = null;
         _SafeStr_2942 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_7762 == null;
      }
      
      public function onAnimationStart() : void
      {
         _SafeStr_2942 = new Point(Math.round(Math.random() * _SafeStr_9388.x),Math.round(Math.random() * _SafeStr_9388.y));
      }
      
      public function getPosition(param1:int) : Point
      {
         return _SafeStr_2942;
      }
      
      public function isFinished(param1:int) : Boolean
      {
         return getFrame(param1) == -2;
      }
      
      public function getBitmap(param1:int) : BitmapData
      {
         var _loc3_:int = getFrame(param1);
         return _SafeStr_7762.getImage(FRAME_SEQUENCE[_loc3_]);
      }
      
      private function getFrame(param1:int) : int
      {
         var _loc2_:int = param1 - _SafeStr_9525;
         if(_loc2_ < 0)
         {
            return -1;
         }
         var _loc3_:int = Math.floor(_loc2_ / 100);
         if(_loc3_ >= FRAME_SEQUENCE.length)
         {
            return -2;
         }
         return _loc3_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeStr_2942 = "_-oX"
 * @identifier _SafeStr_7762 = "_-MS"
 * @identifier _SafeStr_9388 = "_-a6"
 * @identifier _SafeStr_9525 = "_-3s"
 */
