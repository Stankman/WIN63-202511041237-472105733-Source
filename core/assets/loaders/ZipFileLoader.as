package com.sulake.core.assets.loaders
{
   import flash.net.URLRequest;
   import flash.net.URLStream;
   import flash.utils.ByteArray;
   
   public class ZipFileLoader extends _SafeCls_71 implements _SafeCls_70
   {
      
      protected var _SafeStr_2217:String;
      
      protected var _SafeStr_2391:String;
      
      protected var _SafeStr_2148:URLStream;
      
      protected var _SafeStr_2158:ByteArray;
      
      private var _SafeStr_2485:int;
      
      public function ZipFileLoader(param1:String, param2:URLRequest = null, param3:int = -1)
      {
         super();
         _SafeStr_2217 = param2?.url;
         _SafeStr_2391 = param1;
         _SafeStr_2148 = new URLStream();
         _SafeStr_2148.addEventListener("complete",loadEventHandler);
         _SafeStr_2148.addEventListener("httpStatus",loadEventHandler);
         _SafeStr_2148.addEventListener("ioError",loadEventHandler);
         _SafeStr_2148.addEventListener("open",loadEventHandler);
         _SafeStr_2148.addEventListener("progress",loadEventHandler);
         _SafeStr_2148.addEventListener("securityError",loadEventHandler);
         _SafeStr_2485 = param3;
         if(param2 != null)
         {
            this.load(param2);
         }
      }
      
      public function get url() : String
      {
         return _SafeStr_2217;
      }
      
      public function get content() : Object
      {
         return _SafeStr_2158 ? _SafeStr_2158 : _SafeStr_2148;
      }
      
      public function get bytes() : ByteArray
      {
         if(_SafeStr_2158)
         {
            return _SafeStr_2158;
         }
         var _loc1_:ByteArray = new ByteArray();
         _SafeStr_2148.readBytes(_loc1_);
         return _loc1_;
      }
      
      public function get mimeType() : String
      {
         return _SafeStr_2391;
      }
      
      public function get bytesLoaded() : uint
      {
         return _SafeStr_2148.bytesAvailable;
      }
      
      public function get bytesTotal() : uint
      {
         return _SafeStr_2148.bytesAvailable;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function load(param1:URLRequest) : void
      {
         _SafeStr_2217 = param1.url;
         _SafeStr_2148.load(param1);
      }
      
      override public function dispose() : void
      {
         if(!_disposed)
         {
            super.dispose();
            _SafeStr_2148.removeEventListener("complete",loadEventHandler);
            _SafeStr_2148.removeEventListener("httpStatus",loadEventHandler);
            _SafeStr_2148.removeEventListener("ioError",loadEventHandler);
            _SafeStr_2148.removeEventListener("open",loadEventHandler);
            _SafeStr_2148.removeEventListener("progress",loadEventHandler);
            _SafeStr_2148.removeEventListener("securityError",loadEventHandler);
            _SafeStr_2148.close();
            _SafeStr_2148 = null;
            _SafeStr_2391 = null;
            _SafeStr_2217 = null;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_70 = "_-I1R"
 * @identifier _SafeCls_71 = "_-rj"
 * @identifier _SafeStr_2148 = "_-H28"
 * @identifier _SafeStr_2158 = "_-G1A"
 * @identifier _SafeStr_2217 = "_-ot"
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_2485 = "_-O1N"
 */
