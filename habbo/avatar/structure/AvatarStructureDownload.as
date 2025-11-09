package com.sulake.habbo.avatar.structure
{
   import com.sulake.core._SafeCls_114;
   import com.sulake.core.assets.AssetLoaderStruct;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime.events.EventDispatcherWrapper;
   import com.sulake.habbo.utils.HabboWebTools;
   import flash.events.Event;
   import flash.net.URLRequest;
   
   public class AvatarStructureDownload extends EventDispatcherWrapper
   {
      
      public static const STRUCTURE_DONE:String = "AVATAR_STRUCTURE_DONE";
      
      private var _SafeStr_9714:IStructureData;
      
      public function AvatarStructureDownload(param1:_SafeCls_55, param2:String, param3:IStructureData)
      {
         super();
         _SafeStr_9714 = param3;
         if(param1.hasAsset(param2))
         {
            _SafeCls_48.log("[AvatarStructureDownload] reload data for url: " + param2);
         }
         var _loc4_:URLRequest = new URLRequest(param2);
         var _loc5_:AssetLoaderStruct = param1.loadAssetFromFile(param2,_loc4_,"text/plain");
         _loc5_.addEventListener("AssetLoaderEventComplete",onDataComplete);
         _loc5_.addEventListener("AssetLoaderEventError",onDataFailed);
      }
      
      private function onDataComplete(param1:Event) : void
      {
         var _loc2_:String = null;
         var _loc4_:XML = null;
         var _loc3_:AssetLoaderStruct = param1.target as AssetLoaderStruct;
         if(_loc3_ == null || _loc3_.assetLoader == null)
         {
            return;
         }
         try
         {
            _loc2_ = _loc3_.assetLoader.content as String;
            if(_loc2_ == null || _loc2_.length == 0)
            {
               _SafeCls_114.error("Could not load avatar structure, got empty data from URL " + _loc3_.assetLoader.url + " data length = " + _loc2_.length + ".",false,1);
            }
            _loc4_ = new XML(_loc2_);
         }
         catch(e:Error)
         {
            _SafeCls_48.log("[AvatarStructureDownload] Error: " + e.message);
            return;
         }
         if(_loc4_ == null)
         {
            _SafeCls_48.log("[AvatarStructureDownload] XML error: " + _loc3_ + " not valid XML");
            return;
         }
         _SafeStr_9714.appendXML(_loc4_);
         dispatchEvent(new Event("AVATAR_STRUCTURE_DONE"));
      }
      
      private function onDataFailed(param1:Event) : void
      {
         var _loc2_:AssetLoaderStruct = param1.target as AssetLoaderStruct;
         var _loc3_:String = "";
         if(_loc2_ != null && _loc2_.assetLoader != null)
         {
            _loc3_ = _loc2_.assetLoader.url;
         }
         HabboWebTools.logEventLog("figurepartlist download error " + _loc3_);
         _SafeCls_114.error("Could not load avatar structure. Failed to get data from URL " + _loc3_,true,1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_114 = "_-527"
 * @identifier _SafeStr_9714 = "_-92y"
 */
