package com.sulake.habbo.friendbar.landingview.widget.elements
{
   public class _SafeCls_6538 extends _SafeCls_6522
   {
      
      public function _SafeCls_6538()
      {
         super();
      }
      
      override protected function onClick() : void
      {
         landingView.catalog.openClubCenter();
         landingView.tracking.trackGoogle("landingView","click_buyVip");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6522 = "_-i1a"
 * @identifier _SafeCls_6538 = "_-k1z"
 */
