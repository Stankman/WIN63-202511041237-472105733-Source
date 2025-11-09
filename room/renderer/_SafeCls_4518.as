package com.sulake.room.renderer
{
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime._SafeCls_54;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4518 extends _SafeCls_54 implements IRoomRendererFactory
   {
      
      public function _SafeCls_4518(param1:_SafeCls_65, param2:uint = 0)
      {
         super(param1,param2);
      }
      
      public function createRenderer() : IRoomRenderer
      {
         return new _SafeCls_6067(this);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_65 = "_-g1t"
 * @identifier _SafeCls_4518 = "_-91D"
 * @identifier _SafeCls_6067 = "_-K1D"
 */
