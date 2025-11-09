package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class ButtonPreset extends WiredUIPreset
   {
      
      public static const MODE_SCALE:int = 0;
      
      public static const MODE_STRETCH:int = 1;
      
      private var _container:_SafeCls_5973;
      
      private var _SafeStr_3705:int;
      
      private var _SafeStr_8376:Function;
      
      public function ButtonPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:String, param5:Function, param6:int = 0)
      {
         super(param1,param2,param3);
         _SafeStr_8376 = param5;
         _container = param3.createButton();
         _container.caption = param4;
         _SafeStr_3705 = param6;
         _container.addEventListener("WME_CLICK",buttonClicked);
      }
      
      private function buttonClicked(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_8376 != null)
         {
            _SafeStr_8376();
         }
      }
      
      override public function get window() : _SafeCls_5959
      {
         return _container;
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         if(_SafeStr_3705 == 0)
         {
            _container.limits.minWidth = param1;
            _container.limits.maxWidth = param1;
            _container.width = param1;
         }
      }
      
      override public function hasStaticWidth() : Boolean
      {
         return _SafeStr_3705 == 1;
      }
      
      override public function get staticWidth() : int
      {
         if(_SafeStr_3705 == 1)
         {
            return _container.width;
         }
         return -1;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         super.dispose();
         _container.dispose();
         _container = null;
         _SafeStr_8376 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeStr_3705 = "_-T2"
 * @identifier _SafeStr_8376 = "_-81b"
 */
