package com.sulake.core.assets
{
   public class AssetTypeDeclaration
   {
      
      private var _SafeStr_3658:String;
      
      private var _SafeStr_2953:Class;
      
      private var _SafeStr_3095:Class;
      
      private var _SafeStr_2746:Array;
      
      public function AssetTypeDeclaration(param1:String, param2:Class, param3:Class = null, ... rest)
      {
         super();
         _SafeStr_3658 = param1;
         _SafeStr_2953 = param2;
         _SafeStr_3095 = param3;
         if(rest == null)
         {
            _SafeStr_2746 = [];
         }
         else
         {
            _SafeStr_2746 = rest;
         }
      }
      
      public function get mimeType() : String
      {
         return _SafeStr_3658;
      }
      
      public function get assetClass() : Class
      {
         return _SafeStr_2953;
      }
      
      public function get loaderClass() : Class
      {
         return _SafeStr_3095;
      }
      
      public function get fileTypes() : Array
      {
         return _SafeStr_2746;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2746 = "_-ae"
 * @identifier _SafeStr_2953 = "_-F1N"
 * @identifier _SafeStr_3095 = "_-f1H"
 * @identifier _SafeStr_3658 = "_-ru"
 */
