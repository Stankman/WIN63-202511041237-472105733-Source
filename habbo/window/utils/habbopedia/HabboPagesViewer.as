package com.sulake.habbo.window.utils.habbopedia
{
   import com.sulake.core.assets.AssetLoaderStruct;
   import com.sulake.core.assets.loaders.AssetLoaderEvent;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.HTMLTextController;
   import com.sulake.core.window.components.IScrollbarWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.utils.HabboWebTools;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   import flash.events.Event;
   import flash.net.URLRequest;
   import flash.text.StyleSheet;
   import flash.utils.ByteArray;
   
   public class HabboPagesViewer implements ILinkEventTracker
   {
      
      public static var habbopedia_window_layout:Class = _SafeCls_6289;
      
      public static var habbopedia_edit_layout:Class = _SafeCls_6288;
      
      public static var habbopedia_css:Class = _SafeCls_6287;
      
      public static var styleSheet:StyleSheet = createStyleSheet();
      
      private var _windowManager:HabboWindowManagerComponent;
      
      private var _window:_SafeCls_5986;
      
      public function HabboPagesViewer(param1:HabboWindowManagerComponent)
      {
         super();
         _windowManager = param1;
         _windowManager.context.addLinkEventTracker(this);
         createStyleSheet();
      }
      
      private static function createStyleSheet() : StyleSheet
      {
         var _loc2_:StyleSheet = new StyleSheet();
         var _loc3_:ByteArray = new habbopedia_css() as ByteArray;
         var _loc1_:String = _loc3_.readUTFBytes(_loc3_.length);
         _loc2_.parseCSS(_loc1_);
         return _loc2_;
      }
      
      private function set visible(param1:Boolean) : void
      {
         if(_window == null || Boolean(_window.disposed))
         {
            _window = createWindow(habbopedia_window_layout,windowProcedure);
            (_window.findChildByName("content") as ITextWindow).styleSheet = styleSheet;
            (_window.findChildByName("content") as ITextWindow).addEventListener("WE_CHANGE",onChanged);
         }
         _window.visible = param1;
      }
      
      private function onChanged(param1:_SafeCls_5966) : void
      {
         (_window.findChildByName("scroller") as IScrollbarWindow).scrollV = 0;
      }
      
      private function get visible() : Boolean
      {
         return _window != null && Boolean(_window.visible);
      }
      
      private function createWindow(param1:Class, param2:Function) : _SafeCls_5986
      {
         var _loc3_:ByteArray = new param1() as ByteArray;
         var _loc4_:XML = new XML(_loc3_.readUTFBytes(_loc3_.length));
         var _loc5_:_SafeCls_5986 = _windowManager.buildFromXML(_loc4_) as _SafeCls_5986;
         _loc5_.procedure = param2;
         return _loc5_;
      }
      
      private function windowProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         switch(param2.name)
         {
            case "header_button_close":
               visible = false;
               break;
            case "close":
               _window.visible = false;
         }
      }
      
      private function parseAndSetHtml(param1:String, param2:String) : void
      {
         _window.caption = param2;
         (_window.findChildByName("content") as HTMLTextController).htmlText = param1;
         (_window.findChildByName("content") as ITextWindow).styleSheet = styleSheet;
      }
      
      public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         _windowManager = null;
      }
      
      public function get disposed() : Boolean
      {
         return _windowManager == null;
      }
      
      public function get linkPattern() : String
      {
         return "habbopages/";
      }
      
      public function linkReceived(param1:String) : void
      {
         var _loc2_:Array = param1.split("/");
         if(_loc2_.length < 2)
         {
            return;
         }
         _loc2_.shift();
         var _loc3_:String = _loc2_.join("/");
         openPage(_loc3_);
      }
      
      public function openPage(param1:String) : void
      {
         var _loc4_:AssetLoaderStruct = null;
         var _loc2_:String = _windowManager.getProperty("habbopages.url");
         var _loc5_:String = _loc2_ + param1;
         if(_windowManager.assets.hasAsset(_loc5_))
         {
            _SafeCls_48.log("[HabboPagesViewer] reload page: " + _loc5_);
            _windowManager.assets.removeAsset(_windowManager.assets.getAssetByName(_loc5_));
         }
         var _loc3_:URLRequest = new URLRequest(_loc2_ + param1);
         _loc4_ = _windowManager.assets.loadAssetFromFile(_loc5_,_loc3_,"text/plain");
         _loc4_.addEventListener("AssetLoaderEventComplete",onDownloadComplete);
         _loc4_.addEventListener("AssetLoaderEventError",onDownloadError);
      }
      
      private function onDownloadError(param1:Event = null) : void
      {
         var _loc3_:AssetLoaderEvent = param1 as AssetLoaderEvent;
         var _loc2_:int = 0;
         if(_loc3_ != null)
         {
            _loc2_ = _loc3_.status;
         }
         HabboWebTools.logEventLog("habbopages download error " + _loc2_);
      }
      
      private function onDownloadComplete(param1:Event = null) : void
      {
         var _loc4_:AssetLoaderStruct = param1.target as AssetLoaderStruct;
         if(_loc4_ == null)
         {
            return;
         }
         var _loc2_:RegExp = /\n\r|\n|\r/gm;
         var _loc3_:String = _loc4_.assetLoader.content as String;
         if(_loc3_ != null)
         {
            var _loc6_:Array = _loc3_.split(_loc2_);
            var _loc7_:String = _loc6_.shift();
            var _loc5_:String = null.join("");
            visible = true;
            parseAndSetHtml(null,null);
            _window.activate();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6287 = "habbopedia_css$e7c772a27eef3e6596bde938ba1d8d46-2036711140"
 * @identifier _SafeCls_6288 = "habbopedia_edit_xml$6c886065317a80cfdabe6de3ace7bb55-1067135269"
 * @identifier _SafeCls_6289 = "habbopedia_xml$03d079012f3abc9b30b75f2516561798-2036756704"
 */
