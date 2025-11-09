package com.sulake.habbo.communication
{
   public class WebApiRequest extends ApiRequest
   {
      
      private var _SafeStr_3628:Boolean;
      
      public function WebApiRequest(param1:String, param2:String, param3:Boolean = true)
      {
         _SafeStr_3628 = param3;
         super(param2,param1);
      }
      
      public function get requiresSession() : Boolean
      {
         return _SafeStr_3628;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_3628 = "_-b1M"
 */
