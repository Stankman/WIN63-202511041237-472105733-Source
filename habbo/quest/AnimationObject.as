package com.sulake.habbo.quest
{
   import com.sulake.core.runtime._SafeCls_47;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public interface AnimationObject extends _SafeCls_47
   {
      
      function getPosition(param1:int) : Point;
      
      function getBitmap(param1:int) : BitmapData;
      
      function isFinished(param1:int) : Boolean;
      
      function onAnimationStart() : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 */
