package com.sulake.core.runtime
{
   [SecureSWF(rename="true")]
   internal class _SafeCls_1951 implements _SafeCls_47
   {
      
      private var _SafeStr_2529:IID;
      
      private var _SafeStr_2472:Boolean;
      
      private var _receivers:Vector.<Function>;
      
      public function _SafeCls_1951(param1:IID)
      {
         super();
         _SafeStr_2529 = param1;
         _receivers = new Vector.<Function>();
         _SafeStr_2472 = false;
      }
      
      public function get identifier() : IID
      {
         return _SafeStr_2529;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      public function get receivers() : Vector.<Function>
      {
         return _receivers;
      }
      
      public function dispose() : void
      {
         if(!_SafeStr_2472)
         {
            _SafeStr_2472 = true;
            _SafeStr_2529 = null;
            while(_receivers.length > 0)
            {
               _receivers.pop();
            }
            _receivers = null;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_1951 = "_-916"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_2529 = "_-Db"
 */
