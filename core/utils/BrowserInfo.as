package com.sulake.core.utils
{
   public class BrowserInfo
   {
      
      public static const _SafeStr_4133:String = "win";
      
      public static const MAC_PLATFORM:String = "mac";
      
      public static const SAFARI_AGENT:String = "safari";
      
      public static const _SafeStr_3927:String = "opera";
      
      public static const IE_AGENT:String = "msie";
      
      public static const MOZILLA_AGENT:String = "mozilla";
      
      public static const CHROME_AGENT:String = "chrome";
      
      private var _SafeStr_3725:String = "undefined";
      
      private var _SafeStr_3458:String = "undefined";
      
      private var _SafeStr_3311:String = "undefined";
      
      public function BrowserInfo(param1:Object, param2:Object, param3:String)
      {
         super();
         if(!param1 || !param2 || !param3)
         {
            return;
         }
         _SafeStr_3311 = param1.version;
         for(var _loc5_ in param1)
         {
            if(_loc5_ != "version")
            {
               if(param1[_loc5_] == true)
               {
                  _SafeStr_3458 = _loc5_;
                  break;
               }
            }
         }
         for(var _loc4_ in param2)
         {
            if(param2[_loc4_] == true)
            {
               _SafeStr_3725 = _loc4_;
            }
         }
      }
      
      public function get platform() : String
      {
         return _SafeStr_3725;
      }
      
      public function get browser() : String
      {
         return _SafeStr_3458;
      }
      
      public function get version() : String
      {
         return _SafeStr_3311;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_3311 = "_-7x"
 * @identifier _SafeStr_3458 = "_-L2V"
 * @identifier _SafeStr_3725 = "_-xn"
 * @identifier _SafeStr_3927 = "_-72D"
 * @identifier _SafeStr_4133 = "_-v1C"
 */
