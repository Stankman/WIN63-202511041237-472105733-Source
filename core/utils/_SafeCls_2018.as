package com.sulake.core.utils
{
   import flash.system.Capabilities;
   
   public class _SafeCls_2018
   {
      
      private static var _SafeStr_3362:int;
      
      private static var _SafeStr_3230:int;
      
      private static var _SafeStr_3456:String;
      
      init();
      
      public function _SafeCls_2018()
      {
         super();
      }
      
      public static function get majorVersion() : int
      {
         return _SafeStr_3362;
      }
      
      public static function get majorRevision() : int
      {
         return _SafeStr_3230;
      }
      
      public static function get operatingSystem() : String
      {
         return _SafeStr_3456;
      }
      
      private static function init() : void
      {
         var _loc1_:String = Capabilities.version;
         var _loc3_:Array = _loc1_.split(" ");
         var _loc2_:Array = _loc3_[1].split(",");
         _SafeStr_3456 = _loc3_[0];
         _SafeStr_3362 = parseInt(_loc2_[0]);
         _SafeStr_3230 = parseInt(_loc2_[1]);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2018 = "_-h1d"
 * @identifier _SafeStr_3230 = "_-I2V"
 * @identifier _SafeStr_3362 = "_-62N"
 * @identifier _SafeStr_3456 = "_-a1C"
 */
