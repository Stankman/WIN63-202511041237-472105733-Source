package com.sulake.habbo.communication.messages.outgoing.quest
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_937 implements IMessageComposer
   {
      
      private var _SafeStr_2158:Array = [];
      
      public function _SafeCls_937(param1:String)
      {
         super();
         _SafeStr_2158.push(param1);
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
 * @identifier _SafeCls_937 = "_-A2o"
 * @identifier _SafeStr_2158 = "_-G1A"
 */
