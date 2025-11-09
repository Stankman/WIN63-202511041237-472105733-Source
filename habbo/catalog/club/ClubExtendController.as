package com.sulake.habbo.catalog.club
{
   import _SafePkg_168._SafeCls_1965;
   import _SafePkg_168._SafeCls_978;
   import _SafePkg_1351._SafeCls_1593;
   import _SafePkg_296._SafeCls_1158;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime._SafeCls_53;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.window._SafeCls_4295;
   
   public class ClubExtendController
   {
      
      private var _catalog:HabboCatalog;
      
      private var _SafeStr_6584:ClubExtendConfirmationDialog;
      
      private var _offer:_SafeCls_1965;
      
      private var _disposed:Boolean = false;
      
      public function ClubExtendController(param1:HabboCatalog)
      {
         super();
         _catalog = param1;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         closeConfirmation();
         _offer = null;
         _catalog = null;
         _disposed = true;
      }
      
      public function onOffer(param1:_SafeCls_978) : void
      {
         if(_disposed)
         {
            return;
         }
         var _loc2_:_SafeCls_1593 = param1.getParser();
         _offer = _loc2_.offer();
         showConfirmation();
         if(_catalog.connection)
         {
            if(_offer.vip)
            {
               _catalog.connection.send(new _SafeCls_1158("Catalog","dialog_show","vip.membership.extension.purchase"));
            }
            else
            {
               _catalog.connection.send(new _SafeCls_1158("Catalog","dialog_show","basic.membership.extension.purchase"));
            }
         }
      }
      
      public function closeConfirmation() : void
      {
         if(_SafeStr_6584)
         {
            _SafeStr_6584.dispose();
            _SafeStr_6584 = null;
         }
      }
      
      public function showConfirmation() : void
      {
         closeConfirmation();
         _SafeStr_6584 = new ClubExtendConfirmationDialog(this,_offer);
         _SafeStr_6584.showConfirmation();
      }
      
      public function confirmSelection() : void
      {
         if(!_catalog || !_catalog.connection || !_offer)
         {
            return;
         }
         if(_catalog.getPurse().credits < _offer.priceCredits)
         {
            _catalog.showNotEnoughCreditsAlert();
            return;
         }
         if(_offer.vip)
         {
            _catalog.purchaseVipMembershipExtension(_offer.offerId);
         }
         else
         {
            _catalog.purchaseBasicMembershipExtension(_offer.offerId);
         }
         closeConfirmation();
      }
      
      public function get windowManager() : _SafeCls_4295
      {
         if(!_catalog)
         {
            return null;
         }
         return _catalog.windowManager;
      }
      
      public function get localization() : _SafeCls_52
      {
         if(!_catalog)
         {
            return null;
         }
         return _catalog.localization;
      }
      
      public function get assets() : _SafeCls_55
      {
         if(!_catalog)
         {
            return null;
         }
         return _catalog.assets;
      }
      
      public function get config() : _SafeCls_53
      {
         return _catalog;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_53 = "_-pa"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_978 = "_-HG"
 * @identifier _SafeCls_1158 = "_-q1Q"
 * @identifier _SafeCls_1593 = "_-h8"
 * @identifier _SafeCls_1965 = "_-8s"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafePkg_168 = "_-41m"
 * @identifier _SafePkg_296 = "_-x1E"
 * @identifier _SafePkg_1351 = "_-VT"
 * @identifier _SafeStr_6584 = "_-lo"
 */
