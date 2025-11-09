package com.sulake.habbo.catalog.viewer.widgets.events
{
   import com.sulake.habbo.catalog._SafeCls_5979;
   import flash.events.Event;
   
   public class ProductOfferUpdatedEvent extends Event
   {
      
      private var _offer:_SafeCls_5979;
      
      public function ProductOfferUpdatedEvent(param1:_SafeCls_5979, param2:Boolean = false, param3:Boolean = false)
      {
         super("CWE_PRODUCT_OFFER_UPDATED",param2,param3);
         _offer = param1;
      }
      
      public function get offer() : _SafeCls_5979
      {
         return _offer;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5979 = "_-s1F"
 */
