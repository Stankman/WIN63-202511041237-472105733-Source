package com.sulake.habbo.ui.widget.camera
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Loader;
   import flash.events.Event;
   import flash.net.URLRequest;
   import flash.utils.Dictionary;
   
   public class CameraFxPreloader
   {
      
      private static var ASSETS:Dictionary;
      
      private static var instance:CameraFxPreloader;
      
      private static var _urls:Array;
      
      private static var _SafeStr_2303:String;
      
      private var _SafeStr_2129:Loader;
      
      private var _SafeStr_9875:Boolean = false;
      
      public function CameraFxPreloader()
      {
         super();
         _SafeStr_2129 = new Loader();
         _SafeStr_2129.contentLoaderInfo.addEventListener("complete",assetLoaded);
         _SafeStr_2129.contentLoaderInfo.addEventListener("ioError",loadFailed);
         loadNextImage();
      }
      
      public static function init(param1:String, param2:Array) : void
      {
         if(!instance)
         {
            ASSETS = new Dictionary();
            _SafeStr_2303 = param1;
            _urls = param2;
            instance = new CameraFxPreloader();
         }
      }
      
      public static function preloadFinished() : Boolean
      {
         return instance != null ? instance._SafeStr_9875 : false;
      }
      
      public static function getImage(param1:String) : BitmapData
      {
         return ASSETS != null ? ASSETS[param1] : null;
      }
      
      private function loadNextImage() : void
      {
         var _loc1_:String = null;
         if(_urls.length > 0)
         {
            _loc1_ = _SafeStr_2303 + "Habbo-Stories/" + _urls[0] + ".png";
            _SafeStr_2129.load(new URLRequest(_loc1_));
         }
         else
         {
            _SafeStr_9875 = true;
         }
      }
      
      private function assetLoaded(param1:Event) : void
      {
         ASSETS[_urls.shift()] = Bitmap(_SafeStr_2129.content).bitmapData.clone();
         loadNextImage();
      }
      
      private function loadFailed(param1:Event) : void
      {
         _SafeCls_48.log("Camera Fx preloading failed for " + _SafeStr_2129.contentLoaderInfo.loaderURL);
         _urls.shift();
         loadNextImage();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeStr_2129 = "_-m1Q"
 * @identifier _SafeStr_2303 = "_-D2F"
 * @identifier _SafeStr_9875 = "_-Cm"
 */
