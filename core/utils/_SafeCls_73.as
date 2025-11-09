package com.sulake.core.utils
{
   import com.sulake.core._SafeCls_114;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime.events.EventDispatcherWrapper;
   import flash.display.DisplayObject;
   import flash.display.FrameLabel;
   import flash.display.Loader;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.HTTPStatusEvent;
   import flash.events.TimerEvent;
   import flash.net.URLRequest;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   import flash.system.System;
   import flash.utils.ByteArray;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_73 extends EventDispatcherWrapper implements _SafeCls_47
   {
      
      protected static const STATE_EVENT_COMPLETE:uint = 1;
      
      protected static const STATE_EVENT_INIT:uint = 2;
      
      protected static const STATE_EVENT_FRAME:uint = 4;
      
      protected static const STATE_ANALYZE:uint = 3;
      
      protected static const STATE_READY:uint = 7;
      
      public static const DEFAULT_MAX_RETRIES:int = 5;
      
      public static const LIBRARY_LOADER_FINALIZE:String = "LIBRARY_LOADER_FINALIZE";
      
      public static const USE_DOWNLOAD_THROTTLING:Boolean = true;
      
      public static const MAX_SIMULTANEOUS_DOWNLOADS:int = 6;
      
      private static var _SafeStr_2419:Array = [];
      
      private static var _SafeStr_2352:Array = [];
      
      protected var _SafeStr_2129:Loader;
      
      protected var _context:LoaderContext;
      
      protected var _status:int = 0;
      
      protected var _SafeStr_2190:URLRequest;
      
      protected var _SafeStr_2176:XML;
      
      protected var _SafeStr_2236:Class;
      
      protected var _SafeStr_2170:uint = 0;
      
      protected var _name:String;
      
      protected var _SafeStr_2296:Boolean = false;
      
      protected var _SafeStr_2302:Boolean = false;
      
      protected var _SafeStr_2256:Boolean = false;
      
      protected var _errorMsg:String = "";
      
      protected var _debugMsg:String = "";
      
      protected var _downloadStartTime:int;
      
      protected var _downloadEndTime:int;
      
      protected var _downloadRetriesLeft:int;
      
      protected var _SafeStr_4149:uint = 0;
      
      public function _SafeCls_73(param1:LoaderContext = null, param2:Boolean = false, param3:Boolean = false)
      {
         super();
         if(param1 == null)
         {
            _context = new LoaderContext();
            _context.applicationDomain = ApplicationDomain.currentDomain;
         }
         else
         {
            _context = param1;
         }
         _SafeStr_2256 = param2;
         _SafeStr_2302 = param3;
         _status = 0;
         _SafeStr_2129 = new Loader();
         _SafeStr_2129.contentLoaderInfo.addEventListener("init",loadEventHandler);
         _SafeStr_2129.contentLoaderInfo.addEventListener("complete",loadEventHandler);
         _SafeStr_2129.contentLoaderInfo.addEventListener("progress",loadEventHandler);
         _SafeStr_2129.contentLoaderInfo.addEventListener("unload",loadEventHandler);
         _SafeStr_2129.contentLoaderInfo.addEventListener("httpStatus",loadEventHandler);
         _SafeStr_2129.contentLoaderInfo.addEventListener("ioError",loadEventHandler);
         _SafeStr_2129.contentLoaderInfo.addEventListener("securityError",loadEventHandler);
      }
      
      protected static function addRequestCounterToUrlRequest(param1:URLRequest, param2:int) : void
      {
         var _loc3_:int = 0;
         var _loc6_:String = null;
         if(param1.url == null || param1.url == "")
         {
            return;
         }
         var _loc4_:Array = param1.url.split("?");
         var _loc5_:String = _loc4_[0];
         var _loc9_:String = _loc4_.length > 1 ? _loc4_[1] : "";
         var _loc10_:Array = _loc9_.split("&");
         _loc3_ = 0;
         while(_loc3_ < _loc10_.length)
         {
            _loc6_ = _loc10_[_loc3_];
            if(_loc6_.indexOf("counterparameter" + "=") >= 0)
            {
               _loc6_ = "counterparameter" + "=" + param2.toString();
               _loc10_[_loc3_] = _loc6_;
               var _loc8_:Boolean = true;
               break;
            }
            _loc3_++;
         }
         _loc10_.push("counterparameter" + "=" + param2);
         _loc3_ = 0;
         while(_loc3_ < _loc10_.length)
         {
            _loc5_ += (_loc3_ == 0 ? "?" : "&") + _loc10_[_loc3_];
            _loc3_++;
         }
         param1.url = _loc5_;
      }
      
      protected static function parseNameFromUrl(param1:String) : String
      {
         var _loc2_:int = 0;
         _loc2_ = int(param1.indexOf("?",0));
         if(_loc2_ > -1)
         {
            param1 = param1.slice(0,_loc2_);
         }
         _loc2_ = int(param1.lastIndexOf("."));
         if(_loc2_ > -1)
         {
            param1 = param1.slice(0,_loc2_);
         }
         _loc2_ = int(param1.lastIndexOf("/"));
         if(_loc2_ > -1)
         {
            param1 = param1.slice(_loc2_ + 1,param1.length);
         }
         return param1;
      }
      
      protected static function queue(param1:_SafeCls_73) : void
      {
         if(_SafeStr_2419.indexOf(param1) == -1)
         {
            _SafeStr_2419.push(param1);
         }
         throttle();
      }
      
      protected static function throttle() : void
      {
         var _loc1_:_SafeCls_73 = null;
         var _loc2_:int = 0;
         _loc2_ = _SafeStr_2352.length - 1;
         while(_loc2_ > -1)
         {
            _loc1_ = _SafeStr_2352[_loc2_] as _SafeCls_73;
            if(_loc1_ && (_loc1_.ready || _loc1_.disposed))
            {
               _SafeStr_2352.splice(_loc2_,1);
            }
            _loc2_--;
         }
         while(_SafeStr_2352.length < 6 && _SafeStr_2419.length > 0)
         {
            _loc1_ = _SafeStr_2419.shift() as _SafeCls_73;
            if(!_loc1_.ready && !_loc1_.disposed)
            {
               _SafeStr_2352.push(_loc1_);
               _loc1_._SafeStr_2129.load(_loc1_._SafeStr_2190,_loc1_._context);
            }
         }
      }
      
      public function get url() : String
      {
         return _SafeStr_2190 ? _SafeStr_2190.url : null;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get ready() : Boolean
      {
         return _SafeStr_2296;
      }
      
      public function get status() : int
      {
         return _status;
      }
      
      public function get domain() : ApplicationDomain
      {
         return _SafeStr_2129.contentLoaderInfo.applicationDomain;
      }
      
      public function get request() : URLRequest
      {
         return _SafeStr_2190;
      }
      
      public function get resource() : Class
      {
         return _SafeStr_2236;
      }
      
      public function get manifest() : XML
      {
         return _SafeStr_2176;
      }
      
      public function get bytesTotal() : uint
      {
         return _SafeStr_2129.contentLoaderInfo.bytesTotal;
      }
      
      public function get bytesLoaded() : uint
      {
         return _SafeStr_2129.contentLoaderInfo.bytesLoaded;
      }
      
      public function get elapsedTime() : uint
      {
         return _SafeStr_2296 ? _downloadEndTime - _downloadStartTime : getTimer() - _downloadStartTime;
      }
      
      public function get paused() : Boolean
      {
         return _SafeStr_2256;
      }
      
      protected function get content() : DisplayObject
      {
         if(_SafeCls_1143._SafeStr_2484(_name))
         {
            return _SafeCls_1143._SafeStr_2484(_name) as DisplayObject;
         }
         return _SafeStr_2129.content;
      }
      
      override public function dispose() : void
      {
         if(!disposed)
         {
            dispatchEvent(new _SafeCls_77("LIBRARY_LOADER_EVENT_DISPOSE",_status,bytesTotal,bytesLoaded,elapsedTime));
            try
            {
               _SafeStr_2129.close();
            }
            catch(e:Error)
            {
            }
            try
            {
               _SafeStr_2129.unload();
            }
            catch(e:Error)
            {
            }
            _SafeStr_2129 = null;
            _context = null;
            _SafeStr_2236 = null;
            System.disposeXML(_SafeStr_2176);
            _SafeStr_2176 = null;
            super.dispose();
         }
      }
      
      public function load(param1:URLRequest, param2:int = 5) : void
      {
         _SafeStr_2190 = param1;
         _name = parseNameFromUrl(_SafeStr_2190.url);
         _SafeStr_2296 = false;
         _downloadRetriesLeft = param2;
         ErrorReportStorage.addDebugData("Library url","Library url " + param1.url);
         ErrorReportStorage.addDebugData("Library name","Library name " + _name);
         if(!_SafeStr_2256)
         {
            _SafeStr_2256 = true;
            resume();
         }
      }
      
      public function resume() : void
      {
         if(_SafeStr_2256 && !_disposed)
         {
            _SafeStr_2256 = false;
            if(!_SafeStr_2296 && _SafeStr_2190)
            {
               _downloadEndTime = -1;
               _downloadStartTime = getTimer();
               if(hasDefinition(_name))
               {
                  _SafeCls_48.log("[LibraryLoader] Found in AIR: " + _name);
                  var _loc1_:Timer = new Timer(10,1);
                  null.addEventListener("timer",loadEventHandler);
                  null.start();
                  return;
               }
               queue(this);
            }
         }
      }
      
      protected function retry() : Boolean
      {
         if(!_SafeStr_2296 && !_disposed && _downloadRetriesLeft > 0)
         {
            try
            {
               _SafeStr_2129.close();
               _SafeStr_2129.unload();
            }
            catch(e:Error)
            {
            }
            addRequestCounterToUrlRequest(_SafeStr_2190,5 - _downloadRetriesLeft);
            _downloadRetriesLeft = _downloadRetriesLeft - 1;
            _SafeStr_2170 = 0;
            _SafeStr_2129.load(_SafeStr_2190,_context);
            return true;
         }
         return false;
      }
      
      public function hasDefinition(param1:String) : Boolean
      {
         if(_SafeCls_1143._SafeStr_2484(param1))
         {
            _SafeCls_48.log("[LibraryLoader] Definition in resources: " + param1);
            return true;
         }
         var _loc2_:Boolean = false;
         try
         {
            _loc2_ = _SafeStr_2129.contentLoaderInfo.applicationDomain.hasDefinition(param1);
         }
         catch(e:Error)
         {
         }
         return _loc2_;
      }
      
      public function getDefinition(param1:String) : Object
      {
         if(_SafeCls_1143._SafeStr_2484(param1))
         {
            return _SafeCls_1143._SafeStr_2484(param1);
         }
         var _loc2_:Object = null;
         try
         {
            if(_SafeStr_2129.contentLoaderInfo.applicationDomain.hasDefinition(param1))
            {
               _loc2_ = _SafeStr_2129.contentLoaderInfo.applicationDomain.getDefinition(param1);
            }
         }
         catch(e:Error)
         {
         }
         return _loc2_;
      }
      
      protected function loadEventHandler(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         switch(param1.type)
         {
            case "init":
               debug("Load event INIT for file \"" + url + "\"");
               _SafeStr_2170 |= 2;
               break;
            case "complete":
               debug("Load event COMPLETE for file \"" + url + "\"");
               _SafeStr_2170 |= 1;
               break;
            case "httpStatus":
               _status = HTTPStatusEvent(param1).status;
               debug("Load event STATUS " + _status + " for file \"" + url + "\"");
               break;
            case "unload":
               debug("Load event UNLOAD for file \"" + url + "\"");
               dispatchEvent(new _SafeCls_77("LIBRARY_LOADER_EVENT_UNLOAD",_status,bytesTotal,bytesLoaded,elapsedTime));
               break;
            case "progress":
               debug("Load event PROGRESS for file \"" + url + "\"  bytes: " + bytesLoaded + "/" + bytesTotal);
               dispatchEvent(new _SafeCls_77("LIBRARY_LOADER_EVENT_PROGRESS",_status,bytesTotal,bytesLoaded,elapsedTime));
               break;
            case "ioError":
               debug("Load event IO ERROR for file \"" + url + "\"");
               if(!handleHttpStatus(_status))
               {
                  _downloadEndTime = getTimer();
                  failure("IO Error, send or load operation failed for file \"" + url + "\"");
                  removeEventListeners();
               }
               break;
            case "securityError":
               _downloadEndTime = getTimer();
               failure("Security Error, security violation with file \"" + url + "\"");
               removeEventListeners();
               break;
            case "enterFrame":
               break;
            case "timer":
               var _loc3_:Timer = TimerEvent(param1).target as Timer;
               null.removeEventListener("timer",loadEventHandler);
               null.stop();
               if(!_disposed)
               {
                  _SafeStr_2170 = 7;
                  loadEventHandler(new Event("complete"));
               }
               return;
         }
         if(_SafeStr_2170 == 3)
         {
            if(analyzeLibrary())
            {
               _SafeStr_2170 |= 4;
            }
         }
         if(_SafeStr_2170 == 7)
         {
            _loc2_ = prepareLibrary();
            if(_loc2_)
            {
               _SafeStr_2296 = true;
               _downloadEndTime = getTimer();
               removeEventListeners();
               throttle();
               dispatchEvent(new _SafeCls_77("LIBRARY_LOADER_EVENT_COMPLETE",_status,bytesTotal,bytesLoaded,elapsedTime));
               dispatchEvent(new Event("LIBRARY_LOADER_FINALIZE"));
            }
         }
      }
      
      protected function analyzeLibrary() : Boolean
      {
         var _loc1_:MovieClip = null;
         var _loc3_:FrameLabel = null;
         var _loc4_:Array = null;
         var _loc2_:* = 0;
         debug("Analyzing library \"" + _name + "\", content " + (content is MovieClip ? "is" : "is not") + " a MovieClip");
         if(content is MovieClip)
         {
            _loc1_ = content as MovieClip;
            _loc4_ = _loc1_.currentLabels;
            debug("\tLibrary \"" + _name + "\" is in frame " + _loc1_.currentFrame + "(" + _loc1_.currentLabel + ")");
            if(_loc4_.length > 1)
            {
               _loc2_ = 0;
               while(_loc2_ < _loc4_.length)
               {
                  _loc3_ = _loc4_[_loc2_] as FrameLabel;
                  if(_loc3_.name == _name)
                  {
                     if(_loc3_.frame != _loc1_.currentFrame)
                     {
                        _loc1_.addEventListener("enterFrame",loadEventHandler);
                        return false;
                     }
                  }
                  _loc2_++;
               }
            }
         }
         return true;
      }
      
      [SecureSWF(controlFlow="0")]
      protected function prepareLibrary() : Boolean
      {
         debug("Preparing library \"" + _name + "\"");
         _SafeStr_2236 = this.getDefinition(_name) as Class;
         if(_SafeStr_2236 == null)
         {
            if(!retry())
            {
               failure("Failed to find resource class \"" + _name + "\" from library " + _SafeStr_2190.url + "!");
            }
            return false;
         }
         var _loc1_:Boolean = true;
         var _loc2_:Class = null;
         try
         {
            _loc2_ = _SafeStr_2236.manifest as Class;
         }
         catch(e:Error)
         {
            if(!retry())
            {
               failure("Failed to find embedded manifest.xml from library " + _SafeStr_2190.url + "!");
            }
            _loc1_ = false;
         }
         if(_loc2_ == null || !_loc1_)
         {
            return false;
         }
         try
         {
            var _loc3_:ByteArray = new _loc2_() as ByteArray;
            _SafeStr_2176 = new XML(null.readUTFBytes(null.length));
         }
         catch(e:Error)
         {
            if(!retry())
            {
               failure("Failed to extract manifest.xml from library " + _name + "!\n" + e.message);
            }
            _loc1_ = false;
         }
         return _loc1_;
      }
      
      protected function handleHttpStatus(param1:int) : Boolean
      {
         if(param1 == 0 || param1 >= 400)
         {
            if(retry())
            {
               return true;
            }
            failure("HTTP Error " + param1 + " \"" + _SafeStr_2129.contentLoaderInfo.url + "\"");
            removeEventListeners();
         }
         return false;
      }
      
      protected function removeEventListeners() : void
      {
         if(_SafeStr_2129)
         {
            if(_SafeStr_2129.content != null)
            {
               _SafeStr_2129.content.removeEventListener("enterFrame",loadEventHandler);
            }
            _SafeStr_2129.contentLoaderInfo.removeEventListener("init",loadEventHandler);
            _SafeStr_2129.contentLoaderInfo.removeEventListener("complete",loadEventHandler);
            _SafeStr_2129.contentLoaderInfo.removeEventListener("progress",loadEventHandler);
            _SafeStr_2129.contentLoaderInfo.removeEventListener("unload",loadEventHandler);
            _SafeStr_2129.contentLoaderInfo.removeEventListener("httpStatus",loadEventHandler);
            _SafeStr_2129.contentLoaderInfo.removeEventListener("ioError",loadEventHandler);
            _SafeStr_2129.contentLoaderInfo.removeEventListener("securityError",loadEventHandler);
         }
      }
      
      protected function debug(param1:String) : void
      {
         _SafeCls_114.debug(param1);
         _debugMsg = param1;
         if(_SafeStr_2302)
         {
            dispatchEvent(new _SafeCls_77("LIBRARY_LOADER_EVENT_DEBUG",_status,bytesTotal,bytesLoaded,elapsedTime));
         }
      }
      
      protected function failure(param1:String) : void
      {
         _SafeCls_114.warning(param1);
         _errorMsg = param1;
         throttle();
         dispatchEvent(new _SafeCls_77("LIBRARY_LOADER_EVENT_ERROR",_status,bytesTotal,bytesLoaded,elapsedTime));
         dispatchEvent(new Event("LIBRARY_LOADER_FINALIZE"));
      }
      
      public function getLastDebugMessage() : String
      {
         return _debugMsg;
      }
      
      public function getLastErrorMessage() : String
      {
         return _errorMsg;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_73 = "_-ry"
 * @identifier _SafeCls_77 = "_-DI"
 * @identifier _SafeCls_114 = "_-527"
 * @identifier _SafeCls_1143 = "_-jr"
 * @identifier _SafeStr_2129 = "_-m1Q"
 * @identifier _SafeStr_2170 = "_-B7"
 * @identifier _SafeStr_2176 = "_-jU"
 * @identifier _SafeStr_2190 = "_-Hs"
 * @identifier _SafeStr_2236 = "_-W1A"
 * @identifier _SafeStr_2256 = "_-31r"
 * @identifier _SafeStr_2296 = "_-3U"
 * @identifier _SafeStr_2302 = "_-12K"
 * @identifier _SafeStr_2352 = "_-zF"
 * @identifier _SafeStr_2419 = "_-iI"
 * @identifier _SafeStr_2484 = "get"
 * @identifier _SafeStr_4149 = "_-32B"
 */
