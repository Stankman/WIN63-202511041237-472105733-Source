package com.sulake.habbo.communication.messages.incoming.userdefinedroomevents
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1979 extends _SafeCls_1978
   {
      
      private var _SafeStr_2792:int;
      
      private var _SafeStr_3671:int;
      
      private var _SafeStr_2725:Boolean;
      
      public function _SafeCls_1979(param1:IMessageDataWrapper)
      {
         super(param1);
      }
      
      override protected function readDefinitionSpecifics(param1:IMessageDataWrapper) : void
      {
         _SafeStr_2792 = param1.readInteger();
      }
      
      override protected function readTypeSpecifics(param1:IMessageDataWrapper) : void
      {
         _SafeStr_3671 = param1.readByte();
         _SafeStr_2725 = param1.readBoolean();
      }
      
      public function get quantifierCode() : int
      {
         return _SafeStr_2792;
      }
      
      public function set quantifierCode(param1:int) : void
      {
         _SafeStr_2792 = param1;
      }
      
      public function get quantifierType() : int
      {
         return _SafeStr_3671;
      }
      
      public function get isInvert() : Boolean
      {
         return _SafeStr_2725;
      }
      
      override public function get usingCustomInputSources() : Boolean
      {
         return super.usingCustomInputSources || quantifierCode != 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_1979 = "_-ZM"
 * @identifier _SafeStr_2725 = "_-pz"
 * @identifier _SafeStr_2792 = "_-F1G"
 * @identifier _SafeStr_3671 = "_-1d"
 */
