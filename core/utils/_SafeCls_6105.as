package com.sulake.core.utils
{
   import flash.system.Capabilities;
   
   public class _SafeCls_6105
   {
      
      private static var _SafeStr_3362:int;
      
      private static var _SafeStr_9510:int;
      
      private static var _SafeStr_9943:Boolean;
      
      public function _SafeCls_6105()
      {
         super();
      }
      
      public static function isVersionAtLeast(param1:int, param2:int) : Boolean
      {
         if(param1 < _SafeCls_6105.majorVersion)
         {
            return true;
         }
         if(param1 == _SafeCls_6105.majorVersion && param2 <= _SafeCls_6105.minorVersion)
         {
            return true;
         }
         return false;
      }
      
      public static function get majorVersion() : int
      {
         parseVersion();
         return _SafeStr_3362;
      }
      
      public static function get minorVersion() : int
      {
         parseVersion();
         return _SafeStr_9510;
      }
      
      private static function parseVersion() : void
      {
         if(_SafeStr_9943)
         {
            return;
         }
         var _loc2_:Array = Capabilities.version.split(" ");
         var _loc3_:Array = _loc2_[1].split(",");
         var _loc1_:int = int(_loc3_.length);
         _SafeStr_3362 = _loc1_ >= 1 ? parseInt(_loc3_[0]) : 0;
         _SafeStr_9510 = _loc1_ >= 2 ? parseInt(_loc3_[1]) : 0;
         _SafeStr_9943 = true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6105 = "_-TR"
 * @identifier _SafeStr_3362 = "_-62N"
 * @identifier _SafeStr_9510 = "_-9L"
 * @identifier _SafeStr_9943 = "_-Yc"
 */
