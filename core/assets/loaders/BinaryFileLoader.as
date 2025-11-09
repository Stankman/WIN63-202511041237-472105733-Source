package com.sulake.core.assets.loaders
{
   import com.sulake.core.utils._SafeCls_1143;
   import flash.events.Event;
   import flash.events.SecurityErrorEvent;
   import flash.events.TimerEvent;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.utils.ByteArray;
   import flash.utils.Timer;
   
   public class BinaryFileLoader extends _SafeCls_71 implements _SafeCls_70
   {
      
      protected var _SafeStr_2217:String;
      
      protected var _SafeStr_2391:String;
      
      protected var _SafeStr_2158:Object;
      
      protected var _SafeStr_2129:URLLoader;
      
      private var _SafeStr_2485:int;
      
      public function BinaryFileLoader(param1:String, param2:URLRequest = null, param3:int = -1)
      {
         super();
         _SafeStr_2217 = param2?.url;
         _SafeStr_2391 = param1;
         _SafeStr_2129 = new URLLoader();
         _SafeStr_2129.dataFormat = "binary";
         _SafeStr_2129.addEventListener("complete",loadEventHandler);
         _SafeStr_2129.addEventListener("unload",loadEventHandler);
         _SafeStr_2129.addEventListener("httpStatus",loadEventHandler);
         _SafeStr_2129.addEventListener("progress",loadEventHandler);
         _SafeStr_2129.addEventListener("ioError",loadEventHandler);
         _SafeStr_2129.addEventListener("securityError",securityErrorEventHandler);
         _SafeStr_2485 = param3;
         if(param2 != null)
         {
            load(param2);
         }
      }
      
      public function get url() : String
      {
         return _SafeStr_2217;
      }
      
      public function get content() : Object
      {
         return _SafeStr_2158 ? _SafeStr_2158 : (_SafeStr_2129 ? _SafeStr_2129.data : null);
      }
      
      public function get bytes() : ByteArray
      {
         var _loc1_:ByteArray = null;
         if(_SafeStr_2129)
         {
            if(_SafeStr_2129.data is ByteArray)
            {
               return _SafeStr_2129.data;
            }
            if(_SafeStr_2129.data is String)
            {
               _loc1_ = new ByteArray();
               _loc1_.writeUTFBytes(_SafeStr_2129.data);
               return _loc1_;
            }
         }
         return null;
      }
      
      public function get mimeType() : String
      {
         return _SafeStr_2391;
      }
      
      public function get bytesLoaded() : uint
      {
         return _SafeStr_2129 ? _SafeStr_2129.bytesLoaded : 0;
      }
      
      public function get bytesTotal() : uint
      {
         return _SafeStr_2129 ? _SafeStr_2129.bytesTotal : 0;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function load(param1:URLRequest) : void
      {
         _SafeStr_2217 = param1.url;
         _SafeStr_2158 = null;
         _SafeStr_2163 = 0;
         _SafeStr_2129.dataFormat = "binary";
         _SafeStr_2158 = _SafeCls_1143._SafeStr_2484(param1.url) as String;
         if(_SafeStr_2158)
         {
            var _loc2_:Timer = new Timer(10,1);
            null.addEventListener("timer",timerEventHandler);
            null.start();
            return;
         }
         _SafeStr_2129.load(param1);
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
               }
               catch(e:Error)
               {
               }
               _SafeStr_2129.load(new URLRequest(_SafeStr_2217 + (_SafeStr_2217.indexOf("?") == -1 ? "?" : "&") + "retry=" + _SafeStr_2163));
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
            _SafeStr_2129.removeEventListener("complete",loadEventHandler);
            _SafeStr_2129.removeEventListener("unload",loadEventHandler);
            _SafeStr_2129.removeEventListener("httpStatus",loadEventHandler);
            _SafeStr_2129.removeEventListener("progress",loadEventHandler);
            _SafeStr_2129.removeEventListener("ioError",loadEventHandler);
            _SafeStr_2129.removeEventListener("securityError",securityErrorEventHandler);
            try
            {
               _SafeStr_2129.close();
            }
            catch(e:Error)
            {
            }
            _SafeStr_2129 = null;
            _SafeStr_2391 = null;
            _SafeStr_2158 = null;
            _SafeStr_2217 = null;
         }
      }
      
      private function securityErrorEventHandler(param1:SecurityErrorEvent) : void
      {
         if(!_disposed)
         {
            loadEventHandler(param1);
         }
      }
      
      private function timerEventHandler(param1:TimerEvent) : void
      {
         var _loc2_:Timer = param1.target as Timer;
         if(_loc2_)
         {
            _loc2_.stop();
            _loc2_.removeEventListener("timer",timerEventHandler);
         }
         if(!_disposed)
         {
            loadEventHandler(new Event("complete"));
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_70 = "_-I1R"
 * @identifier _SafeCls_71 = "_-rj"
 * @identifier _SafeCls_1143 = "_-jr"
 * @identifier _SafeStr_2129 = "_-m1Q"
 * @identifier _SafeStr_2158 = "_-G1A"
 * @identifier _SafeStr_2163 = "_-q1e"
 * @identifier _SafeStr_2217 = "_-ot"
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_2484 = "get"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_3487 = "_-L1K"
 */
