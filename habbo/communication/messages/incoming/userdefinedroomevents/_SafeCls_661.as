package com.sulake.habbo.communication.messages.incoming.userdefinedroomevents
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents._SafeCls_1484;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_661 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_661(param1:Function)
      {
         super(param1,_SafeCls_1484);
      }
      
      public function getParser() : _SafeCls_1484
      {
         return this._SafeStr_2127 as _SafeCls_1484;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_661 = "_-TX"
 * @identifier _SafeCls_1484 = "_-pr"
 * @identifier _SafeStr_2127 = "_-G1C"
 */
