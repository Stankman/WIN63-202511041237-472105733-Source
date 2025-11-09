package com.sulake.habbo.catalog.special_items_display.view
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.catalog.special_items_display.SpecialItemsView;
   
   public class SpecialItemPageButtonView implements _SafeCls_47
   {
      
      private var _SafeStr_6543:SpecialItemsView;
      
      private var _window:IRegionWindow;
      
      private var _index:int;
      
      private var _SafeStr_8364:Boolean;
      
      private var _disposed:* = false;
      
      public function SpecialItemPageButtonView(param1:SpecialItemsView, param2:int)
      {
         super();
         _index = param2;
         _SafeStr_6543 = param1;
         _window = param1.pageTemplate.clone() as IRegionWindow;
         _window.addEventListener("WME_CLICK",onClick);
         selected = false;
      }
      
      private function onClick(param1:WindowMouseEvent) : void
      {
         _SafeStr_6543.navigateTo(_index);
      }
      
      public function set selected(param1:Boolean) : void
      {
         _SafeStr_8364 = param1;
         pageImage.assetUri = "progress_disk_etched_" + (_SafeStr_8364 ? "on" : "off");
      }
      
      public function get window() : IRegionWindow
      {
         return _window;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _window.dispose();
         _window = null;
         _SafeStr_6543 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function get pageImage() : IStaticBitmapWrapperWindow
      {
         return _window.findChildByName("page_image") as IStaticBitmapWrapperWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_8364 = "_-K1P"
 */
