package com.sulake.habbo.advertisement
{
   public class AdImageRequest
   {
      
      private var _SafeStr_2585:int;
      
      private var _SafeStr_2599:int;
      
      private var _SafeStr_3189:int;
      
      private var _SafeStr_9443:String;
      
      private var _SafeStr_10036:String;
      
      public function AdImageRequest(param1:int, param2:String = null, param3:String = null, param4:int = -1, param5:int = -1)
      {
         super();
         _SafeStr_2585 = param1;
         _SafeStr_2599 = param4;
         _SafeStr_3189 = param5;
         _SafeStr_9443 = param2;
         _SafeStr_10036 = param3;
      }
      
      public function get roomId() : int
      {
         return _SafeStr_2585;
      }
      
      public function get objectId() : int
      {
         return _SafeStr_2599;
      }
      
      public function get objectCategory() : int
      {
         return _SafeStr_3189;
      }
      
      public function get imageURL() : String
      {
         return _SafeStr_9443;
      }
      
      public function get clickURL() : String
      {
         return _SafeStr_10036;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2585 = "_-s1W"
 * @identifier _SafeStr_2599 = "_-b1d"
 * @identifier _SafeStr_3189 = "_-L1E"
 * @identifier _SafeStr_9443 = "_-41F"
 * @identifier _SafeStr_10036 = "_-3z"
 */
