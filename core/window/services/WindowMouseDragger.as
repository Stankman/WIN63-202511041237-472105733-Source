package com.sulake.core.window.services
{
   import flash.display.DisplayObject;
   
   public class WindowMouseDragger extends WindowMouseOperator implements IMouseDraggingService
   {
      
      public function WindowMouseDragger(param1:DisplayObject)
      {
         super(param1);
      }
      
      override public function operate(param1:int, param2:int) : void
      {
         _mouse.x = param1;
         _mouse.y = param2;
         getMousePositionRelativeTo(_window,_mouse,_SafeStr_6828);
         _window.offset(_SafeStr_6828.x - _offset.x,_SafeStr_6828.y - _offset.y);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6828 = "_-h1j"
 */
