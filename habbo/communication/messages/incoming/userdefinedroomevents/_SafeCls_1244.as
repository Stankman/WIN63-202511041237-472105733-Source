package com.sulake.habbo.communication.messages.incoming.userdefinedroomevents
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents._SafeCls_1599;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1244 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_1244(param1:Function)
      {
         super(param1,_SafeCls_1599);
      }
      
      public function getParser() : _SafeCls_1599
      {
         return this._SafeStr_2127 as _SafeCls_1599;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1244 = "_-F2I"
 * @identifier _SafeCls_1599 = "_-I2C"
 * @identifier _SafeStr_2127 = "_-G1C"
 */
