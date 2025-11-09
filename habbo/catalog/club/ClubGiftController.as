package com.sulake.habbo.catalog.club
{
   import _SafePkg_215._SafeCls_771;
   import _SafePkg_215._SafeCls_941;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_5979;
   import com.sulake.habbo.catalog.purse._SafeCls_5994;
   import com.sulake.habbo.catalog.viewer.widgets.ClubGiftWidget;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.session.product._SafeCls_6043;
   import com.sulake.habbo.window._SafeCls_4295;
   
   public class ClubGiftController
   {
      
      private var _SafeStr_6541:ClubGiftWidget;
      
      private var _SafeStr_3663:int;
      
      private var _SafeStr_3019:int;
      
      private var _offers:Array;
      
      private var _SafeStr_2261:_SafeCls_58;
      
      private var _catalog:HabboCatalog;
      
      private var _SafeStr_6584:ClubGiftConfirmationDialog;
      
      public function ClubGiftController(param1:HabboCatalog)
      {
         super();
         _catalog = param1;
      }
      
      public function dispose() : void
      {
         _catalog = null;
         if(_SafeStr_6584)
         {
            _SafeStr_6584.dispose();
            _SafeStr_6584 = null;
         }
      }
      
      public function set widget(param1:ClubGiftWidget) : void
      {
         _SafeStr_6541 = param1;
         _catalog.connection.send(new _SafeCls_941());
      }
      
      public function get daysUntilNextGift() : int
      {
         return _SafeStr_3663;
      }
      
      public function get giftsAvailable() : int
      {
         return _SafeStr_3019;
      }
      
      public function setInfo(param1:int, param2:int, param3:Array, param4:_SafeCls_58) : void
      {
         _SafeStr_3663 = param1;
         _SafeStr_3019 = param2;
         _offers = param3;
         _SafeStr_2261 = param4;
         if(_SafeStr_6541)
         {
            _SafeStr_6541.update();
         }
      }
      
      public function selectGift(param1:_SafeCls_5979) : void
      {
         closeConfirmation();
         _SafeStr_6584 = new ClubGiftConfirmationDialog(this,param1);
      }
      
      public function confirmSelection(param1:String) : void
      {
         if(!param1 || !_catalog || !_catalog.connection)
         {
            return;
         }
         _catalog.connection.send(new _SafeCls_771(param1));
         _SafeStr_3019 = _SafeStr_3019 - 1;
         _SafeStr_6541.update();
         closeConfirmation();
      }
      
      public function closeConfirmation() : void
      {
         if(_SafeStr_6584)
         {
            _SafeStr_6584.dispose();
            _SafeStr_6584 = null;
         }
      }
      
      public function getOffers() : Array
      {
         return _offers;
      }
      
      public function getGiftData() : _SafeCls_58
      {
         return _SafeStr_2261;
      }
      
      public function get hasClub() : Boolean
      {
         if(!_catalog || !_catalog.getPurse())
         {
            return false;
         }
         return _catalog.getPurse().clubDays > 0;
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
      
      public function get roomEngine() : IRoomEngine
      {
         if(!_catalog)
         {
            return null;
         }
         return _catalog.roomEngine;
      }
      
      public function getProductData(param1:String) : _SafeCls_6043
      {
         if(!_catalog)
         {
            return null;
         }
         return _catalog.getProductData(param1);
      }
      
      public function get purse() : _SafeCls_5994
      {
         if(!_catalog)
         {
            return null;
         }
         return _catalog.getPurse();
      }
      
      public function get catalog() : HabboCatalog
      {
         return _catalog;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_771 = "_-M28"
 * @identifier _SafeCls_941 = "_-g1x"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5979 = "_-s1F"
 * @identifier _SafeCls_5994 = "_-pO"
 * @identifier _SafeCls_6043 = "_-iC"
 * @identifier _SafePkg_215 = "_-2u"
 * @identifier _SafeStr_2261 = "_-A1K"
 * @identifier _SafeStr_3019 = "_-02D"
 * @identifier _SafeStr_3663 = "_-yh"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_6584 = "_-lo"
 */
