package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2120 extends _SafeCls_2006
   {
      
      private var _amount:int;
      
      public function _SafeCls_2120(param1:IMessageDataWrapper)
      {
         super(param1);
      }
      
      override public function readAdditionalParams(param1:IMessageDataWrapper) : void
      {
         _amount = param1.readInteger();
      }
      
      public function get amount() : int
      {
         return _amount;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2006 = "_-Vx"
 * @identifier _SafeCls_2120 = "_-o1z"
 */
