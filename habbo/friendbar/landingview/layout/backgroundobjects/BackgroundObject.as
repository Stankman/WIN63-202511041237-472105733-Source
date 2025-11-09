package com.sulake.habbo.friendbar.landingview.layout.backgroundobjects
{
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import flash.events.EventDispatcher;
   
   public class BackgroundObject implements _SafeCls_47, _SafeCls_75
   {
      
      private var _SafeStr_2485:int;
      
      private var _window:_SafeCls_5959;
      
      private var _SafeStr_2128:EventDispatcher;
      
      private var _SafeStr_7365:IStaticBitmapWrapperWindow;
      
      public function BackgroundObject(param1:int, param2:_SafeCls_5986, param3:EventDispatcher, param4:HabboLandingView, param5:String, param6:Boolean = false)
      {
         super();
         _SafeStr_2485 = param1;
         _window = param2;
         _SafeStr_2128 = param3;
         if(param6)
         {
            _SafeStr_7365 = IStaticBitmapWrapperWindow(param4.getXmlWindow("moving_object"));
         }
         else
         {
            _SafeStr_7365 = IStaticBitmapWrapperWindow(param4.getXmlWindow("moving_object_floating"));
         }
         param2.addChild(_SafeStr_7365);
      }
      
      public function dispose() : void
      {
         _window = null;
         _SafeStr_7365 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _window == null;
      }
      
      public function set sprite(param1:IStaticBitmapWrapperWindow) : void
      {
         _SafeStr_7365 = param1;
      }
      
      public function get sprite() : IStaticBitmapWrapperWindow
      {
         return _SafeStr_7365;
      }
      
      public function get window() : _SafeCls_5959
      {
         return _window;
      }
      
      public function set window(param1:_SafeCls_5959) : void
      {
         _window = param1;
      }
      
      public function get events() : EventDispatcher
      {
         return _SafeStr_2128;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function update(param1:uint) : void
      {
         if(!_SafeStr_7365)
         {
            return;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_2128 = "_-125"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_7365 = "_-L1n"
 */
