package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2088
   {
      
      private var _SafeStr_2574:String;
      
      private var _SafeStr_3610:int;
      
      private var _SafeStr_3034:Boolean;
      
      private var _SafeStr_3558:Boolean;
      
      private var _SafeStr_3217:int;
      
      private var _SafeStr_3049:int;
      
      private var _SafeStr_3340:_SafeCls_2006;
      
      public function _SafeCls_2088(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_2574 = param1.readString();
         _SafeStr_3610 = param1.readInteger();
         _SafeStr_3034 = param1.readBoolean();
         _SafeStr_3558 = param1.readBoolean();
         _SafeStr_3217 = param1.readInteger();
         _SafeStr_3049 = param1.readInteger();
         _SafeStr_3340 = new _SafeCls_2006(param1);
      }
      
      public function get productCode() : String
      {
         return _SafeStr_2574;
      }
      
      public function get emeraldPrice() : int
      {
         return _SafeStr_3610;
      }
      
      public function get isFeatured() : Boolean
      {
         return _SafeStr_3034;
      }
      
      public function get isLimited() : Boolean
      {
         return _SafeStr_3558;
      }
      
      public function get mintLimit() : int
      {
         return _SafeStr_3217;
      }
      
      public function get mintedCount() : int
      {
         return _SafeStr_3049;
      }
      
      public function get productInfo() : _SafeCls_2006
      {
         return _SafeStr_3340;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2006 = "_-Vx"
 * @identifier _SafeCls_2088 = "_-N1t"
 * @identifier _SafeStr_2574 = "_-32J"
 * @identifier _SafeStr_3034 = "_-P3"
 * @identifier _SafeStr_3049 = "_-o1o"
 * @identifier _SafeStr_3217 = "_-q1W"
 * @identifier _SafeStr_3340 = "_-O2g"
 * @identifier _SafeStr_3558 = "_-KK"
 * @identifier _SafeStr_3610 = "_-A27"
 */
