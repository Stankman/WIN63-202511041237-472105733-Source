package com.sulake.core.assets.loaders
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Loader;
   import flash.display.PNGEncoderOptions;
   import flash.events.Event;
   import flash.net.URLRequest;
   import flash.system.LoaderContext;
   import flash.utils.ByteArray;
   
   public class BitmapFileLoader extends _SafeCls_71 implements _SafeCls_70
   {
      
      protected var _SafeStr_2217:String;
      
      protected var _SafeStr_2391:String;
      
      protected var _SafeStr_2129:Loader;
      
      protected var _SafeStr_2369:LoaderContext;
      
      private var _SafeStr_2485:int = -1;
      
      public function BitmapFileLoader(param1:String, param2:URLRequest = null, param3:int = -1)
      {
         super();
         _SafeStr_2217 = param2?.url;
         _SafeStr_2391 = param1;
         _SafeStr_2129 = new Loader();
         _SafeStr_2369 = new LoaderContext();
         _SafeStr_2369.checkPolicyFile = false;
         _SafeStr_2129.contentLoaderInfo.addEventListener("complete",completeEventHandler);
         _SafeStr_2129.contentLoaderInfo.addEventListener("unload",loadEventHandler);
         _SafeStr_2129.contentLoaderInfo.addEventListener("httpStatus",loadEventHandler);
         _SafeStr_2129.contentLoaderInfo.addEventListener("progress",loadEventHandler);
         _SafeStr_2129.contentLoaderInfo.addEventListener("ioError",loadEventHandler);
         _SafeStr_2129.contentLoaderInfo.addEventListener("securityError",loadEventHandler);
         _SafeStr_2485 = param3;
         if(param2 != null && param2.url != null)
         {
            _SafeStr_2129.load(param2,_SafeStr_2369);
         }
      }
      
      public function get url() : String
      {
         return _SafeStr_2217;
      }
      
      public function get content() : Object
      {
         return _SafeStr_2129 ? _SafeStr_2129.content : null;
      }
      
      public function get bytes() : ByteArray
      {
         var _loc2_:Bitmap = content as Bitmap;
         if(_loc2_ == null)
         {
            return null;
         }
         var _loc1_:BitmapData = _loc2_.bitmapData;
         return _loc1_.encode(_loc1_.rect,new PNGEncoderOptions());
      }
      
      public function get mimeType() : String
      {
         return _SafeStr_2391;
      }
      
      public function get bytesLoaded() : uint
      {
         return _SafeStr_2129 ? _SafeStr_2129.contentLoaderInfo.bytesLoaded : 0;
      }
      
      public function get bytesTotal() : uint
      {
         return _SafeStr_2129 ? _SafeStr_2129.contentLoaderInfo.bytesTotal : 0;
      }
      
      public function get loaderContext() : LoaderContext
      {
         return _SafeStr_2369;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function load(param1:URLRequest) : void
      {
         _SafeStr_2217 = param1.url;
         _SafeStr_2163 = 0;
         _SafeStr_2129.load(param1,_SafeStr_2369);
      }
      
      override protected function retry() : Boolean
      {
         if(!_disposed)
         {
            if(++_SafeStr_2163 <= _SafeStr_3487)
            {
               try
               {
                  _SafeStr_2129.close();
                  _SafeStr_2129.unload();
               }
               catch(e:Error)
               {
               }
               _SafeStr_2129.load(new URLRequest(_SafeStr_2217 + (_SafeStr_2217.indexOf("?") == -1 ? "?" : "&") + "retry=" + _SafeStr_2163),_SafeStr_2369);
               return true;
            }
         }
         return false;
      }
      
      override public function dispose() : void
      {
         if(!_disposed)
         {
            super.dispose();
            _SafeStr_2129.contentLoaderInfo.removeEventListener("complete",completeEventHandler);
            _SafeStr_2129.contentLoaderInfo.removeEventListener("unload",loadEventHandler);
            _SafeStr_2129.contentLoaderInfo.removeEventListener("httpStatus",loadEventHandler);
            _SafeStr_2129.contentLoaderInfo.removeEventListener("progress",loadEventHandler);
            _SafeStr_2129.contentLoaderInfo.removeEventListener("ioError",loadEventHandler);
            _SafeStr_2129.contentLoaderInfo.removeEventListener("securityError",loadEventHandler);
            try
            {
               _SafeStr_2129.close();
            }
            catch(e:*)
            {
            }
            _SafeStr_2129.unload();
            _SafeStr_2129 = null;
            _SafeStr_2391 = null;
            _SafeStr_2217 = null;
         }
      }
      
      private function completeEventHandler(param1:Event) : void
      {
         loadEventHandler(param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_70 = "_-I1R"
 * @identifier _SafeCls_71 = "_-rj"
 * @identifier _SafeStr_2129 = "_-m1Q"
 * @identifier _SafeStr_2163 = "_-q1e"
 * @identifier _SafeStr_2217 = "_-ot"
 * @identifier _SafeStr_2369 = "_-YC"
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_3487 = "_-L1K"
 */
