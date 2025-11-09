package com.sulake.habbo.navigator.context
{
   public class SearchContext
   {
      
      private var _SafeStr_3481:String;
      
      private var _filtering:String;
      
      public function SearchContext(param1:String, param2:String)
      {
         super();
         this._SafeStr_3481 = param1;
         this._filtering = param2;
      }
      
      public function get searchCode() : String
      {
         return _SafeStr_3481;
      }
      
      public function get filtering() : String
      {
         return _filtering;
      }
      
      public function toString() : String
      {
         return _SafeStr_3481 + " : " + _filtering;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_3481 = "_-qj"
 */
