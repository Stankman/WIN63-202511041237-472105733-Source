package com.sulake.habbo.room.object.visualization.furniture
{
   import _SafePkg_2117.JSONDecoder;
   import com.sulake.habbo.room.object.visualization.data.ExtraDataManager;
   import com.sulake.room.object.visualization.IRoomObjectSprite;
   import com.sulake.room.object.visualization.utils.IGraphicAsset;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   
   public class FurnitureExternalImageVisualization extends _SafeCls_6119
   {
      
      private var _SafeStr_10087:Boolean;
      
      private var _SafeStr_2303:String;
      
      private var _SafeStr_9351:String;
      
      private var _SafeStr_2217:String;
      
      private var _SafeStr_8869:Boolean = false;
      
      private var _SafeStr_8327:String = "";
      
      private var _SafeStr_10006:String;
      
      public function FurnitureExternalImageVisualization()
      {
         super();
         hasOutline = true;
      }
      
      override public function setExternalBaseUrls(param1:String, param2:String, param3:Boolean) : void
      {
         _SafeStr_2303 = param1;
         _SafeStr_9351 = param2;
         _SafeStr_10087 = param3;
      }
      
      override protected function getThumbnailURL() : String
      {
         if(!object || _SafeStr_2303 == "disabled" || _SafeStr_2217 == "REJECTED")
         {
            return null;
         }
         if(_SafeStr_2217)
         {
            return _SafeStr_2217;
         }
         var _loc1_:String = object.getModel().getString("furniture_data");
         if(_loc1_ == null)
         {
            return null;
         }
         try
         {
            if(object.getType().indexOf("external_image_wallitem_poster") != -1)
            {
               _SafeStr_8327 = "";
            }
            else
            {
               _SafeStr_8327 = "postcards/selfie/";
            }
            var _loc2_:String = getJsonValue(_loc1_,"id",null);
            var _loc3_:String = getJsonValue(_loc1_,"w","url");
            _loc3_ = buildThumbnailUrl(null,_SafeStr_8327);
         }
         catch(error:Error)
         {
            return null;
         }
         _SafeStr_2217 = null;
         return null;
      }
      
      public function getExternalImageUUID() : String
      {
         return _SafeStr_10006;
      }
      
      private function buildThumbnailUrl(param1:String, param2:String) : String
      {
         if(param1 == "REJECTED")
         {
            return param1;
         }
         if(param1.indexOf("http") != 0)
         {
            param1 = _SafeStr_2303 + param2 + param1;
         }
         param1 = param1.replace(".png","_small.png");
         if(param1.indexOf(".png") == -1)
         {
            param1 += "_small.png";
         }
         return param1;
      }
      
      private function getJsonValue(param1:String, param2:String, param3:String) : String
      {
         var _loc5_:Object = new JSONDecoder(param1,false).getValue();
         var _loc4_:String = _loc5_[param2];
         if(_loc4_ == null && param3 != null)
         {
            _loc4_ = _loc5_[param3];
         }
         return _loc4_;
      }
      
      private function loadExtraData(param1:String) : void
      {
         var _loc3_:String = _SafeStr_9351 + param1;
         var _loc2_:URLLoader = new URLLoader(new URLRequest(_loc3_));
         _loc2_.addEventListener("complete",onExtraDataLoaded);
         _loc2_.addEventListener("ioError",onExtraDataError);
         _SafeStr_8869 = true;
      }
      
      private function onExtraDataError(param1:Event) : void
      {
         _SafeCls_48.log("Extra data failed to load " + param1.toString());
      }
      
      private function onExtraDataLoaded(param1:Event) : void
      {
         var _loc2_:String = URLLoader(param1.target).data;
         if(_loc2_.length == 0)
         {
            return;
         }
         var _loc3_:String = getJsonValue(_loc2_,"w","url");
         _SafeStr_2217 = buildThumbnailUrl(_loc3_,_SafeStr_8327);
      }
      
      public function onUrlFromExtraDataService(param1:String) : void
      {
         _SafeStr_2217 = buildThumbnailUrl(param1,_SafeStr_8327);
      }
      
      public function getExtraDataUrl() : String
      {
         return _SafeStr_9351;
      }
      
      override public function dispose() : void
      {
         ExtraDataManager.furnitureDisposed(this);
         super.dispose();
      }
      
      override public function getImage(param1:int, param2:int) : BitmapData
      {
         if(!assetCollection)
         {
            return new BitmapData(1,1,true,0);
         }
         var _loc3_:String = getFullThumbnailAssetName(param2,32);
         if(assetCollection.getAsset(_loc3_) == null && object)
         {
            _loc3_ = object.getType() + "_icon_a";
         }
         if(assetCollection.getAsset(_loc3_) == null)
         {
            return new BitmapData(1,1,true,0);
         }
         var _loc4_:Object = assetCollection.getAsset(_loc3_).asset.content;
         if(!_loc4_)
         {
            return new BitmapData(1,1,true,0);
         }
         return (_loc4_ as BitmapData).clone();
      }
      
      override protected function getLibraryAssetNameForSprite(param1:IGraphicAsset, param2:IRoomObjectSprite) : String
      {
         return _SafeStr_2217;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_6119 = "_-r7"
 * @identifier _SafePkg_2117 = "_-ir"
 * @identifier _SafeStr_2217 = "_-ot"
 * @identifier _SafeStr_2303 = "_-D2F"
 * @identifier _SafeStr_8327 = "_-A2e"
 * @identifier _SafeStr_8869 = "_-hr"
 * @identifier _SafeStr_9351 = "_-Ju"
 * @identifier _SafeStr_10006 = "_-o8"
 * @identifier _SafeStr_10087 = "_-m3"
 */
