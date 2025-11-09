package com.sulake.habbo.communication.messages.outgoing.room
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_933 implements IMessageComposer
   {
      
      private var _SafeStr_3266:int;
      
      public function _SafeCls_933(param1:int)
      {
         super();
         _SafeStr_3266 = param1;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_3266];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_933 = "_-R1b"
 * @identifier _SafeStr_3266 = "_-e1n"
 */
