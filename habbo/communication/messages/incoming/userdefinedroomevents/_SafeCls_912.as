package com.sulake.habbo.communication.messages.incoming.userdefinedroomevents
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents._SafeCls_1856;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_912 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_912(param1:Function)
      {
         super(param1,_SafeCls_1856);
      }
      
      public function getParser() : _SafeCls_1856
      {
         return this._SafeStr_2127 as _SafeCls_1856;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_912 = "_-921"
 * @identifier _SafeCls_1856 = "_-gc"
 * @identifier _SafeStr_2127 = "_-G1C"
 */
