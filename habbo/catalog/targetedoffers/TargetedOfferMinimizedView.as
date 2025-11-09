package com.sulake.habbo.catalog.targetedoffers
{
   import com.sulake.core.runtime._SafeCls_53;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.catalog.targetedoffers.data.TargetedOffer;
   
   public class TargetedOfferMinimizedView extends OfferView
   {
      
      private static const IMAGE_DEFAULT_URL:String = "targetedoffers/offer_default_icon.png";
      
      public function TargetedOfferMinimizedView(param1:OfferController, param2:TargetedOffer)
      {
         super(param1,param2);
         _window = _SafeCls_5986(_SafeStr_2452.catalog.windowManager.buildFromXML(XML(_SafeStr_2452.catalog.assets.getAssetByName("targeted_offer_minimized_xml").content)));
         var _loc5_:ITextWindow = ITextWindow(_window.findChildByName("txt_title"));
         if(_loc5_)
         {
            _loc5_.text = getLocalization(param2.title);
         }
         var _loc3_:String = (_SafeStr_2452.catalog as _SafeCls_53).getProperty("image.library.url");
         var _loc4_:String = param2.iconImageUrl && param2.iconImageUrl.length > 0 ? param2.iconImageUrl : "targetedoffers/offer_default_icon.png";
         IStaticBitmapWrapperWindow(_window.findChildByName("bmp_icon")).assetUri = _loc3_ + _loc4_;
         _SafeStr_7346 = getLocalization("targeted.offer.minimized.timeleft","");
         if(_offer.expirationTime == 0)
         {
            var _loc6_:IItemListWindow = _window.findChildByName("itemlist") as IItemListWindow;
            if(_loc6_)
            {
               null.removeListItem(_window.findChildByName("cnt_time_left"));
            }
         }
         else
         {
            startUpdateTimer();
         }
         _window.procedure = onInput;
         _SafeStr_2452.attachExtension(_window);
      }
      
      private function onInput(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(!_SafeStr_2452)
         {
            return;
         }
         if(param1.type == "WME_DOWN")
         {
            _SafeStr_2452.maximizeOffer(_offer);
            param2.name;
         }
      }
      
      public function get window() : _SafeCls_5959
      {
         return _window;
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
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_7346 = "_-A2N"
 */
