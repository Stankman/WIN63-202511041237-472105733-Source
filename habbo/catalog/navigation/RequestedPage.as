package com.sulake.habbo.catalog.navigation
{
   public class RequestedPage
   {
      
      public static const REQUEST_TYPE_NONE:int = 0;
      
      public static const REQUEST_TYPE_ID:int = 1;
      
      public static const REQUEST_TYPE_NAME:int = 2;
      
      private var _SafeStr_7722:int;
      
      private var _SafeStr_2805:int;
      
      private var _SafeStr_3449:int;
      
      private var _requestName:String;
      
      public function RequestedPage()
      {
         super();
         _SafeStr_7722 = 0;
      }
      
      public function set requestById(param1:int) : void
      {
         _SafeStr_7722 = 1;
         _SafeStr_2805 = param1;
      }
      
      public function set requestByName(param1:String) : void
      {
         _SafeStr_7722 = 2;
         _requestName = param1;
      }
      
      public function resetRequest() : void
      {
         _SafeStr_7722 = 0;
         _SafeStr_3449 = -1;
      }
      
      public function get requestType() : int
      {
         return _SafeStr_7722;
      }
      
      public function get requestId() : int
      {
         return _SafeStr_2805;
      }
      
      public function get requestedOfferId() : int
      {
         return _SafeStr_3449;
      }
      
      public function set requestedOfferId(param1:int) : void
      {
         _SafeStr_3449 = param1;
      }
      
      public function get requestName() : String
      {
         return _requestName;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2805 = "_-Q1v"
 * @identifier _SafeStr_3449 = "_-l1N"
 * @identifier _SafeStr_7722 = "_-9p"
 */
