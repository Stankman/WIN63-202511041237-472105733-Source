package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2007
   {
      
      private var _offerId:int;
      
      private var _SafeStr_2574:String;
      
      private var _SafeStr_3012:int;
      
      private var _SafeStr_3588:int;
      
      public function _SafeCls_2007(param1:IMessageDataWrapper)
      {
         super();
         _offerId = param1.readInteger();
         _SafeStr_2574 = param1.readString();
         _SafeStr_3012 = param1.readInteger();
         _SafeStr_3588 = param1.readInteger();
      }
      
      public function get offerId() : int
      {
         return _offerId;
      }
      
      public function get productCode() : String
      {
         return _SafeStr_2574;
      }
      
      public function get silverPrice() : int
      {
         return _SafeStr_3012;
      }
      
      public function get amountTokens() : int
      {
         return _SafeStr_3588;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2007 = "_-020"
 * @identifier _SafeStr_2574 = "_-32J"
 * @identifier _SafeStr_3012 = "_-02d"
 * @identifier _SafeStr_3588 = "_-X1N"
 */
