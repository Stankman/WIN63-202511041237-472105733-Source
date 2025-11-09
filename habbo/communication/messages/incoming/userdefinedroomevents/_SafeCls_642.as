package com.sulake.habbo.communication.messages.incoming.userdefinedroomevents
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents._SafeCls_1702;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_642 extends MessageEvent implements IMessageEvent
   {
      
      public static const _SafeStr_4131:int = 6;
      
      public static const _SafeStr_4107:int = 7;
      
      public function _SafeCls_642(param1:Function)
      {
         super(param1,_SafeCls_1702);
      }
      
      public function getParser() : _SafeCls_1702
      {
         return this._SafeStr_2127 as _SafeCls_1702;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_642 = "_-h6"
 * @identifier _SafeCls_1702 = "_-w1A"
 * @identifier _SafeStr_2127 = "_-G1C"
 * @identifier _SafeStr_4107 = "_-52a"
 * @identifier _SafeStr_4131 = "_-024"
 */
