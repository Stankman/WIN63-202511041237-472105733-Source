package com.sulake.habbo.utils
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components._SafeCls_6080;
   import flash.geom.Rectangle;
   
   public class WindowToggle implements _SafeCls_47
   {
      
      public static const RESULT_SHOW:int = 0;
      
      public static const RESULT_ACTIVATE:int = 1;
      
      public static const RESULT_HIDE:int = 2;
      
      private var _window:_SafeCls_5959;
      
      private var _SafeStr_6547:_SafeCls_6080;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_8518:Function;
      
      private var _hideFunction:Function;
      
      public function WindowToggle(param1:_SafeCls_5959, param2:_SafeCls_6080, param3:Function = null, param4:Function = null)
      {
         super();
         _window = param1;
         _SafeStr_6547 = param2;
         _SafeStr_8518 = param3;
         _hideFunction = param4;
      }
      
      public static function isHiddenByOtherWindows(param1:_SafeCls_5959) : Boolean
      {
         var _loc8_:_SafeCls_5959 = null;
         var _loc7_:int = 0;
         var _loc3_:_SafeCls_6080 = param1.desktop;
         var _loc5_:int = int(_loc3_.numChildren);
         var _loc6_:int = int(_loc3_.getChildIndex(param1));
         if(_loc6_ < 0)
         {
            throw new Error("Window must be contained by the desktop!");
         }
         var _loc2_:Rectangle = new Rectangle();
         param1.getGlobalRectangle(_loc2_);
         var _loc4_:Rectangle = new Rectangle();
         _loc7_ = _loc6_ + 1;
         while(_loc7_ < _loc5_)
         {
            _loc8_ = _loc3_.getChildAt(_loc7_);
            if(_loc8_.visible)
            {
               _loc8_.getGlobalRectangle(_loc4_);
               if(_loc2_.intersects(_loc4_))
               {
                  return true;
               }
            }
            _loc7_++;
         }
         return false;
      }
      
      public function get window() : _SafeCls_5959
      {
         return _window;
      }
      
      public function get visible() : Boolean
      {
         return _window && _window.visible && _window.parent;
      }
      
      public function get active() : Boolean
      {
         return visible && _window.getStateFlag(1);
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_window)
            {
               _window.dispose();
               _window = null;
            }
            _SafeStr_6547 = null;
            _disposed = true;
            _SafeStr_8518 = null;
            _hideFunction = null;
         }
      }
      
      public function show() : void
      {
         if(!_window.disposed)
         {
            if(_window.parent != _SafeStr_6547)
            {
               _SafeStr_6547.addChild(_window);
            }
            if(!_window.visible)
            {
               _window.visible = true;
            }
            _window.activate();
         }
      }
      
      public function hide() : void
      {
         if(!_window.disposed)
         {
            if(_window.parent == _SafeStr_6547)
            {
               _SafeStr_6547.removeChild(_window);
            }
            if(_window.visible)
            {
               _window.visible = false;
            }
            _window.deactivate();
         }
      }
      
      public function toggle() : void
      {
         if(visible)
         {
            if(active)
            {
               _hideFunction == null ? hide() : _hideFunction.call();
            }
            else if(isHiddenByOtherWindows(_window))
            {
               _window.activate();
            }
            else
            {
               _hideFunction == null ? hide() : _hideFunction.call();
            }
         }
         else
         {
            _SafeStr_8518 == null ? show() : _SafeStr_8518.call();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_6080 = "_-jE"
 * @identifier _SafeStr_6547 = "_-W1z"
 * @identifier _SafeStr_8518 = "_-X1r"
 */
