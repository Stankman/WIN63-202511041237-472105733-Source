package com.sulake.habbo.catalog.event
{
   public class CatalogUserEvent extends CatalogEvent
   {
      
      private var _SafeStr_2533:int;
      
      private var _userName:String;
      
      public function CatalogUserEvent(param1:String, param2:int, param3:String, param4:Boolean = false, param5:Boolean = false)
      {
         super(param1,param4,param5);
         _SafeStr_2533 = param2;
         _userName = param3;
      }
      
      public function get userId() : int
      {
         return _SafeStr_2533;
      }
      
      public function get userName() : String
      {
         return _userName;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2533 = "_-g1E"
 */
