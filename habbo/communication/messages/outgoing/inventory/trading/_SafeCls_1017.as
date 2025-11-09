package com.sulake.habbo.communication.messages.outgoing.inventory.trading
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1017 implements IMessageComposer
   {
      
      private var _SafeStr_3346:int;
      
      public function _SafeCls_1017(param1:int)
      {
         super();
         _SafeStr_3346 = param1;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_3346];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1017 = "_-RS"
 * @identifier _SafeStr_3346 = "_-W13"
 */
