package com.sulake.room.renderer.cache
{
   [SecureSWF(rename="true")]
   public class _SafeCls_6363
   {
      
      private var _SafeStr_2599:int;
      
      private var _SafeStr_2734:_SafeCls_6320 = null;
      
      private var _SafeStr_6664:_SafeCls_6358 = null;
      
      public function _SafeCls_6363(param1:String)
      {
         super();
         _SafeStr_2734 = new _SafeCls_6320(param1);
         _SafeStr_6664 = new _SafeCls_6358();
      }
      
      public function get location() : _SafeCls_6320
      {
         return _SafeStr_2734;
      }
      
      public function get sprites() : _SafeCls_6358
      {
         return _SafeStr_6664;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_2734 != null)
         {
            _SafeStr_2734.dispose();
            _SafeStr_2734 = null;
         }
         if(_SafeStr_6664 != null)
         {
            _SafeStr_6664.dispose();
            _SafeStr_6664 = null;
         }
      }
      
      public function set objectId(param1:int) : void
      {
         _SafeStr_2599 = param1;
      }
      
      public function get objectId() : int
      {
         return _SafeStr_2599;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6320 = "_-yj"
 * @identifier _SafeCls_6358 = "_-K1t"
 * @identifier _SafeCls_6363 = "_-E2s"
 * @identifier _SafeStr_2599 = "_-b1d"
 * @identifier _SafeStr_2734 = "_-11y"
 * @identifier _SafeStr_6664 = "_-62R"
 */
