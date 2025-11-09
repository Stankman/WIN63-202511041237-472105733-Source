package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1591 implements IMessageParser
   {
      
      private static const _SafeStr_4086:int = 0;
      
      private static const _SafeStr_3911:int = 1;
      
      private static const _SafeStr_3886:int = 2;
      
      private static const _SafeStr_4106:int = 3;
      
      private var _SafeStr_2263:int = -1;
      
      public function _SafeCls_1591()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2263 = -1;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2263 = param1.readInteger();
         return true;
      }
      
      public function get localizationCode() : String
      {
         switch(_SafeStr_2263)
         {
            case 0:
               return "sent";
            case 1:
               return "blocked";
            case 2:
               return "nochat";
            case 3:
               return "alreadyreported";
            default:
               return "invalid";
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1591 = "_-62Y"
 * @identifier _SafeStr_2263 = "_-32D"
 * @identifier _SafeStr_3886 = "_-N25"
 * @identifier _SafeStr_3911 = "_-a9"
 * @identifier _SafeStr_4086 = "_-fk"
 * @identifier _SafeStr_4106 = "_-TF"
 */
