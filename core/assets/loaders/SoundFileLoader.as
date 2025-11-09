package com.sulake.core.assets.loaders
{
   import flash.media.Sound;
   import flash.net.URLRequest;
   import flash.utils.ByteArray;
   
   public class SoundFileLoader extends _SafeCls_71 implements _SafeCls_70
   {
      
      protected var _SafeStr_2217:String;
      
      protected var _SafeStr_2391:String;
      
      protected var _SafeStr_2149:Sound;
      
      private var _SafeStr_2485:int;
      
      public function SoundFileLoader(param1:String, param2:URLRequest = null, param3:int = -1)
      {
         super();
         _SafeStr_2217 = param2?.url;
         _SafeStr_2391 = param1;
         _SafeStr_2149 = new Sound(null,null);
         _SafeStr_2149.addEventListener("id3",loadEventHandler);
         _SafeStr_2149.addEventListener("open",loadEventHandler);
         _SafeStr_2149.addEventListener("complete",loadEventHandler);
         _SafeStr_2149.addEventListener("ioError",loadEventHandler);
         _SafeStr_2149.addEventListener("progress",loadEventHandler);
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
         return _SafeStr_2149;
      }
      
      public function get bytes() : ByteArray
      {
         var _loc1_:ByteArray = new ByteArray();
         _SafeStr_2149.extract(_loc1_,_SafeStr_2149.length);
         return _loc1_;
      }
      
      public function get mimeType() : String
      {
         return _SafeStr_2391;
      }
      
      public function get bytesLoaded() : uint
      {
         return _SafeStr_2149 ? _SafeStr_2149.bytesLoaded : 0;
      }
      
      public function get bytesTotal() : uint
      {
         return _SafeStr_2149 ? _SafeStr_2149.bytesTotal : 0;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      override public function dispose() : void
      {
         if(!disposed)
         {
            _SafeStr_2149.removeEventListener("id3",loadEventHandler);
            _SafeStr_2149.removeEventListener("open",loadEventHandler);
            _SafeStr_2149.removeEventListener("complete",loadEventHandler);
            _SafeStr_2149.removeEventListener("ioError",loadEventHandler);
            _SafeStr_2149.removeEventListener("progress",loadEventHandler);
            _SafeStr_2149 = null;
            _SafeStr_2391 = null;
            _SafeStr_2217 = null;
            super.dispose();
         }
      }
      
      public function load(param1:URLRequest) : void
      {
         _SafeStr_2217 = param1.url;
         _SafeStr_2149.load(param1,null);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_70 = "_-I1R"
 * @identifier _SafeCls_71 = "_-rj"
 * @identifier _SafeStr_2149 = "_-Q1A"
 * @identifier _SafeStr_2217 = "_-ot"
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_2485 = "_-O1N"
 */
