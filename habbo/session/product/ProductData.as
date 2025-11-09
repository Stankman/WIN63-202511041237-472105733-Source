package com.sulake.habbo.session.product
{
   public class ProductData implements _SafeCls_6043
   {
      
      private var _SafeStr_2391:String;
      
      private var _name:String;
      
      private var _SafeStr_2525:String = "";
      
      public function ProductData(param1:String, param2:String)
      {
         super();
         _SafeStr_2391 = param1;
         _name = param2;
      }
      
      public function get type() : String
      {
         return _SafeStr_2391;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get description() : String
      {
         return _SafeStr_2525;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6043 = "_-iC"
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_2525 = "_-61b"
 */
