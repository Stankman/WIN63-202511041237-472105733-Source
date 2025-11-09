package com.sulake.habbo.ui.widget
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime.events.EventDispatcherWrapper;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.ui.IRoomDesktop;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.events.IEventDispatcher;
   
   public class RoomWidgetBase implements IRoomWidget
   {
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_2128:EventDispatcherWrapper;
      
      private var _SafeStr_2200:IRoomWidgetMessageListener;
      
      private var _windowManager:_SafeCls_4295;
      
      protected var _assets:_SafeCls_55;
      
      protected var _SafeStr_2157:_SafeCls_52;
      
      protected var _SafeStr_6562:IRoomWidgetHandler;
      
      private var _SafeStr_8714:Boolean;
      
      private var _SafeStr_9215:String;
      
      public function RoomWidgetBase(param1:IRoomWidgetHandler, param2:_SafeCls_4295, param3:_SafeCls_55 = null, param4:_SafeCls_52 = null)
      {
         super();
         _SafeStr_6562 = param1;
         _windowManager = param2;
         _assets = param3;
         _SafeStr_2157 = param4;
      }
      
      public function get state() : int
      {
         return 0;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function initialize(param1:int = 0) : void
      {
      }
      
      public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         _SafeStr_2200 = null;
         _windowManager = null;
         if(_SafeStr_2128 != null && !_SafeStr_2128.disposed)
         {
            unregisterUpdateEvents(_SafeStr_2128);
         }
         if(_SafeStr_6562)
         {
            _SafeStr_6562.dispose();
            _SafeStr_6562 = null;
         }
         _SafeStr_2128 = null;
         _assets = null;
         _SafeStr_2157 = null;
         _SafeStr_8714 = false;
         _disposed = true;
      }
      
      public function set messageListener(param1:IRoomWidgetMessageListener) : void
      {
         _SafeStr_2200 = param1;
      }
      
      public function get messageListener() : IRoomWidgetMessageListener
      {
         return _SafeStr_2200;
      }
      
      public function get windowManager() : _SafeCls_4295
      {
         return _windowManager;
      }
      
      public function get assets() : _SafeCls_55
      {
         return _assets;
      }
      
      public function get localizations() : _SafeCls_52
      {
         return _SafeStr_2157;
      }
      
      public function registerUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 is EventDispatcherWrapper)
         {
            _SafeStr_2128 = param1 as EventDispatcherWrapper;
         }
      }
      
      public function unregisterUpdateEvents(param1:IEventDispatcher) : void
      {
      }
      
      public function get mainWindow() : _SafeCls_5959
      {
         return null;
      }
      
      public function get widgetHandler() : IRoomWidgetHandler
      {
         return _SafeStr_6562;
      }
      
      public function release() : void
      {
         _SafeStr_6562.container = null;
         _SafeStr_2200 = null;
         if(_SafeStr_2128 != null)
         {
            unregisterUpdateEvents(_SafeStr_2128);
            _SafeStr_2128 = null;
         }
      }
      
      public function reuse(param1:IRoomDesktop) : void
      {
      }
      
      public function set reusable(param1:Boolean) : void
      {
         _SafeStr_8714 = param1;
      }
      
      public function get reusable() : Boolean
      {
         return _SafeStr_8714;
      }
      
      public function set widgetType(param1:String) : void
      {
         _SafeStr_9215 = param1;
      }
      
      public function get widgetType() : String
      {
         return _SafeStr_9215;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeStr_2128 = "_-125"
 * @identifier _SafeStr_2157 = "_-01s"
 * @identifier _SafeStr_2200 = "_-E2O"
 * @identifier _SafeStr_6562 = "_-61m"
 * @identifier _SafeStr_8714 = "_-ow"
 * @identifier _SafeStr_9215 = "_-31Y"
 */
