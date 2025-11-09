package com.sulake.habbo.communication.messages.incoming.userdefinedroomevents
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2025 extends _SafeCls_1978
   {
      
      private var _SafeStr_2771:int;
      
      public function _SafeCls_2025(param1:IMessageDataWrapper)
      {
         super(param1);
      }
      
      override protected function readDefinitionSpecifics(param1:IMessageDataWrapper) : void
      {
         _SafeStr_2771 = param1.readInteger();
      }
      
      public function get delayInPulses() : int
      {
         return _SafeStr_2771;
      }
      
      public function set delayInPulses(param1:int) : void
      {
         _SafeStr_2771 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_2025 = "_-I1b"
 * @identifier _SafeStr_2771 = "_-X1c"
 */
