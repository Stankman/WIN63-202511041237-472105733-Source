package com.sulake.habbo.catalog.club
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.catalog._SafeCls_5979;
   import com.sulake.habbo.session.product._SafeCls_6043;
   
   public class ClubGiftConfirmationDialog
   {
      
      private var _offer:_SafeCls_5979;
      
      private var _SafeStr_2452:ClubGiftController;
      
      private var _SafeStr_6543:_SafeCls_6138;
      
      public function ClubGiftConfirmationDialog(param1:ClubGiftController, param2:_SafeCls_5979)
      {
         super();
         _offer = param2;
         _SafeStr_2452 = param1;
         showConfirmation();
      }
      
      public function dispose() : void
      {
         _SafeStr_2452 = null;
         _offer = null;
         if(_SafeStr_6543)
         {
            _SafeStr_6543.dispose();
            _SafeStr_6543 = null;
         }
      }
      
      public function showConfirmation() : void
      {
         if(!_offer || !_SafeStr_2452)
         {
            return;
         }
         _SafeStr_6543 = createWindow("club_gift_confirmation") as _SafeCls_6138;
         if(!_SafeStr_6543)
         {
            return;
         }
         _SafeStr_6543.procedure = windowEventHandler;
         _SafeStr_6543.center();
         var _loc2_:ITextWindow = _SafeStr_6543.findChildByName("item_name") as ITextWindow;
         if(_loc2_)
         {
            _loc2_.text = getProductName();
         }
         var _loc1_:_SafeCls_5986 = _SafeStr_6543.findChildByName("image_border") as _SafeCls_5986;
         if(!_loc1_)
         {
            return;
         }
         if(!_offer.productContainer)
         {
            return;
         }
         _offer.productContainer.view = _loc1_;
         _offer.productContainer.initProductIcon(_SafeStr_2452.roomEngine);
      }
      
      private function getProductName() : String
      {
         var _loc1_:_SafeCls_6043 = null;
         if(_offer && _offer.product)
         {
            _loc1_ = _offer.product.productData;
            if(_loc1_)
            {
               return _loc1_.name;
            }
         }
         return "";
      }
      
      private function windowEventHandler(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(!param1 || !param2 || !_SafeStr_2452 || !_offer)
         {
            return;
         }
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         switch(param2.name)
         {
            case "select_button":
               _SafeStr_2452.confirmSelection(_offer.localizationId);
               break;
            case "header_button_close":
            case "cancel_button":
               _SafeStr_2452.closeConfirmation();
         }
      }
      
      private function createWindow(param1:String) : _SafeCls_5959
      {
         if(!_SafeStr_2452 || !_SafeStr_2452.assets || !_SafeStr_2452.windowManager)
         {
            return null;
         }
         var _loc3_:XmlAsset = _SafeStr_2452.assets.getAssetByName(param1) as XmlAsset;
         if(!_loc3_ || !_loc3_.content)
         {
            return null;
         }
         var _loc2_:XML = _loc3_.content as XML;
         if(!_loc2_)
         {
            return null;
         }
         return _SafeStr_2452.windowManager.buildFromXML(_loc2_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5979 = "_-s1F"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6043 = "_-iC"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_6543 = "_-B2W"
 */
