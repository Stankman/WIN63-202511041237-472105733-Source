package com.sulake.core.window.services
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.IInteractiveWindow;
   import com.sulake.core.window.components.IToolTipWindow;
   import flash.display.DisplayObject;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   
   public class WindowToolTipAgent extends WindowMouseOperator implements IToolTipAgentService
   {
      
      protected var _SafeStr_7235:String;
      
      protected var _SafeStr_6698:IToolTipWindow;
      
      protected var _SafeStr_7116:Timer;
      
      protected var _toolTipOffset:Point = new Point(20,20);
      
      protected var _pointerOffset:Point = new Point();
      
      protected var _SafeStr_8069:uint = 500;
      
      public function WindowToolTipAgent(param1:DisplayObject)
      {
         super(param1);
      }
      
      override public function begin(param1:_SafeCls_5959, param2:uint = 0) : _SafeCls_5959
      {
         if(param1 && !param1.disposed)
         {
            if(param1 is IInteractiveWindow)
            {
               _SafeStr_7235 = IInteractiveWindow(param1).toolTipCaption;
               _SafeStr_8069 = IInteractiveWindow(param1).toolTipDelay;
            }
            else
            {
               _SafeStr_7235 = param1.caption;
               _SafeStr_8069 = 500;
            }
            _mouse.x = _SafeStr_2622.mouseX;
            _mouse.y = _SafeStr_2622.mouseY;
            getMousePositionRelativeTo(param1,_mouse,_pointerOffset);
            if(_SafeStr_7116 == null)
            {
               _SafeStr_7116 = new Timer(_SafeStr_8069,1);
               _SafeStr_7116.addEventListener("timer",showToolTip);
            }
            _SafeStr_7116.reset();
            _SafeStr_7116.start();
         }
         return super.begin(param1,param2);
      }
      
      override public function end(param1:_SafeCls_5959) : _SafeCls_5959
      {
         if(_SafeStr_7116 != null)
         {
            _SafeStr_7116.stop();
            _SafeStr_7116.removeEventListener("timer",showToolTip);
            _SafeStr_7116 = null;
         }
         hideToolTip();
         return super.end(param1);
      }
      
      override public function operate(param1:int, param2:int) : void
      {
         if(_window && !_window.disposed)
         {
            _mouse.x = param1;
            _mouse.y = param2;
            getMousePositionRelativeTo(_window,_mouse,_pointerOffset);
            if(_SafeStr_6698 != null && !_SafeStr_6698.disposed)
            {
               _SafeStr_6698.x = param1 + _toolTipOffset.x;
               _SafeStr_6698.y = param2 + _toolTipOffset.y;
            }
         }
      }
      
      protected function showToolTip(param1:TimerEvent) : void
      {
         if(_SafeStr_7116 != null)
         {
            _SafeStr_7116.reset();
         }
         if(_window && !_window.disposed)
         {
            if(_window is IInteractiveWindow)
            {
               _SafeStr_7235 = IInteractiveWindow(_window).toolTipCaption;
            }
            else
            {
               _SafeStr_7235 = _window.caption;
            }
            if(_SafeStr_6698 == null || Boolean(_SafeStr_6698.disposed))
            {
               _SafeStr_6698 = _window.context.create(_window.name + "::ToolTip",_SafeStr_7235,8,_window.style,0x20 | 0,null,null,null,0,null,null) as IToolTipWindow;
            }
            var _loc2_:Point = new Point();
            _window.getGlobalPosition(null);
            _SafeStr_6698.x = null.x + _pointerOffset.x + _toolTipOffset.x;
            _SafeStr_6698.y = null.y + _pointerOffset.y + _toolTipOffset.y;
            _SafeStr_6698.visible = _SafeStr_6698.caption.length > 0;
         }
      }
      
      protected function hideToolTip() : void
      {
         if(_SafeStr_6698 != null && !_SafeStr_6698.disposed)
         {
            _SafeStr_6698.destroy();
            _SafeStr_6698 = null;
         }
      }
      
      public function updateCaption(param1:_SafeCls_5959) : void
      {
         var _loc2_:String = null;
         if(param1 == null || Boolean(param1.disposed) || _SafeStr_6698 == null || Boolean(_SafeStr_6698.disposed))
         {
            return;
         }
         if(param1 is IInteractiveWindow)
         {
            _loc2_ = IInteractiveWindow(param1).toolTipCaption;
         }
         else
         {
            _loc2_ = param1.caption;
         }
         if(_loc2_ != _SafeStr_7235)
         {
            _SafeStr_7235 = _loc2_;
            if(_loc2_ == null || _loc2_.length == 0)
            {
               _SafeStr_6698.visible = false;
            }
            else
            {
               _SafeStr_6698.caption = _loc2_;
               _SafeStr_6698.visible = true;
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeStr_2622 = "_-w1N"
 * @identifier _SafeStr_6698 = "_-mm"
 * @identifier _SafeStr_7116 = "_-S1y"
 * @identifier _SafeStr_7235 = "_-C2"
 * @identifier _SafeStr_8069 = "_-K2R"
 */
