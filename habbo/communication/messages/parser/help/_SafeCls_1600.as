package com.sulake.habbo.communication.messages.parser.help
{
   import _SafePkg_2021._SafeCls_2020;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1600 implements IMessageParser
   {
      
      public static const _SafeStr_4140:int = 0;
      
      public static const _SafeStr_3865:int = 1;
      
      public static const _SafeStr_4168:int = 2;
      
      public static const _SafeStr_3915:int = 3;
      
      private var _SafeStr_2597:int;
      
      private var _SafeStr_2556:_SafeCls_2020;
      
      public function _SafeCls_1600()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_2556 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2597 = param1.readInteger();
         if(_SafeStr_2597 == 1)
         {
            _SafeStr_2556 = new _SafeCls_2020(param1);
         }
         return true;
      }
      
      public function get statusCode() : int
      {
         return _SafeStr_2597;
      }
      
      public function get pendingTicket() : _SafeCls_2020
      {
         return _SafeStr_2556;
      }
      
      public function get localizationCode() : String
      {
         switch(_SafeStr_2597 - 2)
         {
            case 0:
               return "blocked";
            case 1:
               return "tooquick";
            default:
               return "";
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1600 = "_-az"
 * @identifier _SafeCls_2020 = "_-bO"
 * @identifier _SafePkg_2021 = "_-YZ"
 * @identifier _SafeStr_2556 = "_-TA"
 * @identifier _SafeStr_2597 = "_-I19"
 * @identifier _SafeStr_3865 = "_-E1y"
 * @identifier _SafeStr_3915 = "_-l1n"
 * @identifier _SafeStr_4140 = "_-bf"
 * @identifier _SafeStr_4168 = "_-p12"
 */
