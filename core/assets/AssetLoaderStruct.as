package com.sulake.core.assets
{
   import com.sulake.core.assets.loaders._SafeCls_70;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime.events.EventDispatcherWrapper;
   
   public class AssetLoaderStruct extends EventDispatcherWrapper implements _SafeCls_47
   {
      
      private var _SafeStr_2277:_SafeCls_70;
      
      private var _assetName:String;
      
      public function AssetLoaderStruct(param1:String, param2:_SafeCls_70)
      {
         super();
         _assetName = param1;
         _SafeStr_2277 = param2;
      }
      
      public function get assetName() : String
      {
         return _assetName;
      }
      
      public function get assetLoader() : _SafeCls_70
      {
         return _SafeStr_2277;
      }
      
      override public function dispose() : void
      {
         if(!disposed)
         {
            if(_SafeStr_2277 != null)
            {
               if(!_SafeStr_2277.disposed)
               {
                  _SafeStr_2277.dispose();
                  _SafeStr_2277 = null;
               }
            }
            super.dispose();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_70 = "_-I1R"
 * @identifier _SafeStr_2277 = "_-Tx"
 */
