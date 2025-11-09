package com.sulake.habbo.catalog.viewer.widgets.utils
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.habbo.catalog._SafeCls_5979;
   
   public class RentUtils
   {
      
      public function RentUtils()
      {
         super();
      }
      
      public static function updateBuyCaption(param1:_SafeCls_5979, param2:_SafeCls_5959) : void
      {
         if(param1 == null || param2 == null)
         {
            return;
         }
         param2.caption = param1.isRentOffer ? "${catalog.purchase_confirmation.rent}" : "${catalog.purchase_confirmation.buy}";
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5979 = "_-s1F"
 */
