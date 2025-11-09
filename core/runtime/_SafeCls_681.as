package com.sulake.core.runtime
{
   [SecureSWF(rename="true")]
   public class _SafeCls_681 implements _SafeCls_680
   {
      
      public function _SafeCls_681()
      {
         super();
      }
      
      public function logError(param1:String, param2:Boolean, param3:int = -1, param4:Error = null) : void
      {
         _SafeCls_48.log(param1,param4 != null ? param4.getStackTrace() : "");
      }
      
      public function set errorLogger(param1:_SafeCls_49) : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_49 = "_-bU"
 * @identifier _SafeCls_680 = "_-Iu"
 * @identifier _SafeCls_681 = "_-G1R"
 */
