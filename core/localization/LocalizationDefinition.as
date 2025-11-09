package com.sulake.core.localization
{
   public class LocalizationDefinition implements ILocalizationDefinition
   {
      
      private var _SafeStr_2827:String;
      
      private var _SafeStr_2815:String;
      
      private var _SafeStr_2843:String;
      
      private var _name:String;
      
      private var _SafeStr_2217:String;
      
      public function LocalizationDefinition(param1:String, param2:String, param3:String)
      {
         super();
         var _loc4_:Array = param1.split("_");
         _SafeStr_2827 = _loc4_[0];
         var _loc5_:Array = String(_loc4_[1]).split(".");
         _SafeStr_2815 = _loc5_[0];
         _SafeStr_2843 = _loc5_[1];
         _name = param2;
         _SafeStr_2217 = param3;
      }
      
      public function get id() : String
      {
         return _SafeStr_2827 + "_" + _SafeStr_2815 + "." + _SafeStr_2843;
      }
      
      public function get languageCode() : String
      {
         return _SafeStr_2827;
      }
      
      public function get countryCode() : String
      {
         return _SafeStr_2815;
      }
      
      public function get encoding() : String
      {
         return _SafeStr_2843;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get url() : String
      {
         return _SafeStr_2217;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2217 = "_-ot"
 * @identifier _SafeStr_2815 = "_-913"
 * @identifier _SafeStr_2827 = "_-K1K"
 * @identifier _SafeStr_2843 = "_-41o"
 */
