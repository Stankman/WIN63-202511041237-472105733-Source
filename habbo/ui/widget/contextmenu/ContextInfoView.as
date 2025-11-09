package com.sulake.habbo.ui.widget.contextmenu
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_6080;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetUserActionMessage;
   import com.sulake.habbo.utils.FixedSizeStack;
   import flash.display.BitmapData;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Timer;
   
   public class ContextInfoView implements _SafeCls_47
   {
      
      protected static const CONTEXT_INFO_DELAY:uint = 3000;
      
      protected static const BUTTON_COLOR_DEFAULT:uint = 4281149991;
      
      protected static const BUTTON_COLOR_HOVER:uint = 4282950861;
      
      protected static const _SafeStr_10978:uint = 4288230144;
      
      protected static const LINK_COLOR_ACTIONS_DEFAULT:uint = 16777215;
      
      protected static const LINK_COLOR_ACTIONS_HOVER:uint = 9552639;
      
      protected static const _SafeStr_10269:uint = 16777215;
      
      protected static const _SafeStr_10909:uint = 5789011;
      
      protected static const ICON_COLOR_ENABLED:uint = 13947341;
      
      protected static const ICON_COLOR_DISABLED:uint = 5789011;
      
      private static const _SafeStr_10820:int = 25;
      
      public static const _SafeStr_10258:int = 3;
      
      protected static var _SafeStr_6927:Boolean = false;
      
      protected var _window:_SafeCls_5986;
      
      protected var _SafeStr_7128:_SafeCls_5986;
      
      protected var _SafeStr_6622:_SafeCls_5986;
      
      private var _forcedPositionUpdate:Boolean;
      
      protected var _SafeStr_6541:_SafeCls_6004;
      
      protected var _SafeStr_6679:Boolean;
      
      protected var _SafeStr_8219:FixedSizeStack = new FixedSizeStack(25);
      
      protected var _SafeStr_8532:int = -1000000;
      
      protected var _disposed:Boolean = false;
      
      private var _forceActivateOnUpdate:Boolean = true;
      
      protected var _SafeStr_7171:Timer;
      
      protected var _SafeStr_9353:int = 3000;
      
      protected var _SafeStr_8612:Boolean;
      
      protected var _SafeStr_8488:Boolean;
      
      protected var _SafeStr_7248:Number;
      
      protected var _fadeTime:int;
      
      protected var _fadeLength:int = 500;
      
      protected var _SafeStr_6705:Boolean;
      
      public function ContextInfoView(param1:_SafeCls_6004)
      {
         super();
         _SafeStr_6541 = param1;
         _SafeStr_6705 = true;
         _SafeStr_8612 = false;
         _SafeStr_8488 = false;
      }
      
      public static function setupContext(param1:ContextInfoView) : void
      {
         param1._SafeStr_8612 = false;
         param1._fadeLength = 500;
         param1._SafeStr_8488 = false;
         param1._SafeStr_7248 = 1;
         param1._SafeStr_6679 = false;
         if(param1._SafeStr_6705)
         {
            if(!param1._SafeStr_7171)
            {
               param1._SafeStr_7171 = new Timer(param1._SafeStr_9353,1);
               param1._SafeStr_7171.addEventListener("timerComplete",param1.onTimerComplete);
            }
            param1._SafeStr_7171.reset();
            param1._SafeStr_7171.start();
         }
         param1.updateWindow();
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get maximumBlend() : Number
      {
         return 1;
      }
      
      public function dispose() : void
      {
         _SafeStr_6541 = null;
         _SafeStr_6622 = null;
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_7128)
         {
            _SafeStr_7128.dispose();
            _SafeStr_7128 = null;
         }
         if(_SafeStr_7171)
         {
            _SafeStr_7171.removeEventListener("timerComplete",onTimerComplete);
            _SafeStr_7171.reset();
            _SafeStr_7171 = null;
         }
         _disposed = true;
      }
      
      private function onTimerComplete(param1:TimerEvent) : void
      {
         _SafeStr_8488 = true;
         _fadeTime = 0;
         hide(true);
      }
      
      protected function addMouseClickListener(param1:_SafeCls_5959, param2:Function) : void
      {
         if(param1 != null)
         {
            param1.addEventListener("WME_CLICK",param2);
         }
      }
      
      protected function updateWindow() : void
      {
      }
      
      protected function clickHandler(param1:WindowMouseEvent) : void
      {
         _SafeStr_6541.messageListener.processWidgetMessage(new RoomWidgetUserActionMessage("RWUAM_START_NAME_CHANGE"));
         _SafeStr_6541.removeView(this,false);
      }
      
      public function setImageAsset(param1:_SafeCls_6139, param2:String, param3:Boolean = false) : void
      {
         var _loc6_:Point = null;
         if(!param1 || !_SafeStr_6541 || !_SafeStr_6541.assets)
         {
            return;
         }
         var _loc5_:BitmapDataAsset = _SafeStr_6541.assets.getAssetByName(param2) as BitmapDataAsset;
         if(!_loc5_)
         {
            return;
         }
         var _loc4_:BitmapData = _loc5_.content as BitmapData;
         if(!_loc4_)
         {
            return;
         }
         if(param1.bitmap)
         {
            param1.bitmap.fillRect(param1.bitmap.rect,0);
         }
         else
         {
            param1.bitmap = new BitmapData(param1.width,param1.height,true,0);
         }
         if(param3)
         {
            _loc6_ = new Point((param1.bitmap.width - _loc4_.width) / 2,(param1.bitmap.height - _loc4_.height) / 2);
         }
         else
         {
            _loc6_ = new Point(0,0);
         }
         param1.bitmap.copyPixels(_loc4_,_loc4_.rect,_loc6_,null,null,true);
         param1.invalidate();
      }
      
      public function show() : void
      {
         if(_SafeStr_6622 != null)
         {
            _SafeStr_6622.visible = true;
            if(!(_SafeStr_6622.parent is _SafeCls_6080))
            {
               _SafeStr_6541.windowManager.getDesktop(0).addChild(_SafeStr_6622);
            }
            if(_forceActivateOnUpdate)
            {
               _SafeStr_6622.activate();
            }
         }
      }
      
      public function hide(param1:Boolean) : void
      {
         if(_SafeStr_6622 != null)
         {
            if(!_SafeStr_8612 && param1 && _SafeStr_7171 != null)
            {
               _SafeStr_8612 = true;
               _SafeStr_7171.start();
            }
            else
            {
               _SafeStr_6622.visible = false;
               _SafeStr_6622.parent = null;
            }
         }
      }
      
      protected function getOffset(param1:Rectangle) : int
      {
         var _loc2_:int = -_SafeStr_6622.height;
         return _loc2_ - 4;
      }
      
      public function update(param1:Rectangle, param2:Point, param3:uint) : void
      {
         if(!param1)
         {
            return;
         }
         if(!_SafeStr_6622)
         {
            updateWindow();
         }
         if(_SafeStr_8488)
         {
            _fadeTime += param3;
            _SafeStr_7248 = (1 - _fadeTime / _fadeLength) * maximumBlend;
         }
         else
         {
            _SafeStr_7248 = maximumBlend;
         }
         if(_SafeStr_7248 <= 0)
         {
            _SafeStr_6541.removeView(this,false);
            return;
         }
         if(!_SafeStr_6679 || _forcedPositionUpdate)
         {
            var _loc4_:int = getOffset(param1);
            var _loc5_:int = param2.y - param1.top;
            _SafeStr_8219.addValue(0);
            var _loc6_:int = _SafeStr_8219.getMax();
            if(_loc6_ < _SafeStr_8532 - 3)
            {
               _loc6_ = _SafeStr_8532 - 3;
            }
            var _loc7_:int = param2.y - 0;
            _SafeStr_8532 = 0;
            _SafeStr_6622.x = param2.x - _SafeStr_6622.width / 2;
            _SafeStr_6622.y = 0 + 0;
            _forcedPositionUpdate = false;
         }
         _SafeStr_6622.blend = _SafeStr_7248;
         show();
      }
      
      protected function onMouseHoverEvent(param1:WindowMouseEvent) : void
      {
         if(param1.type == "WME_OVER")
         {
            _SafeStr_6679 = true;
         }
         else if(param1.type == "WME_OUT")
         {
            if(!param1.window.hitTestGlobalPoint(new Point(param1.stageX,param1.stageY)))
            {
               _SafeStr_6679 = false;
            }
         }
      }
      
      protected function setMinimized(param1:Boolean) : void
      {
         _SafeStr_6927 = param1;
         _forcedPositionUpdate = true;
         updateWindow();
      }
      
      protected function getMinimizedView() : _SafeCls_5986
      {
         var _loc1_:XML = null;
         if(!_SafeStr_7128)
         {
            _loc1_ = XmlAsset(_SafeStr_6541.assets.getAssetByName("minimized_menu")).content as XML;
            _SafeStr_7128 = _SafeStr_6541.windowManager.buildFromXML(_loc1_,0) as _SafeCls_5986;
            _SafeStr_7128.findChildByName("minimize").addEventListener("WME_CLICK",onMaximize);
            _SafeStr_7128.findChildByName("minimize").addEventListener("WME_OVER",onMinimizeHover);
            _SafeStr_7128.findChildByName("minimize").addEventListener("WME_OUT",onMinimizeHover);
            _SafeStr_7128.addEventListener("WME_OVER",onMouseHoverEvent);
            _SafeStr_7128.addEventListener("WME_OUT",onMouseHoverEvent);
         }
         return _SafeStr_7128;
      }
      
      private function onMaximize(param1:WindowMouseEvent) : void
      {
         setMinimized(false);
      }
      
      protected function set activeView(param1:_SafeCls_5986) : void
      {
         if(!param1)
         {
            return;
         }
         if(_SafeStr_6622)
         {
            _SafeStr_6622.parent = null;
         }
         _SafeStr_6622 = param1;
      }
      
      protected function onMinimize(param1:WindowMouseEvent) : void
      {
         setMinimized(true);
      }
      
      protected function onMinimizeHover(param1:WindowMouseEvent) : void
      {
         var _loc3_:_SafeCls_5959 = null;
         var _loc2_:_SafeCls_5986 = param1.window as _SafeCls_5986;
         if(_loc2_)
         {
            _loc3_ = _loc2_.findChildByName("icon");
            if(_loc3_)
            {
               if(param1.type == "WME_OVER")
               {
                  _loc3_.color = 4282950861;
               }
               else
               {
                  _loc3_.color = 16777215;
               }
            }
         }
      }
      
      public function set forceActivateOnUpdate(param1:Boolean) : void
      {
         _forceActivateOnUpdate = param1;
      }
      
      public function get window() : _SafeCls_5986
      {
         return _window;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6004 = "_-xS"
 * @identifier _SafeCls_6080 = "_-jE"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_6622 = "_-N1p"
 * @identifier _SafeStr_6679 = "_-f16"
 * @identifier _SafeStr_6705 = "_-u15"
 * @identifier _SafeStr_6927 = "_-v1S"
 * @identifier _SafeStr_7128 = "_-g1A"
 * @identifier _SafeStr_7171 = "_-C1f"
 * @identifier _SafeStr_7248 = "_-g8"
 * @identifier _SafeStr_8219 = "_-Ge"
 * @identifier _SafeStr_8488 = "_-As"
 * @identifier _SafeStr_8532 = "_-b2"
 * @identifier _SafeStr_8612 = "_-u1X"
 * @identifier _SafeStr_9353 = "_-G"
 * @identifier _SafeStr_10258 = "_-E1z"
 * @identifier _SafeStr_10269 = "_-V10"
 * @identifier _SafeStr_10820 = "_-V9"
 * @identifier _SafeStr_10909 = "_-Jy"
 * @identifier _SafeStr_10978 = "_-219"
 */
