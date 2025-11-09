package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1422 implements IMessageParser
   {
      
      private static const _SafeStr_3944:int = 0;
      
      private static const _SafeStr_3910:int = 1;
      
      private static const _SafeStr_4169:int = 2;
      
      private var _SafeStr_2417:int = -1;
      
      public function _SafeCls_1422()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2417 = -1;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2417 = param1.readInteger();
         return true;
      }
      
      public function get localizationCode() : String
      {
         if(_SafeStr_2417 == 0 || _SafeStr_2417 == 1)
         {
            return "valid";
         }
         return "invalid";
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1422 = "_-nH"
 * @identifier _SafeStr_2417 = "_-F1J"
 * @identifier _SafeStr_3910 = "_-Ho"
 * @identifier _SafeStr_3944 = "_-c1v"
 * @identifier _SafeStr_4169 = "_-X5"
 */
