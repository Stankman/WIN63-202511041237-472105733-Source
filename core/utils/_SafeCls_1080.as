package com.sulake.core.utils
{
   import flash.utils.flash_proxy;
   
   use namespace flash_proxy;
   
   public class _SafeCls_1080 extends _SafeCls_58
   {
      
      public function _SafeCls_1080()
      {
         super();
      }
      
      override flash_proxy function setProperty(param1:*, param2:*) : void
      {
         if(hasKey(param1 is QName ? QName(param1).localName : param1))
         {
            throw new Error("Trying to overwrite value in SingleWriteMap - key: " + param1 + ", value: " + param2);
         }
         super.flash_proxy::setProperty(param1,param2);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_1080 = "_-Wa"
 */
