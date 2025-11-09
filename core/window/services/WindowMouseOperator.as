package com.sulake.core.window.services
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window.WindowController;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.events._SafeCls_5966;
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   
   public class WindowMouseOperator implements _SafeCls_47
   {
      
      protected var _SafeStr_2622:DisplayObject;
      
      protected var _window:WindowController;
      
      protected var _SafeStr_7576:Boolean;
      
      protected var _offset:Point;
      
      protected var _mouse:Point;
      
      protected var _SafeStr_6828:Point;
      
      protected var _SafeStr_2759:uint;
      
      private var _disposed:Boolean = false;
      
      public function WindowMouseOperator(param1:DisplayObject)
      {
         super();
         _SafeStr_2622 = param1;
         _SafeStr_6828 = new Point();
         _mouse = new Point();
         _offset = new Point();
         _SafeStr_7576 = false;
         _SafeStr_2759 = 0;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         end(_window);
         _offset = null;
         _mouse = null;
         _SafeStr_6828 = null;
         _SafeStr_2622 = null;
         _disposed = true;
      }
      
      public function begin(param1:_SafeCls_5959, param2:uint = 0) : _SafeCls_5959
      {
         _SafeStr_2759 = param2;
         var _loc3_:_SafeCls_5959 = _window;
         if(_window != null)
         {
            end(_window);
         }
         if(param1 && !param1.disposed)
         {
            _SafeStr_2622.addEventListener("mouseDown",handler,false);
            _SafeStr_2622.addEventListener("mouseUp",handler,false);
            _SafeStr_2622.addEventListener("enterFrame",handler);
            _mouse.x = _SafeStr_2622.mouseX;
            _mouse.y = _SafeStr_2622.mouseY;
            _window = WindowController(param1);
            getMousePositionRelativeTo(param1,_mouse,_offset);
            _window.addEventListener("WE_DESTROYED",clientWindowDestroyed);
            _SafeStr_7576 = true;
         }
         return _loc3_;
      }
      
      public function end(param1:_SafeCls_5959) : _SafeCls_5959
      {
         var _loc2_:_SafeCls_5959 = _window;
         if(_SafeStr_7576)
         {
            if(_window == param1)
            {
               _SafeStr_2622.removeEventListener("mouseDown",handler,false);
               _SafeStr_2622.removeEventListener("mouseUp",handler,false);
               _SafeStr_2622.removeEventListener("enterFrame",handler);
               if(!_window.disposed)
               {
                  _window.removeEventListener("WE_DESTROYED",clientWindowDestroyed);
               }
               _window = null;
               _SafeStr_7576 = false;
            }
         }
         return _loc2_;
      }
      
      protected function handler(param1:Event) : void
      {
         var _loc2_:MouseEvent = null;
         if(_SafeStr_7576)
         {
            if(param1.type == "enterFrame")
            {
               if(_window.disposed)
               {
                  end(_window);
               }
               else if(_mouse.x != _SafeStr_2622.mouseX || _mouse.y != _SafeStr_2622.mouseY)
               {
                  operate(_SafeStr_2622.mouseX,_SafeStr_2622.mouseY);
                  _mouse.x = _SafeStr_2622.mouseX;
                  _mouse.y = _SafeStr_2622.mouseY;
               }
               return;
            }
            _loc2_ = param1 as MouseEvent;
            if(_loc2_ != null)
            {
               var _loc3_:* = _loc2_.type;
               if("mouseUp" === _loc3_)
               {
                  end(_window);
               }
            }
         }
      }
      
      public function operate(param1:int, param2:int) : void
      {
         _mouse.x = param1;
         _mouse.y = param2;
         getMousePositionRelativeTo(_window,_mouse,_SafeStr_6828);
         _window.offset(_SafeStr_6828.x - _offset.x,_SafeStr_6828.y - _offset.y);
      }
      
      private function clientWindowDestroyed(param1:_SafeCls_5966) : void
      {
         end(_window);
      }
      
      protected function getMousePositionRelativeTo(param1:_SafeCls_5959, param2:Point, param3:Point) : void
      {
         param1.getGlobalPosition(param3);
         param3.x = param2.x - param3.x;
         param3.y = param2.y - param3.y;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeStr_2622 = "_-w1N"
 * @identifier _SafeStr_2759 = "_-hJ"
 * @identifier _SafeStr_6828 = "_-h1j"
 * @identifier _SafeStr_7576 = "_-Nw"
 */
