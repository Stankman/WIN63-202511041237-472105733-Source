package com.sulake.habbo.communication.messages.outgoing.quest
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1263 implements IMessageComposer
   {
      
      private var _SafeStr_2158:Array = [];
      
      public function _SafeCls_1263(param1:Boolean, param2:int)
      {
         super();
         _SafeStr_2158.push(param1);
         _SafeStr_2158.push(param2);
      }
      
      public function getMessageArray() : Array
      {
         return _SafeStr_2158;
      }
      
      public function dispose() : void
      {
         _SafeStr_2158 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1263 = "_-x1z"
 * @identifier _SafeStr_2158 = "_-G1A"
 */
