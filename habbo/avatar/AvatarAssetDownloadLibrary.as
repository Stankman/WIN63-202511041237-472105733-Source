package com.sulake.habbo.avatar
{
   import com.sulake.core._SafeCls_114;
   import com.sulake.core.assets.AssetLibraryCollection;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime.events.EventDispatcherWrapper;
   import com.sulake.core.utils._SafeCls_77;
   import com.sulake.core.utils._SafeCls_73;
   import flash.events.Event;
   import flash.net.URLRequest;
   
   public class AvatarAssetDownloadLibrary extends EventDispatcherWrapper
   {
      
      private static var STATE_IDLE:int = 0;
      
      private static var STATE_DOWNLOADING:int = 1;
      
      private static var STATE_READY:int = 2;
      
      private var _SafeStr_2288:int;
      
      private var _libraryName:String;
      
      private var _SafeStr_9638:String;
      
      private var _downloadUrl:String;
      
      private var _assets:_SafeCls_55;
      
      private var _SafeStr_7411:Boolean;
      
      public function AvatarAssetDownloadLibrary(param1:String, param2:String, param3:String, param4:_SafeCls_55, param5:String)
      {
         super();
         _SafeStr_2288 = STATE_IDLE;
         _assets = param4;
         _libraryName = param1;
         _SafeStr_9638 = param2;
         _downloadUrl = param3 + param5;
         _downloadUrl = _downloadUrl.replace("%libname%",_libraryName);
         _downloadUrl = _downloadUrl.replace("%revision%",_SafeStr_9638);
         var _loc6_:AssetLibraryCollection = _assets as AssetLibraryCollection;
         var _loc7_:_SafeCls_55 = _loc6_.getAssetLibraryByUrl(_libraryName + ".swf");
         if(_loc7_ != null)
         {
            _SafeStr_2288 = STATE_READY;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
      
      public function startDownloading() : void
      {
         _SafeStr_2288 = STATE_DOWNLOADING;
         var _loc1_:URLRequest = new URLRequest(_downloadUrl);
         var _loc2_:_SafeCls_73 = new _SafeCls_73();
         _assets.loadFromFile(_loc2_,true);
         _loc2_.addEventListener("LIBRARY_LOADER_EVENT_COMPLETE",onLoaderComplete);
         _loc2_.addEventListener("LIBRARY_LOADER_EVENT_ERROR",onLoaderError);
         _loc2_.load(_loc1_);
      }
      
      private function onLoaderError(param1:_SafeCls_77) : void
      {
         _SafeStr_2288 = STATE_READY;
         var _loc2_:_SafeCls_73 = param1.target as _SafeCls_73;
         _loc2_.removeEventListener("LIBRARY_LOADER_EVENT_COMPLETE",onLoaderComplete);
         _loc2_.removeEventListener("LIBRARY_LOADER_EVENT_ERROR",onLoaderError);
         _SafeCls_114.error("Could not load avatar asset library " + _libraryName + " from URL " + _downloadUrl + " HTTP status " + param1.status + " bytes loaded " + param1.bytesLoaded + "/" + param1.bytesTotal,false,2);
         dispatchEvent(new Event("complete"));
      }
      
      private function onLoaderComplete(param1:Event) : void
      {
         var _loc2_:_SafeCls_73 = param1.target as _SafeCls_73;
         _loc2_.removeEventListener("LIBRARY_LOADER_EVENT_COMPLETE",onLoaderComplete);
         _loc2_.removeEventListener("LIBRARY_LOADER_EVENT_ERROR",onLoaderError);
         _SafeStr_2288 = STATE_READY;
         dispatchEvent(new Event("complete"));
      }
      
      public function get libraryName() : String
      {
         return _libraryName;
      }
      
      public function get isReady() : Boolean
      {
         return _SafeStr_2288 == STATE_READY;
      }
      
      public function purge() : void
      {
         var _loc1_:AssetLibraryCollection = _assets as AssetLibraryCollection;
         if(!_loc1_)
         {
            return;
         }
         var _loc2_:_SafeCls_55 = _loc1_.getAssetLibraryByUrl(_downloadUrl);
         if(_loc2_)
         {
            _loc1_.removeAssetLibrary(_loc2_);
            _loc2_.dispose();
            _SafeStr_2288 = STATE_IDLE;
         }
      }
      
      public function get isMandatory() : Boolean
      {
         return _SafeStr_7411;
      }
      
      public function set isMandatory(param1:Boolean) : void
      {
         _SafeStr_7411 = param1;
      }
      
      public function toString() : String
      {
         var _loc1_:String = _libraryName;
         return _loc1_ + (isReady ? "[x]" : "[ ]");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_73 = "_-ry"
 * @identifier _SafeCls_77 = "_-DI"
 * @identifier _SafeCls_114 = "_-527"
 * @identifier _SafeStr_2288 = "_-6c"
 * @identifier _SafeStr_7411 = "_-41U"
 * @identifier _SafeStr_9638 = "_-41g"
 */
