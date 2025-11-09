package com.sulake.habbo.communication.messages.parser.userdefinedroomevents
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2078;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1947 implements IMessageParser
   {
      
      private var _localizationKey:String;
      
      private var _parameters:Array;
      
      public function _SafeCls_1947()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _localizationKey = null;
         _parameters = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _localizationKey = param1.readString();
         _parameters = [];
         var _loc2_:int = param1.readInteger();
         var _loc3_:int = 0;
         while(0 < _loc2_)
         {
            _parameters.push(new _SafeCls_2078(param1));
            _loc3_++;
         }
         return true;
      }
      
      public function get localizationKey() : String
      {
         return _localizationKey;
      }
      
      public function get parameters() : Array
      {
         return _parameters;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1947 = "_-1e"
 * @identifier _SafeCls_2078 = "_-62f"
 */
