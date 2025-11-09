package com.sulake.habbo.toolbar
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.events._SafeCls_5966;
   import flash.geom.Point;
   
   public class BottomBackgroundBorder implements _SafeCls_47
   {
      
      private var _window:_SafeCls_5986;
      
      private var _disposed:Boolean = false;
      
      public function BottomBackgroundBorder(param1:HabboToolbar)
      {
         super();
         _window = param1.windowManager.buildFromXML(param1.assets.getAssetByName("bottom_background_border_xml").content as XML) as _SafeCls_5986;
         _window.procedure = onWindowEvent;
         updatePosition();
      }
      
      public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
      }
      
      private function onWindowEvent(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WE_PARENT_RESIZED")
         {
            updatePosition();
         }
      }
      
      private function updatePosition() : void
      {
         _window.position = new Point(-10,_window.desktop.height - (_window.height - 3));
         _window.width = _window.desktop.width + 20;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 */
