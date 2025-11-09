package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1542 implements IMessageParser
   {
      
      private var _SafeStr_3448:Boolean;
      
      private var _SafeStr_3331:int;
      
      private var _SafeStr_3409:String;
      
      private var _SafeStr_3528:int;
      
      public function _SafeCls_1542()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_3448 = param1.readBoolean();
         _SafeStr_3331 = param1.readInteger();
         _SafeStr_3409 = param1.readString();
         _SafeStr_3528 = param1.readInteger();
         return true;
      }
      
      public function get asGuide() : Boolean
      {
         return _SafeStr_3448;
      }
      
      public function get helpRequestType() : int
      {
         return _SafeStr_3331;
      }
      
      public function get helpRequestDescription() : String
      {
         return _SafeStr_3409;
      }
      
      public function get roleSpecificWaitTime() : int
      {
         return _SafeStr_3528;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1542 = "_-D28"
 * @identifier _SafeStr_3331 = "_-Kp"
 * @identifier _SafeStr_3409 = "_-p1h"
 * @identifier _SafeStr_3448 = "_-V1n"
 * @identifier _SafeStr_3528 = "_-O19"
 */
