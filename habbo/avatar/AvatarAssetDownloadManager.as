package com.sulake.habbo.avatar
{
   import com.sulake.core.assets.AssetLoaderStruct;
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime.events.EventDispatcherWrapper;
   import com.sulake.habbo.avatar.events.LibraryLoadedEvent;
   import com.sulake.habbo.avatar.structure._SafeCls_5976;
   import com.sulake.habbo.avatar.structure.figure.FigurePart;
   import com.sulake.habbo.avatar.structure.figure.ISetType;
   import com.sulake.habbo.avatar.structure.figure._SafeCls_6039;
   import com.sulake.habbo.utils.HabboWebTools;
   import flash.events.Event;
   import flash.net.URLRequest;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   
   public class AvatarAssetDownloadManager extends EventDispatcherWrapper
   {
      
      public static const LIBRARY_LOADED:String = "LIBRARY_LOADED";
      
      private static const LIB_BODY:String = "hh_human_body";
      
      private static const LIB_ITEMS:String = "hh_human_item";
      
      private static const LIB_AVATAR_EDITOR:String = "hh_avatar_editor";
      
      private var _SafeStr_2590:_SafeCls_4302;
      
      private var _SafeStr_7035:Dictionary;
      
      private var _SafeStr_8046:Dictionary;
      
      private var _assets:_SafeCls_55;
      
      private var _SafeStr_7808:Dictionary;
      
      private var _listeners:Dictionary;
      
      private var _SafeStr_6590:AvatarStructure;
      
      private var _SafeStr_9961:String;
      
      private var _SafeStr_8105:String;
      
      private var _SafeStr_9317:Boolean;
      
      private var _SafeStr_8538:int = 3;
      
      private var _SafeStr_7104:AssetLoaderStruct;
      
      private var _downloadShiftTimer:Timer;
      
      private var _SafeStr_7328:Array;
      
      private var _SafeStr_7818:Array;
      
      private var _SafeStr_7770:Array;
      
      private const DOWNLOAD_TIMEOUT:int = 100;
      
      private var _SafeStr_9878:int = 6;
      
      private var _SafeStr_9523:String;
      
      private var _SafeStr_8183:Array = ["hh_human_body","hh_human_item"];
      
      public function AvatarAssetDownloadManager(param1:_SafeCls_4302, param2:_SafeCls_55, param3:String, param4:String, param5:AvatarStructure, param6:String)
      {
         super();
         _SafeStr_2590 = param1;
         _SafeStr_7035 = new Dictionary();
         _SafeStr_8046 = new Dictionary();
         _assets = param2;
         _SafeStr_6590 = param5;
         _SafeStr_7808 = new Dictionary();
         _SafeStr_9961 = param4;
         _SafeStr_8105 = param3;
         _SafeStr_9523 = param6;
         _listeners = new Dictionary();
         _SafeStr_7328 = [];
         _SafeStr_7818 = [];
         _SafeStr_7770 = [];
         if(param4 && param4.indexOf("//rumba.sulake.com") > 0)
         {
            _SafeStr_9878 = 16;
         }
         _SafeStr_6590.renderManager.events.addEventListener("AVATAR_RENDER_READY",purgeInitDownloadBuffer);
         var _loc7_:URLRequest = new URLRequest(param3);
         var _loc9_:IAsset = _assets.getAssetByName("figuremap");
         if(_loc9_ == null)
         {
            _SafeStr_7104 = _assets.loadAssetFromFile("figuremap",_loc7_,"text/xml");
            addMapLoaderEventListeners();
         }
         else
         {
            var _loc10_:XmlAsset = _assets.getAssetByName("figuremap") as XmlAsset;
            var _loc8_:XML = (_loc10_.content as XML).copy();
            loadFigureMapData(null);
         }
         _downloadShiftTimer = new Timer(100,1);
         _downloadShiftTimer.addEventListener("timerComplete",onNextDownloadTimeout);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _SafeStr_8046 = null;
         _assets = null;
         _SafeStr_7808 = null;
         _listeners = null;
         if(_SafeStr_6590.renderManager)
         {
            _SafeStr_6590.renderManager.events.removeEventListener("AVATAR_RENDER_READY",purgeInitDownloadBuffer);
         }
         _SafeStr_6590 = null;
         _SafeStr_7818 = null;
         _SafeStr_7328 = null;
         if(_downloadShiftTimer)
         {
            _downloadShiftTimer.stop();
            _downloadShiftTimer = null;
         }
         if(_SafeStr_7104)
         {
            removeMapLoaderEventListeners();
            _SafeStr_7104 = null;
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
      
      private function onConfigurationError(param1:Event) : void
      {
         if(disposed)
         {
            return;
         }
         _SafeStr_8538 = _SafeStr_8538 - 1;
         if(_SafeStr_8538 <= 0)
         {
            HabboWebTools.logEventLog("Figuremap download error " + _SafeStr_8105);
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
            _SafeStr_7104 = _assets.loadAssetFromFile("figuremap",null,"text/xml");
            addMapLoaderEventListeners();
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
         loadFigureMapData(_loc2_);
      }
      
      private function loadFigureMapData(param1:XML) : void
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
      
      public function loadMandatoryLibs() : void
      {
         var _loc2_:AvatarAssetDownloadLibrary = null;
         var _loc1_:Array = _SafeStr_8183.slice();
         for each(var _loc3_ in _loc1_)
         {
            _loc2_ = _SafeStr_7035[_loc3_];
            if(_loc2_)
            {
               _loc2_.isMandatory = true;
               addToQueue(_loc2_);
            }
            else
            {
               _SafeCls_48.log("Missing mandatory library: " + _loc3_);
            }
         }
         _downloadShiftTimer.start();
      }
      
      private function purgeInitDownloadBuffer(param1:Event) : void
      {
         var _loc2_:* = null;
         for each(_loc2_ in _SafeStr_7328)
         {
            loadFigureSetData(_loc2_[0],_loc2_[1]);
         }
         _SafeStr_7328 = [];
      }
      
      private function generateMap(param1:XML) : void
      {
         var _loc2_:AvatarAssetDownloadLibrary = null;
         var _loc3_:String = null;
         var _loc6_:Array = null;
         for each(var _loc5_ in param1.lib)
         {
            _loc2_ = new AvatarAssetDownloadLibrary(_loc5_.@id,_loc5_.@revision,_SafeStr_9961,_assets,_SafeStr_9523);
            _loc2_.addEventListener("complete",libraryComplete);
            _SafeStr_7035[_loc2_.libraryName] = _loc2_;
            for each(var _loc4_ in _loc5_.part)
            {
               _loc3_ = _loc4_.@type + ":" + _loc4_.@id;
               _loc6_ = _SafeStr_8046[_loc3_];
               if(_loc6_ == null)
               {
                  _loc6_ = [];
               }
               _loc6_.push(_loc2_);
               _SafeStr_8046[_loc3_] = _loc6_;
            }
         }
      }
      
      public function isReady(param1:_SafeCls_6023) : Boolean
      {
         if(!_SafeStr_9317 || !_SafeStr_6590.renderManager.isReady)
         {
            return false;
         }
         var _loc2_:Array = getLibsToDownload(param1);
         return _loc2_.length == 0;
      }
      
      public function loadFigureSetData(param1:_SafeCls_6023, param2:_SafeCls_4502) : void
      {
         var _loc5_:Array = null;
         if(!_SafeStr_9317 || !_SafeStr_6590.renderManager.isReady)
         {
            _SafeStr_7328.push([param1,param2]);
            return;
         }
         var _loc6_:String = param1.getFigureString();
         var _loc4_:Array = getLibsToDownload(param1);
         if(_loc4_.length > 0)
         {
            if(param2 && !param2.disposed)
            {
               _loc5_ = _listeners[_loc6_];
               if(_loc5_ == null)
               {
                  _loc5_ = [];
               }
               _loc5_.push(param2);
               _listeners[_loc6_] = _loc5_;
            }
            _SafeStr_7808[_loc6_] = _loc4_;
            for each(var _loc3_ in _loc4_)
            {
               addToQueue(_loc3_);
            }
            _downloadShiftTimer.start();
         }
         else if(param2 != null && !param2.disposed)
         {
            param2.avatarImageReady(_loc6_);
         }
      }
      
      private function libraryComplete(param1:Event) : void
      {
         var _loc10_:String = null;
         var _loc4_:Array = null;
         var _loc12_:Boolean = false;
         var _loc5_:Array = null;
         var _loc8_:AvatarAssetDownloadLibrary = null;
         var _loc9_:int = 0;
         if(disposed)
         {
            return;
         }
         var _loc11_:Array = [];
         for(_loc10_ in _SafeStr_7808)
         {
            _loc12_ = true;
            _loc4_ = _SafeStr_7808[_loc10_];
            for each(var _loc3_ in _loc4_)
            {
               if(!_loc3_.isReady)
               {
                  _loc12_ = false;
                  break;
               }
            }
            if(_loc12_)
            {
               _loc11_.push(_loc10_);
               _loc5_ = _listeners[_loc10_];
               for each(var _loc7_ in _loc5_)
               {
                  if(_loc7_ != null && !_loc7_.disposed)
                  {
                     _loc7_.avatarImageReady(_loc10_);
                  }
               }
               delete _listeners[_loc10_];
            }
         }
         for each(_loc10_ in _loc11_)
         {
            delete _SafeStr_7808[_loc10_];
         }
         var _loc6_:String = (param1.target as AvatarAssetDownloadLibrary).libraryName;
         var _loc2_:int = int(_SafeStr_8183.indexOf(_loc6_));
         if(_loc2_ != -1)
         {
            _SafeStr_8183.splice(_loc2_,1);
            if(_SafeStr_8183.length == 0)
            {
               _SafeStr_2590.onMandatoryLibrariesReady();
            }
         }
         _loc9_ = 0;
         while(_loc9_ < _SafeStr_7770.length)
         {
            _loc8_ = _SafeStr_7770[_loc9_];
            if(_loc8_.libraryName == _loc6_)
            {
               _SafeStr_7770.splice(_loc9_,1);
            }
            _loc9_++;
         }
         if(_loc11_.length > 0)
         {
            dispatchEvent(new LibraryLoadedEvent("LIBRARY_LOADED",_loc6_));
         }
         _downloadShiftTimer.start();
      }
      
      public function isMissingMandatoryLibs() : Boolean
      {
         return _SafeStr_8183.length > 0;
      }
      
      private function getLibsToDownload(param1:_SafeCls_6023) : Array
      {
         var _loc12_:ISetType = null;
         var _loc8_:Array = [];
         if(!_SafeStr_6590)
         {
            return _loc8_;
         }
         if(!param1)
         {
            return _loc8_;
         }
         var _loc2_:_SafeCls_5976 = _SafeStr_6590.figureData;
         if(!_loc2_)
         {
            return _loc8_;
         }
         var _loc10_:Array = param1.getPartTypeIds();
         for each(var _loc6_ in _loc10_)
         {
            _loc12_ = _loc2_.getSetType(_loc6_);
            if(_loc12_)
            {
               var _loc7_:int = param1.getPartSetId(_loc6_);
               var _loc5_:_SafeCls_6039 = _loc12_.getPartSet(0);
               if(_loc5_)
               {
                  for each(var _loc9_ in null.parts)
                  {
                     var _loc11_:String = _loc9_.type + ":" + _loc9_.id;
                     var _loc4_:Array = _SafeStr_8046[null];
                     if(_loc4_ != null)
                     {
                        for each(var _loc3_ in null)
                        {
                           if(_loc3_ != null)
                           {
                              if(!_loc3_.isReady)
                              {
                                 if(_loc8_.indexOf(_loc3_) == -1)
                                 {
                                    _loc8_.push(_loc3_);
                                 }
                              }
                           }
                        }
                     }
                  }
               }
            }
         }
         return _loc8_;
      }
      
      private function processPending() : void
      {
         var _loc1_:AvatarAssetDownloadLibrary = null;
         while(_SafeStr_7818.length > 0 && _SafeStr_7770.length < _SafeStr_9878)
         {
            _loc1_ = _SafeStr_7818.shift();
            _SafeStr_7770.push(_loc1_);
            _loc1_.startDownloading();
         }
      }
      
      private function addToQueue(param1:AvatarAssetDownloadLibrary) : void
      {
         if(!param1.isReady && _SafeStr_7818.indexOf(param1) == -1 && _SafeStr_7770.indexOf(param1) == -1)
         {
            _SafeStr_7818.push(param1);
         }
      }
      
      private function onNextDownloadTimeout(param1:Event = null) : void
      {
         processPending();
      }
      
      public function purge() : void
      {
         for each(var _loc1_ in _SafeStr_7035)
         {
            if(_loc1_.isReady && !_loc1_.isMandatory)
            {
               _loc1_.purge();
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4302 = "_-1p"
 * @identifier _SafeCls_4502 = "_-MO"
 * @identifier _SafeCls_5976 = "_-M1T"
 * @identifier _SafeCls_6023 = "_-c17"
 * @identifier _SafeCls_6039 = "_-BW"
 * @identifier _SafeStr_2590 = "_-H1t"
 * @identifier _SafeStr_6590 = "_-I1n"
 * @identifier _SafeStr_7035 = "_-72r"
 * @identifier _SafeStr_7104 = "_-J1A"
 * @identifier _SafeStr_7328 = "_-9a"
 * @identifier _SafeStr_7770 = "_-h"
 * @identifier _SafeStr_7808 = "_-3"
 * @identifier _SafeStr_7818 = "_-W1U"
 * @identifier _SafeStr_8046 = "_-B1B"
 * @identifier _SafeStr_8105 = "_-qM"
 * @identifier _SafeStr_8183 = "_-BD"
 * @identifier _SafeStr_8538 = "_-Qx"
 * @identifier _SafeStr_9317 = "_-614"
 * @identifier _SafeStr_9523 = "_-FH"
 * @identifier _SafeStr_9878 = "_-jB"
 * @identifier _SafeStr_9961 = "_-E13"
 */
