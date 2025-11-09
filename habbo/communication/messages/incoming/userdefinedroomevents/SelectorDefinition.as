package com.sulake.habbo.communication.messages.incoming.userdefinedroomevents
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class SelectorDefinition extends _SafeCls_1978
   {
      
      private var _SafeStr_2581:Boolean;
      
      private var _SafeStr_2725:Boolean;
      
      public function SelectorDefinition(param1:IMessageDataWrapper)
      {
         super(param1);
      }
      
      override protected function readDefinitionSpecifics(param1:IMessageDataWrapper) : void
      {
         _SafeStr_2581 = param1.readBoolean();
         _SafeStr_2725 = param1.readBoolean();
      }
      
      public function set isFilter(param1:Boolean) : void
      {
         _SafeStr_2581 = param1;
      }
      
      public function set isInvert(param1:Boolean) : void
      {
         _SafeStr_2725 = param1;
      }
      
      public function get isFilter() : Boolean
      {
         return _SafeStr_2581;
      }
      
      public function get isInvert() : Boolean
      {
         return _SafeStr_2725;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeStr_2581 = "_-82j"
 * @identifier _SafeStr_2725 = "_-pz"
 */
