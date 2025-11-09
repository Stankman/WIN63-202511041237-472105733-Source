package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1481 implements IMessageParser
   {
      
      private var _SafeStr_2288:*;
      
      private var _SafeStr_2523:int;
      
      private var _SafeStr_2789:_SafeCls_2006;
      
      public function _SafeCls_1481()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2288 = -1;
         _SafeStr_2523 = -1;
         _SafeStr_2789 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2288 = param1.readShort();
         _SafeStr_2523 = param1.readInteger();
         _SafeStr_2789 = new _SafeCls_2006(param1);
         return true;
      }
      
      public function get start() : Boolean
      {
         return _SafeStr_2288 == 0;
      }
      
      public function get finish() : Boolean
      {
         return _SafeStr_2288 == 1;
      }
      
      public function get state() : *
      {
         return _SafeStr_2288;
      }
      
      public function get openerAvatarId() : int
      {
         return _SafeStr_2523;
      }
      
      public function get reward() : _SafeCls_2006
      {
         return _SafeStr_2789;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1481 = "_-x1v"
 * @identifier _SafeCls_2006 = "_-Vx"
 * @identifier _SafeStr_2288 = "_-6c"
 * @identifier _SafeStr_2523 = "_-B1n"
 * @identifier _SafeStr_2789 = "_-92P"
 */
