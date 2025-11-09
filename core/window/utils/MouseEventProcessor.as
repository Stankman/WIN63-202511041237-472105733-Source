package com.sulake.core.window.utils
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window.IInputEventTracker;
   import com.sulake.core.window.WindowController;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.IInteractiveWindow;
   import com.sulake.core.window.components.RegionController;
   import com.sulake.core.window.components._SafeCls_6080;
   import com.sulake.core.window.enum.*;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.graphics._SafeCls_5970;
   import flash.display.BitmapData;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   
   public class MouseEventProcessor implements IEventProcessor, _SafeCls_47
   {
      
      protected static var _SafeStr_7182:Array;
      
      protected static var _SafeStr_7043:Array;
      
      protected static var GLOBAL_POINT:Point = new Point();
      
      protected var _SafeStr_7578:Point;
      
      protected var _SafeStr_6695:WindowController;
      
      protected var _SafeStr_6850:WindowController;
      
      protected var _SafeStr_7338:WindowController;
      
      protected var _SafeStr_6654:WindowController;
      
      protected var _SafeStr_6770:_SafeCls_5970;
      
      protected var _SafeStr_6667:_SafeCls_6080;
      
      protected var _eventTrackers:Vector.<IInputEventTracker>;
      
      private var _disposed:Boolean = false;
      
      public function MouseEventProcessor()
      {
         super();
         _SafeStr_7578 = new Point();
         if(_SafeStr_7182 == null)
         {
            _SafeStr_7182 = [];
            _SafeStr_7182[0] = 2;
            _SafeStr_7182[1] = 0;
            _SafeStr_7182[2] = 2;
            _SafeStr_7182[3] = 2;
            _SafeStr_7182[4] = 2;
            _SafeStr_7182[5] = 0;
            _SafeStr_7182[6] = 2;
         }
         if(_SafeStr_7043 == null)
         {
            _SafeStr_7043 = [];
            _SafeStr_7043[0] = 1;
            _SafeStr_7043[1] = 2;
            _SafeStr_7043[2] = 4;
            _SafeStr_7043[3] = 64;
            _SafeStr_7043[4] = 8;
            _SafeStr_7043[5] = 16;
            _SafeStr_7043[6] = 32;
         }
      }
      
      public static function setMouseCursorByState(param1:uint, param2:uint) : void
      {
         var _loc3_:int = int(_SafeStr_7043.indexOf(param1));
         if(_loc3_ > -1)
         {
            _SafeStr_7182[_loc3_] = param2;
         }
      }
      
      public static function getMouseCursorByState(param1:uint) : uint
      {
         var _loc2_:uint = _SafeStr_7043.length;
         while(_loc2_-- > 0)
         {
            if((param1 & _SafeStr_7043[_loc2_]) > 0)
            {
               return _SafeStr_7182[_loc2_];
            }
         }
         return 0;
      }
      
      protected static function convertMouseEventType(param1:MouseEvent, param2:_SafeCls_5959, param3:_SafeCls_5959, param4:String = null) : WindowMouseEvent
      {
         var _loc6_:String = null;
         var _loc8_:Point = new Point(param1.stageX,param1.stageY);
         param2.convertPointFromGlobalToLocalSpace(_loc8_);
         var _loc5_:String;
         switch(_loc5_ = param4 == null ? param1.type : param4)
         {
            case "mouseMove":
               _loc6_ = "WME_MOVE";
               break;
            case "mouseOver":
               _loc6_ = "WME_OVER";
               break;
            case "mouseOut":
               _loc6_ = "WME_OUT";
               break;
            case "rollOut":
               _loc6_ = "WME_ROLL_OUT";
               break;
            case "rollOver":
               _loc6_ = "WME_ROLL_OVER";
               break;
            case "click":
               _loc6_ = "WME_CLICK";
               break;
            case "doubleClick":
               _loc6_ = "WME_DOUBLE_CLICK";
               break;
            case "mouseDown":
               _loc6_ = "WME_DOWN";
               break;
            case "mouseUp":
               var _loc7_:Boolean = _loc8_.x > -1 && _loc8_.y > -1 && _loc8_.x < param2.width && _loc8_.y < param2.height;
               _loc6_ = _loc7_ ? "WME_UP" : "WME_UP_OUTSIDE";
               break;
            case "mouseWheel":
               _loc6_ = "WME_WHEEL";
               break;
            default:
               _loc6_ = "";
         }
         return WindowMouseEvent.allocate(_loc6_,param2,param3,_loc8_.x,_loc8_.y,param1.stageX,param1.stageY,param1.altKey,param1.ctrlKey,param1.shiftKey,param1.buttonDown,param1.delta);
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            _disposed = true;
         }
      }
      
      public function process(param1:EventProcessorState, param2:IEventQueue) : void
      {
         if(param2.length == 0)
         {
            return;
         }
         _SafeStr_6667 = param1.desktop;
         _SafeStr_6654 = param1._SafeStr_8752 as WindowController;
         _SafeStr_6695 = param1.lastClickTarget as WindowController;
         _SafeStr_6850 = param1.lastMouseDownTarget as WindowController;
         _SafeStr_7338 = param1._SafeStr_9685 as WindowController;
         _SafeStr_6770 = param1.renderer;
         _eventTrackers = param1.eventTrackers;
         param2.begin();
         _SafeStr_7578.x = -1;
         _SafeStr_7578.y = -1;
         var _loc12_:int = 0;
         while(true)
         {
            var _loc10_:MouseEvent = param2.next() as MouseEvent;
            if(_loc10_ == null)
            {
               break;
            }
            if(null.stageX != _SafeStr_7578.x || null.stageY != _SafeStr_7578.y)
            {
               _SafeStr_7578.x = null.stageX;
               _SafeStr_7578.y = null.stageY;
               var _loc4_:Array = [];
               _SafeStr_6667.groupParameterFilteredChildrenUnderPoint(_SafeStr_7578,null,1);
            }
            var _loc7_:int = 0;
            if(_loc7_ == 0)
            {
               switch(null.type)
               {
                  case "mouseMove":
                     if(_SafeStr_6654 != _SafeStr_6667 && !_SafeStr_6654.disposed)
                     {
                        _SafeStr_6654.getGlobalPosition(GLOBAL_POINT);
                        var _loc8_:_SafeCls_5966 = WindowMouseEvent.allocate("WME_OUT",_SafeStr_6654,null,null.stageX - GLOBAL_POINT.x,null.stageY - GLOBAL_POINT.y,null.stageX,null.stageY,null.altKey,null.ctrlKey,null.shiftKey,null.buttonDown,null.delta);
                        _SafeStr_6654.update(_SafeStr_6654,null);
                        _SafeStr_6654 = WindowController(_SafeStr_6667);
                        null.recycle();
                     }
                     break;
                  case "mouseDown":
                     var _loc9_:_SafeCls_5959 = _SafeStr_6667.getActiveWindow();
                     if(_loc9_)
                     {
                        null.deactivate();
                     }
               }
            }
            if(null.type == "mouseUp" && _SafeStr_6850 != null && null.indexOf(_SafeStr_6850) == -1)
            {
               _loc4_ = [];
               null.push(_SafeStr_6850);
               _loc7_++;
            }
            var _loc11_:WindowController;
            do
            {
               _loc7_--;
            }
            while(_loc11_ = passMouseEvent(WindowController(null[0]),null), !(_loc11_ != null && Boolean(null.visible)));
            
            if(null.type == "mouseMove")
            {
               if(null != _SafeStr_6654)
               {
                  if(!_SafeStr_6654.disposed)
                  {
                     _SafeStr_6654.getGlobalPosition(GLOBAL_POINT);
                     _loc8_ = WindowMouseEvent.allocate("WME_OUT",_SafeStr_6654,null,null.stageX - GLOBAL_POINT.x,null.stageY - GLOBAL_POINT.y,null.stageX,null.stageY,null.altKey,null.ctrlKey,null.shiftKey,null.buttonDown,null.delta);
                     _SafeStr_6654.update(_SafeStr_6654,null);
                     null.recycle();
                  }
                  if(!null.disposed)
                  {
                     null.getGlobalPosition(GLOBAL_POINT);
                     _loc8_ = WindowMouseEvent.allocate("WME_OVER",null,null,null.stageX - GLOBAL_POINT.x,null.stageY - GLOBAL_POINT.y,null.stageX,null.stageY,null.altKey,null.ctrlKey,null.shiftKey,null.buttonDown,null.delta);
                     null.update(null,null);
                     null.recycle();
                  }
                  if(!null.disposed)
                  {
                     _SafeStr_6654 = null;
                  }
               }
            }
            if(null.type == "mouseDown")
            {
               if(_SafeStr_7338 != null && !_SafeStr_7338.disposed && null != _SafeStr_7338)
               {
                  var _loc5_:WindowMouseEvent = WindowMouseEvent.allocate("WME_CLICK_AWAY",_SafeStr_7338,null,NaN,NaN,null.stageX,null.stageY,null.altKey,null.ctrlKey,null.shiftKey,null.buttonDown,null.delta);
                  _SafeStr_7338.update(_SafeStr_7338,null);
                  null.recycle();
               }
               _SafeStr_7338 = null;
            }
            var _loc3_:_SafeCls_5959 = null.parent;
            if(_SafeStr_6654 is IInteractiveWindow)
            {
               try
               {
                  var _loc6_:IInteractiveWindow = IInteractiveWindow(_SafeStr_6654);
                  if(_loc6_.interactiveCursorDisabled)
                  {
                     _loc12_ = 0;
                  }
                  else
                  {
                     _loc12_ = int(null.getMouseCursorByState(_SafeStr_6654.state));
                     if(_loc12_ == 0)
                     {
                        _loc12_ = int(getMouseCursorByState(_SafeStr_6654.state));
                     }
                  }
               }
               catch(e:Error)
               {
                  _loc12_ = 0;
               }
            }
            if(null != _SafeStr_6667)
            {
               null.stopPropagation();
               param2.remove();
            }
         }
         param2.end();
         MouseCursorControl.type = _loc12_;
         param1.desktop = _SafeStr_6667;
         param1._SafeStr_8752 = _SafeStr_6654;
         param1.lastClickTarget = _SafeStr_6695;
         param1.lastMouseDownTarget = _SafeStr_6850;
         param1._SafeStr_9685 = _SafeStr_7338;
         param1.renderer = _SafeStr_6770;
         param1.eventTrackers = _eventTrackers;
      }
      
      private function passMouseEvent(param1:WindowController, param2:MouseEvent, param3:Boolean = false) : WindowController
      {
         var _loc9_:BitmapData = null;
         var _loc6_:WindowMouseEvent = null;
         if(param1.disposed)
         {
            return null;
         }
         if(param1.testStateFlag(32) && param2.type == "mouseMove" && param1 is RegionController)
         {
            return param1;
         }
         if(param1.testStateFlag(32))
         {
            return null;
         }
         var _loc12_:Point = new Point(param2.stageX,param2.stageY);
         param1.convertPointFromGlobalToLocalSpace(_loc12_);
         if(param2.type == "mouseUp")
         {
            if(_SafeStr_6850 == null)
            {
               _SafeStr_6695 = null;
               return null;
            }
            if(param1 != _SafeStr_6850)
            {
               if(_SafeStr_6850 && !_SafeStr_6850.disposed)
               {
                  _SafeStr_6850.update(_SafeStr_6850,convertMouseEventType(new MouseEvent("mouseUp",false,true,param2.localX,param2.localY,null,param2.ctrlKey,param2.altKey,param2.shiftKey,param2.buttonDown,param2.delta),_SafeStr_6850,param1));
                  _SafeStr_6695 = null;
                  if(param1.disposed)
                  {
                     return null;
                  }
               }
            }
            else
            {
               var _loc7_:* = !param1.hitTestLocalPoint(_loc12_);
            }
            _SafeStr_6850 = null;
         }
         if(param1.ignoreMouseEvents)
         {
            return null;
         }
         _loc9_ = _SafeStr_6770.getDrawBufferForRenderable(param1);
         if(!param1.validateLocalPointIntersection(_loc12_,_loc9_))
         {
            return null;
         }
         if(param1.testParamFlag(3))
         {
            if(param1.parent != null)
            {
               return passMouseEvent(WindowController(param1.parent),param2);
            }
         }
         if(!param3)
         {
            switch(param2.type)
            {
               case "mouseDown":
                  _SafeStr_6695 = param1;
                  _SafeStr_6850 = param1;
                  break;
               case "click":
                  if(_SafeStr_6695 != param1)
                  {
                     _SafeStr_6695 = null;
                     return null;
                  }
                  _SafeStr_6695 = null;
                  break;
               case "doubleClick":
                  if(_SafeStr_6695 != param1)
                  {
                     _SafeStr_6695 = null;
                     return null;
                  }
                  _SafeStr_6695 = null;
            }
         }
         var _loc11_:Array = [];
         if(param2.type == "doubleClick")
         {
            _loc11_.push("click");
         }
         _loc11_.push(param2.type);
         var _loc4_:Boolean = false;
         for each(var _loc10_ in _loc11_)
         {
            _loc6_ = convertMouseEventType(param2,param1,null,_loc10_);
            if(param1.update(param1,_loc6_))
            {
               _loc4_ = true;
            }
            for each(var _loc8_ in _eventTrackers)
            {
               _loc8_.eventReceived(_loc6_,param1);
            }
            _loc6_.recycle();
         }
         if(!_loc4_ && !param3)
         {
            if(param1.parent)
            {
               return passMouseEvent(WindowController(param1.parent),param2);
            }
         }
         return param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5970 = "_-41D"
 * @identifier _SafeCls_6080 = "_-jE"
 * @identifier _SafeStr_6654 = "_-yY"
 * @identifier _SafeStr_6667 = "_-K2a"
 * @identifier _SafeStr_6695 = "_-F1B"
 * @identifier _SafeStr_6770 = "_-z1U"
 * @identifier _SafeStr_6850 = "_-X1f"
 * @identifier _SafeStr_7043 = "_-Bt"
 * @identifier _SafeStr_7182 = "_-V17"
 * @identifier _SafeStr_7338 = "_-Wj"
 * @identifier _SafeStr_7578 = "_-UX"
 * @identifier _SafeStr_8752 = "_-M2N"
 * @identifier _SafeStr_9685 = "_-g1p"
 */
