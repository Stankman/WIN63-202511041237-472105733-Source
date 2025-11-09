package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1760 implements IMessageParser
   {
      
      private var _SafeStr_2663:int;
      
      private var _SafeStr_2679:String;
      
      public function _SafeCls_1760()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2663 = -1;
         _SafeStr_2679 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2663 = param1.readInteger();
         _SafeStr_2679 = param1.readString();
         return true;
      }
      
      public function get votingTimeout() : int
      {
         return _SafeStr_2663;
      }
      
      public function get chatRecord() : String
      {
         return _SafeStr_2679;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1760 = "_-A2V"
 * @identifier _SafeStr_2663 = "_-3G"
 * @identifier _SafeStr_2679 = "_-1D"
 */
