package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.catalog.viewer._SafeCls_6075;
   import flash.display.BitmapData;
   import flash.events.IEventDispatcher;
   
   public class CatalogWidget implements _SafeCls_6184
   {
      
      protected var _window:_SafeCls_5986;
      
      protected var _SafeStr_2128:IEventDispatcher;
      
      private var _SafeStr_2607:_SafeCls_6075;
      
      private var _SafeStr_2472:Boolean;
      
      protected var _isEmbedded:Boolean = false;
      
      public function CatalogWidget(param1:_SafeCls_5986)
      {
         super();
         _window = param1;
         _isEmbedded = param1.tags.indexOf("EMBEDDED") > -1;
      }
      
      public function set page(param1:_SafeCls_6075) : void
      {
         _SafeStr_2607 = param1;
      }
      
      public function set events(param1:IEventDispatcher) : void
      {
         _SafeStr_2128 = param1;
      }
      
      public function get window() : _SafeCls_5986
      {
         return _window;
      }
      
      public function get events() : IEventDispatcher
      {
         return _SafeStr_2128;
      }
      
      public function get page() : _SafeCls_6075
      {
         return _SafeStr_2607;
      }
      
      public function dispose() : void
      {
         _SafeStr_2128 = null;
         _SafeStr_2607 = null;
         _window = null;
         _SafeStr_2472 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      public function init() : Boolean
      {
         return true;
      }
      
      public function closed() : void
      {
      }
      
      protected function getAssetXML(param1:String) : XML
      {
         if(!page || !page.viewer || !page.viewer.catalog || !page.viewer.catalog.assets)
         {
            return null;
         }
         var _loc2_:XmlAsset = page.viewer.catalog.assets.getAssetByName(param1) as XmlAsset;
         if(_loc2_ == null)
         {
            return null;
         }
         return _loc2_.content as XML;
      }
      
      protected function attachWidgetView(param1:String) : void
      {
         if(_isEmbedded)
         {
            return;
         }
         var _loc2_:XML = getAssetXML(param1);
         if(_loc2_ == null)
         {
            return;
         }
         window.removeChildAt(0);
         if(!window || !page || !page.viewer || !page.viewer.catalog)
         {
            return;
         }
         window.addChild(page.viewer.catalog.windowManager.buildFromXML(_loc2_));
      }
      
      protected function getAssetBitmapData(param1:String) : BitmapData
      {
         var _loc2_:BitmapDataAsset = page.viewer.catalog.assets.getAssetByName(param1) as BitmapDataAsset;
         if(_loc2_ == null)
         {
            return null;
         }
         return _loc2_.content as BitmapData;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6075 = "_-K1x"
 * @identifier _SafeCls_6184 = "_-HU"
 * @identifier _SafeStr_2128 = "_-125"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_2607 = "_-W8"
 */
