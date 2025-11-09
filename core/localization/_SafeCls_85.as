package com.sulake.core.localization
{
   public class _SafeCls_85 implements _SafeCls_74
   {
      
      private var _SafeStr_3122:String;
      
      private var _externalTextsHash:String;
      
      private var _SafeStr_3560:String;
      
      private var _externalVariablesHash:String;
      
      private var _SafeStr_3206:String;
      
      private var _furniDataHash:String;
      
      private var _SafeStr_3071:String;
      
      private var _productDataHash:String;
      
      public function _SafeCls_85()
      {
         super();
      }
      
      public static function parse(param1:String) : _SafeCls_85
      {
         var _loc2_:Object = JSON.parse(param1);
         var _loc4_:_SafeCls_85 = new _SafeCls_85();
         for each(var _loc3_ in _loc2_.hashes)
         {
            if(_loc3_.name == "external_texts")
            {
               _loc4_._SafeStr_3122 = _loc3_.url;
               _loc4_._externalTextsHash = _loc3_.hash;
            }
            else if(_loc3_.name == "external_variables")
            {
               _loc4_._SafeStr_3560 = _loc3_.url;
               _loc4_._externalVariablesHash = _loc3_.hash;
            }
            else if(_loc3_.name == "furnidata")
            {
               _loc4_._SafeStr_3206 = _loc3_.url;
               _loc4_._furniDataHash = _loc3_.hash;
            }
            else if(_loc3_.name == "productdata")
            {
               _loc4_._SafeStr_3071 = _loc3_.url;
               _loc4_._productDataHash = _loc3_.hash;
            }
         }
         return _loc4_;
      }
      
      public function isValid() : Boolean
      {
         return _SafeStr_3122 && _externalTextsHash && _SafeStr_3560 && _externalVariablesHash && _SafeStr_3206 && _furniDataHash && _SafeStr_3071 && _productDataHash;
      }
      
      public function getExternalTextsUrl() : String
      {
         return _SafeStr_3122;
      }
      
      public function getExternalTextsHash() : String
      {
         return _externalTextsHash;
      }
      
      public function getExternalVariablesUrl() : String
      {
         return _SafeStr_3560;
      }
      
      public function getExternalVariablesHash() : String
      {
         return _externalVariablesHash;
      }
      
      public function getFurniDataUrl() : String
      {
         return _SafeStr_3206;
      }
      
      public function getFurniDataHash() : String
      {
         return _furniDataHash;
      }
      
      public function getProductDataUrl() : String
      {
         return _SafeStr_3071;
      }
      
      public function getProductDataHash() : String
      {
         return _productDataHash;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_74 = "_-U1J"
 * @identifier _SafeCls_85 = "_-11E"
 * @identifier _SafeStr_3071 = "_-EW"
 * @identifier _SafeStr_3122 = "_-y18"
 * @identifier _SafeStr_3206 = "_-Rr"
 * @identifier _SafeStr_3560 = "_-92i"
 */
