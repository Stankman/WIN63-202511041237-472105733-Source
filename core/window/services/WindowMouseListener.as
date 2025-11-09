package com.sulake.core.window.services
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.events.WindowMouseEvent;
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.geom.Point;
   
   public class WindowMouseListener extends WindowMouseOperator implements IMouseListenerService
   {
      
      private var _SafeStr_8560:Array = [];
      
      private var _SafeStr_8305:uint = 0;
      
      public function WindowMouseListener(param1:DisplayObject)
      {
         super(param1);
      }
      
      public function get eventTypes() : Array
      {
         return _SafeStr_8560;
      }
      
      public function get areaLimit() : uint
      {
         return _SafeStr_8305;
      }
      
      public function set areaLimit(param1:uint) : void
      {
         _SafeStr_8305 = param1;
      }
      
      override public function end(param1:_SafeCls_5959) : _SafeCls_5959
      {
         var _loc2_:int = 0;
         _loc2_ = int(_SafeStr_8560.length);
         while(_loc2_ > 0)
         {
            _SafeStr_8560.pop();
            _loc2_--;
         }
         return super.end(param1);
      }
      
      override protected function handler(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         if(_SafeStr_7576 && !_window.disposed)
         {
            if(_SafeStr_8560.indexOf(param1.type) >= 0)
            {
               if(param1 is WindowMouseEvent)
               {
                  _loc2_ = _window.hitTestGlobalPoint(new Point(WindowMouseEvent(param1).stageX,WindowMouseEvent(param1).stageY));
                  if(_SafeStr_8305 == 1 && !_loc2_)
                  {
                     return;
                  }
                  if(_SafeStr_8305 == 3 && _loc2_)
                  {
                     return;
                  }
               }
               _window.update(null,WindowMouseEvent(param1));
            }
         }
      }
      
      override public function operate(param1:int, param2:int) : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeStr_7576 = "_-Nw"
 * @identifier _SafeStr_8305 = "_-H2a"
 * @identifier _SafeStr_8560 = "_-N19"
 */
