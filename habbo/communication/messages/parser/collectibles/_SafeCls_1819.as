package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1819 implements IMessageParser
   {
      
      private var _SafeStr_2353:Vector.<_SafeCls_1980> = new Vector.<_SafeCls_1980>(0);
      
      public function _SafeCls_1819()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2353 = new Vector.<_SafeCls_1980>(0);
         return false;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_2353.push(new _SafeCls_1980(param1));
            _loc3_++;
         }
         return true;
      }
      
      public function hasData() : Boolean
      {
         return _SafeStr_2353.length > 0;
      }
      
      public function get collectibleProductItems() : Vector.<_SafeCls_1980>
      {
         return _SafeStr_2353;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1819 = "_-E2E"
 * @identifier _SafeCls_1980 = "_-D1a"
 * @identifier _SafeStr_2353 = "_-mb"
 */
