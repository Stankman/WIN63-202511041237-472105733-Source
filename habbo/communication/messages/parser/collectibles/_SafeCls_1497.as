package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1497 implements IMessageParser
   {
      
      private var _SafeStr_2939:String;
      
      private var _SafeStr_3403:String;
      
      private var _SafeStr_2403:Boolean;
      
      public function _SafeCls_1497()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2939 = param1.readString();
         _SafeStr_3403 = param1.readString();
         _SafeStr_2403 = param1.readBoolean();
         return true;
      }
      
      public function get collectionId() : String
      {
         return _SafeStr_2939;
      }
      
      public function get walletAddress() : String
      {
         return _SafeStr_3403;
      }
      
      public function get success() : Boolean
      {
         return _SafeStr_2403;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1497 = "_-dT"
 * @identifier _SafeStr_2403 = "_-Ua"
 * @identifier _SafeStr_2939 = "_-Qg"
 * @identifier _SafeStr_3403 = "_-71y"
 */
