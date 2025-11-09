package com.sulake.habbo.localization
{
   public class BadgeBaseAndLevel
   {
      
      private var _SafeStr_2835:String = "";
      
      private var _SafeStr_2467:int = 1;
      
      public function BadgeBaseAndLevel(param1:String)
      {
         super();
         var _loc2_:int = param1.length - 1;
         while(_loc2_ > 0 && isNumber(param1.charAt(_loc2_)))
         {
            _loc2_--;
         }
         _SafeStr_2835 = param1.substring(0,_loc2_ + 1);
         var _loc3_:String = param1.substring(_loc2_ + 1,param1.length);
         if(_loc3_ != null && _loc3_ != "")
         {
            _SafeStr_2467 = int(_loc3_);
         }
      }
      
      private function isNumber(param1:String) : Boolean
      {
         var _loc2_:int = int(param1.charCodeAt(0));
         return _loc2_ >= 48 && _loc2_ <= 57;
      }
      
      public function get base() : String
      {
         return _SafeStr_2835;
      }
      
      public function get level() : int
      {
         return _SafeStr_2467;
      }
      
      public function set level(param1:int) : void
      {
         _SafeStr_2467 = Math.max(1,param1);
      }
      
      public function get badgeId() : String
      {
         return _SafeStr_2835 + _SafeStr_2467;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2467 = "_-o5"
 * @identifier _SafeStr_2835 = "_-G9"
 */
