package com.sulake.habbo.navigator.cache
{
   import _SafePkg_205._SafeCls_6059;
   
   public class NavigatorCacheEntry
   {
      
      private var _key:String;
      
      private var _SafeStr_9826:_SafeCls_6059;
      
      private var _SafeStr_3454:Number;
      
      private var _SafeStr_9520:Number;
      
      public function NavigatorCacheEntry(param1:String, param2:_SafeCls_6059, param3:Number, param4:Number)
      {
         super();
         _key = param1;
         _SafeStr_9826 = param2;
         _SafeStr_3454 = param3;
         _SafeStr_9520 = param4;
      }
      
      public function hasExpired(param1:Number) : Boolean
      {
         return param1 >= _SafeStr_9520;
      }
      
      public function get key() : String
      {
         return _key;
      }
      
      public function get payload() : _SafeCls_6059
      {
         return _SafeStr_9826;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6059 = "_-V1x"
 * @identifier _SafePkg_205 = "_-Rx"
 * @identifier _SafeStr_3454 = "_-nW"
 * @identifier _SafeStr_9520 = "_-W1V"
 * @identifier _SafeStr_9826 = "_-k1D"
 */
