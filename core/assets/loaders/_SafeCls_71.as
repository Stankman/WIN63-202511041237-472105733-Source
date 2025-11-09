package com.sulake.core.assets.loaders
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime.events.EventDispatcherWrapper;
   import flash.events.Event;
   import flash.events.HTTPStatusEvent;
   
   internal class _SafeCls_71 extends EventDispatcherWrapper implements _SafeCls_47
   {
      
      public static const NONE:uint = 0;
      
      public static const IO_ERROR:uint = 1;
      
      public static const _SafeStr_4212:uint = 2;
      
      protected var _status:int = 0;
      
      protected var _SafeStr_2163:int = 0;
      
      protected var _SafeStr_3487:int = 2;
      
      protected var _SafeStr_2583:uint = 0;
      
      public function _SafeCls_71()
      {
         super();
      }
      
      public function get errorCode() : uint
      {
         return _SafeStr_2583;
      }
      
      protected function loadEventHandler(param1:Event) : void
      {
         switch(param1.type)
         {
            case "httpStatus":
               _status = HTTPStatusEvent(param1).status;
               dispatchEvent(new AssetLoaderEvent("AssetLoaderEventStatus",_status));
               break;
            case "complete":
               dispatchEvent(new AssetLoaderEvent("AssetLoaderEventComplete",_status));
               break;
            case "unload":
               dispatchEvent(new AssetLoaderEvent("AssetLoaderEventUnload",_status));
               break;
            case "open":
               dispatchEvent(new AssetLoaderEvent("AssetLoaderEventOpen",_status));
               break;
            case "progress":
               dispatchEvent(new AssetLoaderEvent("AssetLoaderEventProgress",_status));
               break;
            case "ioError":
               _SafeStr_2583 = 1;
               if(!retry())
               {
                  dispatchEvent(new AssetLoaderEvent("AssetLoaderEventError",_status));
               }
               break;
            case "securityError":
               _SafeStr_2583 = 2;
               if(!retry())
               {
                  dispatchEvent(new AssetLoaderEvent("AssetLoaderEventError",_status));
               }
         }
      }
      
      protected function retry() : Boolean
      {
         return false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_71 = "_-rj"
 * @identifier _SafeStr_2163 = "_-q1e"
 * @identifier _SafeStr_2583 = "_-ui"
 * @identifier _SafeStr_3487 = "_-L1K"
 * @identifier _SafeStr_4212 = "_-7W"
 */
