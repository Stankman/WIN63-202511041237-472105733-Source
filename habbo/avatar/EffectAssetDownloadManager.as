package com.sulake.habbo.avatar
{
   import com.sulake.core.assets.AssetLoaderStruct;
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime.events.EventDispatcherWrapper;
   import com.sulake.habbo.avatar.events.LibraryLoadedEvent;
   import com.sulake.habbo.utils.HabboWebTools;
   import flash.events.Event;
   import flash.net.URLRequest;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   
   public class EffectAssetDownloadManager extends EventDispatcherWrapper
   {
      
      public static const LIBRARY_LOADED:String = "LIBRARY_LOADED";
      
      private var _SafeStr_8183:Array = ["dance.1","dance.2","dance.3","dance.4"];
      
      private var _SafeStr_8188:Dictionary;
      
      private var _SafeStr_8538:int = 3;
      
      private var _SafeStr_7104:AssetLoaderStruct;
      
      private var _assets:_SafeCls_55;
      
      private var _SafeStr_9317:Boolean;
      
      private var _SafeStr_8105:String;
      
      private var _SafeStr_9961:String;
      
      private var _SafeStr_9523:String;
      
      private var _SafeStr_6590:AvatarStructure;
      
      private var _listeners:Dictionary;
      
      private var _SafeStr_8422:Dictionary;
      
      private var _downloadShiftTimer:Timer;
      
      private var _SafeStr_7328:Array;
      
      private var _SafeStr_7818:Array;
      
      private var _SafeStr_7770:Array;
      
      private const DOWNLOAD_TIMEOUT:int = 100;
      
      private const MAX_SIMULTANEOUS_DOWNLOADS:int = 2;
      
      public function EffectAssetDownloadManager(param1:_SafeCls_55, param2:String, param3:String, param4:AvatarStructure, param5:String)
      {
         super();
         _SafeStr_8188 = new Dictionary();
         _assets = param1;
         _SafeStr_6590 = param4;
         _SafeStr_8105 = param2;
         _SafeStr_9961 = param3;
         _SafeStr_9523 = param5;
         _listeners = new Dictionary();
         _SafeStr_8422 = new Dictionary();
         _SafeStr_7328 = [];
         _SafeStr_7818 = [];
         _SafeStr_7770 = [];
         var _loc6_:URLRequest = new URLRequest(_SafeStr_8105);
         var _loc8_:IAsset = _assets.getAssetByName("effectmap");
         if(_loc8_ == null)
         {
            _SafeStr_7104 = _assets.loadAssetFromFile("effectmap",_loc6_,"text/xml");
            addMapLoaderEventListeners();
         }
         else
         {
            var _loc9_:XmlAsset = _assets.getAssetByName("effectmap") as XmlAsset;
            var _loc7_:XML = (_loc9_.content as XML).copy();
            loadEffectMapData(null);
         }
         _downloadShiftTimer = new Timer(100,1);
         _downloadShiftTimer.addEventListener("timerComplete",onNextDownloadTimeout);
         _SafeStr_6590.renderManager.events.addEventListener("AVATAR_RENDER_READY",purgeInitDownloadBuffer);
      }
      
      public function loadMandatoryLibs() : void
      {
         var _loc4_:Array = null;
         var _loc1_:Array = _SafeStr_8183.slice();
         for each(var _loc3_ in _loc1_)
         {
            _loc4_ = _SafeStr_8188[_loc3_];
            if(_loc4_ != null)
            {
               for each(var _loc2_ in _loc4_)
               {
                  addToQueue(_loc2_);
               }
            }
         }
      }
      
      private function addMapLoaderEventListeners() : void
      {
         if(_SafeStr_7104)
         {
            _SafeStr_7104.addEventListener("AssetLoaderEventComplete",onConfigurationComplete);
            _SafeStr_7104.addEventListener("AssetLoaderEventError",onConfigurationError);
         }
      }
      
      private function removeMapLoaderEventListeners() : void
      {
         if(_SafeStr_7104)
         {
            _SafeStr_7104.removeEventListener("AssetLoaderEventComplete",onConfigurationComplete);
            _SafeStr_7104.removeEventListener("AssetLoaderEventError",onConfigurationError);
         }
      }
      
      private function onConfigurationComplete(param1:Event) : void
      {
         var _loc2_:XML = null;
         if(disposed)
         {
            return;
         }
         var _loc3_:AssetLoaderStruct = param1.target as AssetLoaderStruct;
         if(_loc3_ == null)
         {
            return;
         }
         try
         {
            _loc2_ = new XML(_loc3_.assetLoader.content as String);
         }
         catch(e:Error)
         {
            return;
         }
         loadEffectMapData(_loc2_);
      }
      
      private function onConfigurationError(param1:Event) : void
      {
         if(disposed)
         {
            return;
         }
         _SafeStr_8538 = _SafeStr_8538 - 1;
         if(_SafeStr_8538 <= 0)
         {
            HabboWebTools.logEventLog("Effect download error " + _SafeStr_8105);
         }
         else
         {
            if(_SafeStr_8105.indexOf("?") > 0)
            {
               var _loc2_:String = _SafeStr_8105 + "&retry=" + _SafeStr_8538;
            }
            else
            {
               _loc2_ = _SafeStr_8105 + "?retry=" + _SafeStr_8538;
            }
            removeMapLoaderEventListeners();
            var _loc3_:URLRequest = new URLRequest(null);
            _SafeStr_7104 = _assets.loadAssetFromFile("effectmap",null,"text/xml");
            addMapLoaderEventListeners();
         }
      }
      
      private function loadEffectMapData(param1:XML) : void
      {
         if(param1 == null)
         {
            return;
         }
         if(param1.toString() == "")
         {
            return;
         }
         generateMap(param1);
         loadMandatoryLibs();
         _SafeStr_9317 = true;
         dispatchEvent(new Event("complete"));
      }
      
      private function generateMap(param1:XML) : void
      {
         var _loc2_:EffectAssetDownloadLibrary = null;
         var _loc3_:String = null;
         var _loc5_:Array = null;
         for each(var _loc4_ in param1.effect)
         {
            _loc2_ = new EffectAssetDownloadLibrary(_loc4_.@lib,"0",_SafeStr_9961,_assets,_SafeStr_9523);
            _loc2_.addEventListener("complete",libraryComplete);
            _loc3_ = _loc4_.@id;
            _loc5_ = _SafeStr_8188[_loc3_];
            if(_loc5_ == null)
            {
               _loc5_ = [];
            }
            _loc5_.push(_loc2_);
            _SafeStr_8188[_loc3_] = _loc5_;
         }
      }
      
      private function libraryComplete(param1:Event) : void
      {
         var _loc2_:String = null;
         var _loc11_:Array = null;
         var _loc10_:Boolean = false;
         var _loc5_:Array = null;
         var _loc7_:EffectAssetDownloadLibrary = null;
         var _loc8_:int = 0;
         if(disposed)
         {
            return;
         }
         var _loc4_:Array = [];
         var _loc9_:EffectAssetDownloadLibrary = param1.target as EffectAssetDownloadLibrary;
         _SafeStr_6590.registerAnimation(_loc9_.animation);
         for(_loc2_ in _SafeStr_8422)
         {
            _loc10_ = true;
            _loc11_ = _SafeStr_8422[_loc2_];
            for each(var _loc3_ in _loc11_)
            {
               if(!_loc3_.isReady)
               {
                  _loc10_ = false;
                  break;
               }
            }
            if(_loc10_)
            {
               _loc4_.push(_loc2_);
               _loc5_ = _listeners[_loc2_];
               for each(var _loc6_ in _loc5_)
               {
                  if(_loc6_ != null && !_loc6_.disposed)
                  {
                     _loc6_.avatarEffectReady(parseInt(_loc2_));
                  }
               }
               delete _listeners[_loc2_];
            }
         }
         for each(_loc2_ in _loc4_)
         {
            delete _SafeStr_8422[_loc2_];
         }
         while(_loc8_ < _SafeStr_7770.length)
         {
            _loc7_ = _SafeStr_7770[_loc8_];
            if(_loc7_.name == _loc9_.name)
            {
               _SafeStr_7770.splice(_loc8_,1);
            }
            _loc8_++;
         }
         if(_loc4_.length > 0)
         {
            dispatchEvent(new LibraryLoadedEvent("LIBRARY_LOADED",_loc9_.name));
         }
         _downloadShiftTimer.start();
      }
      
      public function isReady(param1:int) : Boolean
      {
         if(!_SafeStr_9317 || !_SafeStr_6590.renderManager.isReady)
         {
            return false;
         }
         var _loc2_:Array = getLibsToDownload(param1);
         return _loc2_.length == 0;
      }
      
      public function loadEffectData(param1:int, param2:_SafeCls_5992) : void
      {
         var _loc5_:Array = null;
         if(!_SafeStr_9317 || !_SafeStr_6590.renderManager.isReady)
         {
            _SafeStr_7328.push([param1,param2]);
            return;
         }
         var _loc4_:Array = getLibsToDownload(param1);
         if(_loc4_.length > 0)
         {
            if(param2 && !param2.disposed)
            {
               _loc5_ = _listeners[String(param1)];
               if(_loc5_ == null)
               {
                  _loc5_ = [];
               }
               _loc5_.push(param2);
               _listeners[String(param1)] = _loc5_;
            }
            _SafeStr_8422[String(param1)] = _loc4_;
            for each(var _loc3_ in _loc4_)
            {
               addToQueue(_loc3_);
            }
         }
         else if(param2 != null && !param2.disposed)
         {
            param2.avatarEffectReady(param1);
            _SafeCls_48.log("Effect ready to use: " + param1);
         }
      }
      
      private function getLibsToDownload(param1:int) : Array
      {
         var _loc3_:Array = [];
         if(!_SafeStr_6590)
         {
            return _loc3_;
         }
         var _loc4_:Array = _SafeStr_8188[String(param1)];
         if(_loc4_ != null)
         {
            for each(var _loc2_ in _loc4_)
            {
               if(_loc2_ != null)
               {
                  if(!_loc2_.isReady)
                  {
                     if(_loc3_.indexOf(_loc2_) == -1)
                     {
                        _loc3_.push(_loc2_);
                     }
                  }
               }
            }
         }
         return _loc3_;
      }
      
      private function processPending() : void
      {
         var _loc1_:EffectAssetDownloadLibrary = null;
         while(_SafeStr_7818.length > 0 && _SafeStr_7770.length < 2)
         {
            _loc1_ = _SafeStr_7818.shift();
            _loc1_.startDownloading();
            _SafeStr_7770.push(_loc1_);
         }
      }
      
      private function addToQueue(param1:EffectAssetDownloadLibrary) : void
      {
         if(!param1.isReady && _SafeStr_7818.indexOf(param1) == -1 && _SafeStr_7770.indexOf(param1) == -1)
         {
            _SafeStr_7818.push(param1);
            processPending();
         }
      }
      
      private function onNextDownloadTimeout(param1:Event = null) : void
      {
         processPending();
      }
      
      private function purgeInitDownloadBuffer(param1:Event) : void
      {
         var _loc2_:* = null;
         for each(_loc2_ in _SafeStr_7328)
         {
            loadEffectData(_loc2_[0],_loc2_[1]);
         }
         _SafeStr_7328 = [];
      }
      
      public function get map() : Dictionary
      {
         return _SafeStr_8188;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_5992 = "_-D1S"
 * @identifier _SafeStr_6590 = "_-I1n"
 * @identifier _SafeStr_7104 = "_-J1A"
 * @identifier _SafeStr_7328 = "_-9a"
 * @identifier _SafeStr_7770 = "_-h"
 * @identifier _SafeStr_7818 = "_-W1U"
 * @identifier _SafeStr_8105 = "_-qM"
 * @identifier _SafeStr_8183 = "_-BD"
 * @identifier _SafeStr_8188 = "_-ha"
 * @identifier _SafeStr_8422 = "_-UJ"
 * @identifier _SafeStr_8538 = "_-Qx"
 * @identifier _SafeStr_9317 = "_-614"
 * @identifier _SafeStr_9523 = "_-FH"
 * @identifier _SafeStr_9961 = "_-E13"
 */
