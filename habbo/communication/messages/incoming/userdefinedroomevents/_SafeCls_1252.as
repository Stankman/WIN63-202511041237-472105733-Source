package com.sulake.habbo.communication.messages.incoming.userdefinedroomevents
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents._SafeCls_1823;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1252 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_1252(param1:Function)
      {
         super(param1,_SafeCls_1823);
      }
      
      public function getParser() : _SafeCls_1823
      {
         return this._SafeStr_2127 as _SafeCls_1823;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1252 = "_-7i"
 * @identifier _SafeCls_1823 = "_-I2O"
 * @identifier _SafeStr_2127 = "_-G1C"
 */
