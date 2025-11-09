package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1540 implements IMessageParser
   {
      
      private var _onDuty:Boolean;
      
      private var _SafeStr_3511:int;
      
      private var _SafeStr_3332:int;
      
      private var _SafeStr_2937:int;
      
      public function _SafeCls_1540()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _onDuty = param1.readBoolean();
         _SafeStr_3511 = param1.readInteger();
         _SafeStr_3332 = param1.readInteger();
         _SafeStr_2937 = param1.readInteger();
         return true;
      }
      
      public function get onDuty() : Boolean
      {
         return _onDuty;
      }
      
      public function get helpersOnDuty() : int
      {
         return _SafeStr_3332;
      }
      
      public function get guardiansOnDuty() : int
      {
         return _SafeStr_2937;
      }
      
      public function get guidesOnDuty() : int
      {
         return _SafeStr_3511;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1540 = "_-Ux"
 * @identifier _SafeStr_2937 = "_-M1I"
 * @identifier _SafeStr_3332 = "_-L1V"
 * @identifier _SafeStr_3511 = "_-Af"
 */
