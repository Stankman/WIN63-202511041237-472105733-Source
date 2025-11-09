package com.sulake.habbo.ui.widget.roomtools
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.ui.handler.RoomToolsWidgetHandler;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class RoomToolsCtrlBase
   {
      
      protected static const DISTANCE_FROM_BOTTOM:int = 55;
      
      protected static const TOOLBAR_X:int = -5;
      
      protected static const _SafeStr_10705:int = 100;
      
      protected var _window:_SafeCls_5986;
      
      protected var _SafeStr_6541:RoomToolsWidget;
      
      protected var _windowManager:_SafeCls_4295;
      
      protected var _assets:_SafeCls_55;
      
      protected var _SafeStr_6696:Boolean = true;
      
      protected var _SafeStr_7066:Timer;
      
      protected var _SafeStr_8246:Boolean;
      
      protected var _SafeStr_9603:int;
      
      public function RoomToolsCtrlBase(param1:RoomToolsWidget, param2:_SafeCls_4295, param3:_SafeCls_55)
      {
         super();
         _SafeStr_6541 = param1;
         _windowManager = param2;
         _assets = param3;
         _SafeStr_9603 = handler.container.config.getInteger("room.enter.info.collapse.delay",5000);
      }
      
      public function dispose() : void
      {
         if(_window)
         {
            _window.procedure = null;
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_7066)
         {
            _SafeStr_7066.reset();
            _SafeStr_7066 = null;
            _SafeStr_8246 = false;
         }
         _SafeStr_6541 = null;
      }
      
      public function setElementVisible(param1:String, param2:Boolean) : void
      {
         if(!_window || !_window.findChildByName(param1))
         {
            return;
         }
         _window.findChildByName(param1).visible = param2;
      }
      
      protected function collapseAfterDelay() : void
      {
         clearCollapseTimer();
         _SafeStr_7066 = new Timer(_SafeStr_9603,1);
         _SafeStr_7066.addEventListener("timer",collapseTimerEventHandler);
         _SafeStr_7066.start();
      }
      
      protected function collapseIfPending() : void
      {
         if(_SafeStr_8246)
         {
            collapseAfterDelay();
         }
      }
      
      protected function clearCollapseTimer() : void
      {
         if(_SafeStr_7066 != null)
         {
            _SafeStr_7066.reset();
            _SafeStr_7066 = null;
         }
         _SafeStr_8246 = false;
      }
      
      private function collapseTimerEventHandler(param1:TimerEvent) : void
      {
         clearCollapseTimer();
         setCollapsed(true);
      }
      
      protected function cancelWindowCollapse() : void
      {
         if(_SafeStr_7066 != null)
         {
            clearCollapseTimer();
            _SafeStr_8246 = true;
         }
      }
      
      public function setCollapsed(param1:Boolean) : void
      {
      }
      
      public function get isCollapsed() : Boolean
      {
         return _SafeStr_6696;
      }
      
      public function get window() : _SafeCls_5986
      {
         return _window;
      }
      
      public function get handler() : RoomToolsWidgetHandler
      {
         return _SafeStr_6541 ? _SafeStr_6541.handler : null;
      }
      
      public function set visible(param1:Boolean) : *
      {
         _window.visible = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_6696 = "_-M2P"
 * @identifier _SafeStr_7066 = "_-t1X"
 * @identifier _SafeStr_8246 = "_-B2r"
 * @identifier _SafeStr_9603 = "_-E2j"
 * @identifier _SafeStr_10705 = "_-t1k"
 */
