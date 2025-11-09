package com.sulake.habbo.communication.messages.outgoing.inventory.trading
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_558 implements IMessageComposer
   {
      
      private var _SafeStr_3583:int;
      
      public function _SafeCls_558(param1:int)
      {
         super();
         _SafeStr_3583 = param1;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_3583];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_558 = "_-P1f"
 * @identifier _SafeStr_3583 = "_-72J"
 */
