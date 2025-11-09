package com.sulake.habbo.communication.messages.outgoing.inventory.trading
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_516 implements IMessageComposer
   {
      
      private var _SafeStr_2133:Array = [];
      
      public function _SafeCls_516(param1:Vector.<int>)
      {
         super();
         _SafeStr_2133.push(param1.length);
         for each(var _loc2_ in param1)
         {
            _SafeStr_2133.push(_loc2_);
         }
      }
      
      public function getMessageArray() : Array
      {
         return _SafeStr_2133;
      }
      
      public function dispose() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_516 = "_-C2x"
 * @identifier _SafeStr_2133 = "_-B0"
 */
