package com.sulake.habbo.navigator.mainview
{
   import com.sulake.core.assets.AssetLoaderStruct;
   import com.sulake.core.assets.loaders.AssetLoaderEvent;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.habbo.navigator._SafeCls_4297;
   import flash.display.BitmapData;
   import flash.net.URLRequest;
   
   public class OfficialRoomImageLoader implements _SafeCls_47
   {
      
      private var _navigator:_SafeCls_4297;
      
      private var _SafeStr_3072:String;
      
      private var _SafeStr_2217:String;
      
      private var _SafeStr_7256:_SafeCls_6139;
      
      private var _disposed:Boolean;
      
      public function OfficialRoomImageLoader(param1:_SafeCls_4297, param2:String, param3:_SafeCls_6139)
      {
         super();
         _navigator = param1;
         _SafeStr_3072 = param2;
         _SafeStr_7256 = param3;
         var _loc4_:String = _navigator.getProperty("image.library.url");
         _SafeStr_2217 = _loc4_ + _SafeStr_3072;
         _SafeCls_48.log("[OFFICIAL ROOM ICON IMAGE DOWNLOADER] : " + _SafeStr_2217);
      }
      
      public function startLoad() : void
      {
         var _loc1_:URLRequest = null;
         var _loc2_:AssetLoaderStruct = null;
         if(_navigator.assets.hasAsset(_SafeStr_3072))
         {
            setImage();
         }
         else
         {
            _loc1_ = new URLRequest(_SafeStr_2217);
            _loc2_ = _navigator.assets.loadAssetFromFile(_SafeStr_3072,_loc1_,"image/gif");
            _loc2_.addEventListener("AssetLoaderEventComplete",onImageReady);
            _loc2_.addEventListener("AssetLoaderEventError",onLoadError);
         }
      }
      
      private function onImageReady(param1:AssetLoaderEvent) : void
      {
         if(_disposed)
         {
            return;
         }
         var _loc2_:AssetLoaderStruct = param1.target as AssetLoaderStruct;
         if(_loc2_ == null)
         {
            _SafeCls_48.log("Loading pic from url: " + _SafeStr_2217 + " failed. loaderStruct == null");
            return;
         }
         setImage();
      }
      
      private function setImage() : void
      {
         var _loc1_:BitmapData = null;
         if(_navigator && !_navigator.disposed && _SafeStr_7256 && !_SafeStr_7256.disposed)
         {
            _loc1_ = _navigator.getButtonImage(_SafeStr_3072,"");
            if(_loc1_)
            {
               _SafeStr_7256.disposesBitmap = false;
               _SafeStr_7256.bitmap = _loc1_;
               _SafeStr_7256.width = _loc1_.width;
               _SafeStr_7256.height = _loc1_.height;
               _SafeStr_7256.visible = true;
            }
            else
            {
               _SafeCls_48.log("OfficialRoomImageLoader - Image not found: " + _SafeStr_3072);
            }
         }
         dispose();
      }
      
      private function onLoadError(param1:AssetLoaderEvent) : void
      {
         _SafeCls_48.log("Error loading image: " + _SafeStr_2217 + ", " + param1);
         dispose();
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         _SafeStr_7256 = null;
         _navigator = null;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_4297 = "_-AX"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_2217 = "_-ot"
 * @identifier _SafeStr_3072 = "_-C1e"
 * @identifier _SafeStr_7256 = "_-PA"
 */
