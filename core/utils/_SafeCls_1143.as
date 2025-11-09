package com.sulake.core.utils
{
   public class _SafeCls_1143
   {
      
      private static var _SafeStr_2680:_SafeCls_58 = new _SafeCls_58();
      
      public function _SafeCls_1143()
      {
         super();
      }
      
      public static function _SafeStr_2484(param1:String) : Object
      {
         return _SafeStr_2680[param1];
      }
      
      public static function assign(param1:String, param2:Object) : Object
      {
         return _SafeStr_2680[param1] = param2;
      }
      
      public static function remove(param1:String) : Object
      {
         return _SafeStr_2680.remove(param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_1143 = "_-jr"
 * @identifier _SafeStr_2484 = "get"
 * @identifier _SafeStr_2680 = "_-V1i"
 */
