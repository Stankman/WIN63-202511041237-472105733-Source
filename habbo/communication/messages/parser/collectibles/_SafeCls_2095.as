package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2095 extends _SafeCls_2006
   {
      
      private var _SafeStr_2997:String;
      
      private var _SafeStr_3670:String;
      
      public function _SafeCls_2095(param1:IMessageDataWrapper)
      {
         super(param1);
         _SafeStr_2997 = param1.readString();
         _SafeStr_3670 = param1.readString();
      }
      
      public function get setId() : String
      {
         return _SafeStr_2997;
      }
      
      public function get defaultCollectionName() : String
      {
         return _SafeStr_3670;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2006 = "_-Vx"
 * @identifier _SafeCls_2095 = "_-N1n"
 * @identifier _SafeStr_2997 = "_-615"
 * @identifier _SafeStr_3670 = "_-f13"
 */
