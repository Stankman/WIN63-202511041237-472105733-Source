package com.sulake.habbo.communication.messages.outgoing.inventory.trading
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_154 implements IMessageComposer
   {
      
      private var _SafeStr_2133:Array = [];
      
      public function _SafeCls_154(param1:Boolean)
      {
         super();
         _SafeStr_2133.push(param1);
      }
      
      public function dispose() : void
      {
         _SafeStr_2133 = null;
      }
      
      public function getMessageArray() : Array
      {
         return _SafeStr_2133;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_154 = "_-xv"
 * @identifier _SafeStr_2133 = "_-B0"
 */
