package com.sulake.habbo.avatar.alias
{
   public class AssetAlias
   {
      
      private var _name:String;
      
      private var _SafeStr_2630:String;
      
      private var _flipH:Boolean;
      
      private var _flipV:Boolean;
      
      public function AssetAlias(param1:XML)
      {
         super();
         _name = String(param1.@name);
         _SafeStr_2630 = String(param1.@link);
         _flipH = Boolean(parseInt(param1.@fliph));
         _flipV = Boolean(parseInt(param1.@flipv));
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get link() : String
      {
         return _SafeStr_2630;
      }
      
      public function get flipH() : Boolean
      {
         return _flipH;
      }
      
      public function get flipV() : Boolean
      {
         return _flipV;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2630 = "_-8W"
 */
