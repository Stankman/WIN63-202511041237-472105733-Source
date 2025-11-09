package com.sulake.core.window.utils
{
   import flash.events.IEventDispatcher;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   
   public class MouseEventQueue extends GenericEventQueue
   {
      
      protected var _SafeStr_8837:Point;
      
      public function MouseEventQueue(param1:IEventDispatcher)
      {
         super(param1);
         _SafeStr_8837 = new Point();
         _SafeStr_2272.addEventListener("click",mouseEventListener,false);
         _SafeStr_2272.addEventListener("doubleClick",mouseEventListener,false);
         _SafeStr_2272.addEventListener("mouseDown",mouseEventListener,false);
         _SafeStr_2272.addEventListener("mouseMove",mouseEventListener,false);
         _SafeStr_2272.addEventListener("mouseUp",mouseEventListener,false);
         _SafeStr_2272.addEventListener("mouseWheel",mouseEventListener,false);
      }
      
      public function get mousePosition() : Point
      {
         return _SafeStr_8837;
      }
      
      override public function dispose() : void
      {
         if(!_disposed)
         {
            _SafeStr_2272.removeEventListener("click",mouseEventListener,false);
            _SafeStr_2272.removeEventListener("doubleClick",mouseEventListener,false);
            _SafeStr_2272.removeEventListener("mouseDown",mouseEventListener,false);
            _SafeStr_2272.removeEventListener("mouseMove",mouseEventListener,false);
            _SafeStr_2272.removeEventListener("mouseUp",mouseEventListener,false);
            _SafeStr_2272.removeEventListener("mouseWheel",mouseEventListener,false);
            super.dispose();
         }
      }
      
      private function mouseEventListener(param1:MouseEvent) : void
      {
         _SafeStr_8837.x = param1.stageX;
         _SafeStr_8837.y = param1.stageY;
         _eventArray.push(param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2272 = "_-M2C"
 * @identifier _SafeStr_8837 = "_-W1h"
 */
