package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1769 implements IMessageParser
   {
      
      public static const _SafeStr_4110:int = 0;
      
      public static const _SafeStr_3963:int = 1;
      
      public static const _SafeStr_4037:int = 2;
      
      public static const _SafeStr_4283:int = 3;
      
      public static const _SafeStr_3988:int = 4;
      
      public static const _SafeStr_4044:int = 5;
      
      private var _status:Array;
      
      public function _SafeCls_1769()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _status = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _status = [];
         var _loc2_:int = param1.readInteger();
         var _loc3_:int = 0;
         while(0 < _loc2_)
         {
            _status.push(param1.readInteger());
            _loc3_++;
         }
         return true;
      }
      
      public function get status() : Array
      {
         return _status;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1769 = "_-N1N"
 * @identifier _SafeStr_3963 = "_-s1Z"
 * @identifier _SafeStr_3988 = "_-se"
 * @identifier _SafeStr_4037 = "_-F22"
 * @identifier _SafeStr_4044 = "_-Ei"
 * @identifier _SafeStr_4110 = "_-m14"
 * @identifier _SafeStr_4283 = "_-kr"
 */
