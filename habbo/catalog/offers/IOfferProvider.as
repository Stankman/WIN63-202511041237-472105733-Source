package com.sulake.habbo.catalog.offers
{
   import com.sulake.core.runtime._SafeCls_47;
   
   public interface IOfferProvider extends _SafeCls_47
   {
      
      function get enabled() : Boolean;
      
      function load() : void;
      
      function showVideo() : void;
      
      function get videoAvailable() : Boolean;
      
      function get showingPopup() : Boolean;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 */
