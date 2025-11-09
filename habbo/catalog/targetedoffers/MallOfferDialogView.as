package com.sulake.habbo.catalog.targetedoffers
{
   import com.sulake.core.runtime._SafeCls_53;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.catalog.targetedoffers.data.HabboMallOffer;
   
   public class MallOfferDialogView
   {
      
      private var _SafeStr_2452:OfferController;
      
      private var _window:_SafeCls_5986;
      
      private var _offer:HabboMallOffer;
      
      public function MallOfferDialogView(param1:OfferController, param2:HabboMallOffer)
      {
         super();
         _SafeStr_2452 = param1;
         _offer = param2;
         _window = _SafeCls_5986(_SafeStr_2452.catalog.windowManager.buildFromXML(XML(_SafeStr_2452.catalog.assets.getAssetByName("targeted_offer_habbomall_xml").content)));
         _SafeCls_6138(_window).title.text = getLocalization(_offer.title);
         ITextWindow(_window.findChildByName("txt_title")).text = getLocalization(_offer.title);
         if(param2.imageUrl && param2.imageUrl.length > 0)
         {
            var _loc3_:String = (_SafeStr_2452.catalog as _SafeCls_53).getProperty("image.library.url");
            IStaticBitmapWrapperWindow(_window.findChildByName("bmp_illustration")).assetUri = null + param2.imageUrl;
         }
         _window.procedure = onInput;
         _window.center();
      }
      
      public function dispose() : void
      {
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      private function onInput(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(!_SafeStr_2452 || !_offer)
         {
            return;
         }
         if(param1.type == "WME_DOWN")
         {
            switch(param2.name)
            {
               case "header_button_close":
                  _SafeStr_2452.onHabboMallOfferClosed(_offer);
                  break;
               case "btn_buy":
                  _SafeStr_2452.onHabboMallOfferOpened(_offer);
            }
         }
      }
      
      private function getLocalization(param1:String, param2:String = null) : String
      {
         return _SafeStr_2452.catalog.localization.getLocalization(param1,param2 || param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_53 = "_-pa"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeStr_2452 = "_-D2J"
 */
