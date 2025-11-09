package com.sulake.habbo.avatar
{
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.habbo.avatar.alias.AssetAliasCollection;
   import flash.display.BitmapData;
   
   public class PlaceholderAvatarImage extends AvatarImage
   {
      
      internal static var _fullImageCache:_SafeCls_58 = new _SafeCls_58();
      
      public function PlaceholderAvatarImage(param1:AvatarStructure, param2:AssetAliasCollection, param3:AvatarFigureContainer, param4:String, param5:EffectAssetDownloadManager)
      {
         super(param1,param2,param3,param4,param5,null);
      }
      
      override public function dispose() : void
      {
         if(!_SafeStr_2472)
         {
            if(_cache)
            {
               _cache.dispose();
               _cache = null;
            }
            _SafeStr_6590 = null;
            _assets = null;
            _SafeStr_6686 = null;
            _SafeStr_2519 = null;
            _SafeStr_7207 = null;
            _SafeStr_2713 = null;
            if(!_SafeStr_7689 && _SafeStr_2940)
            {
               _SafeStr_2940.dispose();
            }
            _SafeStr_2940 = null;
            _SafeStr_7315 = null;
            _SafeStr_2472 = true;
         }
      }
      
      override protected function getFullImage(param1:String) : BitmapData
      {
         return _fullImageCache[param1];
      }
      
      override protected function cacheFullImage(param1:String, param2:BitmapData) : void
      {
         if(_fullImageCache.getValue(param1))
         {
            (_fullImageCache.getValue(param1) as BitmapData).dispose();
            _fullImageCache.remove(param1);
         }
         _fullImageCache[param1] = param2;
      }
      
      override public function appendAction(param1:String, ... rest) : Boolean
      {
         var _loc3_:String = null;
         if(rest != null && rest.length > 0)
         {
            _loc3_ = rest[0];
         }
         switch(param1)
         {
            case "posture":
               switch(_loc3_)
               {
                  case "lay":
                  case "mv":
                  case "std":
                  case "swim":
                  case "float":
                  case "sit":
                     super.appendAction.apply(null,[param1].concat(rest));
               }
               break;
            case "fx":
            case "dance":
            case "wave":
            case "sign":
            case "cri":
            case "usei":
            case "blow":
               super.addActionData.apply(null,[param1].concat(rest));
         }
         return true;
      }
      
      override public function isPlaceholder() : Boolean
      {
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_2519 = "_-81N"
 * @identifier _SafeStr_2713 = "_-G2Z"
 * @identifier _SafeStr_2940 = "_-41T"
 * @identifier _SafeStr_6590 = "_-I1n"
 * @identifier _SafeStr_6686 = "_-k1P"
 * @identifier _SafeStr_7207 = "_-E1O"
 * @identifier _SafeStr_7315 = "_-227"
 * @identifier _SafeStr_7689 = "_-Y1i"
 */
