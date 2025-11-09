package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.core.utils._SafeCls_58;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1876 implements IMessageParser
   {
      
      private var _SafeStr_2285:_SafeCls_58;
      
      private var _SafeStr_2278:_SafeCls_58;
      
      public function _SafeCls_1876()
      {
         super();
      }
      
      public function get urgentData() : _SafeCls_58
      {
         return _SafeStr_2285;
      }
      
      public function get normalData() : _SafeCls_58
      {
         return _SafeStr_2278;
      }
      
      public function flush() : Boolean
      {
         if(_SafeStr_2285 != null)
         {
            _SafeStr_2285.dispose();
         }
         _SafeStr_2285 = null;
         if(_SafeStr_2278 != null)
         {
            _SafeStr_2278.dispose();
         }
         _SafeStr_2278 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2285 = new _SafeCls_58();
         _SafeStr_2278 = new _SafeCls_58();
         var _loc3_:int = param1.readInteger();
         var _loc4_:int = 0;
         _loc3_ = param1.readInteger();
         _loc4_ = 0;
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_1876 = "_-I2p"
 * @identifier _SafeStr_2278 = "_-q1U"
 * @identifier _SafeStr_2285 = "_-E2m"
 */
