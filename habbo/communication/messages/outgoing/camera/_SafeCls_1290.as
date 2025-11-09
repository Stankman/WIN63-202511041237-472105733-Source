package com.sulake.habbo.communication.messages.outgoing.camera
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1290 implements IMessageComposer
   {
      
      private var _SafeStr_2158:Array = [];
      
      public function _SafeCls_1290()
      {
         super();
      }
      
      public function getMessageArray() : Array
      {
         return _SafeStr_2158;
      }
      
      public function dispose() : void
      {
         _SafeStr_2158 = [];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1290 = "_-G2v"
 * @identifier _SafeStr_2158 = "_-G1A"
 */
