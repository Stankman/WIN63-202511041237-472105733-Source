package com.sulake.habbo.toolbar.extensions
{
   import _SafePkg_296._SafeCls_1158;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IIconWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.catalog.IVideoOfferLauncher;
   import com.sulake.habbo.catalog.enum.VideoOfferTypeEnum;
   import com.sulake.habbo.inventory.events.HabboInventoryHabboClubEvent;
   import com.sulake.habbo.toolbar.HabboToolbar;
   
   public class VideoOfferExtension implements IVideoOfferLauncher
   {
      
      private static const _SafeStr_10264:String = "video_offer";
      
      private static const LINK_COLOR_NORMAL:uint = 16777215;
      
      private static const LINK_COLOR_HIGHLIGHT:uint = 12247545;
      
      private static const CLOSE_COLOR_NORMAL:uint = 6710886;
      
      private static const CLOSE_COLOR_OVER:uint = 13421772;
      
      private var _toolbar:HabboToolbar;
      
      private var _SafeStr_6543:_SafeCls_5986;
      
      private var _SafeStr_7231:IRegionWindow;
      
      private var _SafeStr_2287:IIconWindow;
      
      private var _SafeStr_9327:Boolean = false;
      
      public function VideoOfferExtension(param1:HabboToolbar)
      {
         super();
         _toolbar = param1;
      }
      
      public function get window() : _SafeCls_5959
      {
         return _SafeStr_6543;
      }
      
      public function onClubChanged(param1:HabboInventoryHabboClubEvent) : void
      {
         if(_toolbar.inventory.clubIsExpiring && !_SafeStr_6543 && isClubExtensionEnabled())
         {
            _toolbar.extensionView.detachExtension("video_offer");
            destroyWindow();
            return;
         }
         if(!_SafeStr_9327 && !_SafeStr_6543)
         {
            _toolbar.catalog.videoOffers.load(this);
         }
      }
      
      private function isClubExtensionEnabled() : Boolean
      {
         return _toolbar.inventory.clubLevel == 2 && _toolbar.getBoolean("club.membership.extend.vip.promotion.enabled");
      }
      
      public function offersAvailable(param1:int) : void
      {
         if(_toolbar == null)
         {
            return;
         }
         if(param1 <= 0 || _SafeStr_9327 || _toolbar.inventory.clubIsExpiring && isClubExtensionEnabled())
         {
            if(_SafeStr_6543)
            {
               destroyWindow();
            }
            return;
         }
         if(!_SafeStr_6543)
         {
            _SafeStr_6543 = createWindow();
         }
      }
      
      private function createWindow() : _SafeCls_5986
      {
         var _loc3_:XmlAsset = _toolbar.assets.getAssetByName("video_offer_promotion_xml") as XmlAsset;
         if(_loc3_)
         {
            var _loc1_:_SafeCls_5986 = _toolbar.windowManager.buildFromXML(_loc3_.content as XML,1) as _SafeCls_5986;
         }
         return null;
      }
      
      private function destroyWindow() : void
      {
         if(_SafeStr_6543)
         {
            if(_SafeStr_7231)
            {
               _SafeStr_7231.removeEventListener("WME_CLICK",onTextRegionClicked);
               _SafeStr_7231.removeEventListener("WME_OVER",onTextRegionMouseOver);
               _SafeStr_7231.removeEventListener("WME_OUT",onTextRegionMouseOut);
               _SafeStr_7231 = null;
            }
            if(_SafeStr_2287)
            {
               _SafeStr_2287.removeEventListener("WME_CLICK",onCloseClicked);
               _SafeStr_2287.removeEventListener("WME_OVER",onCloseMouseOver);
               _SafeStr_2287.removeEventListener("WME_OUT",onCloseMouseOut);
               _SafeStr_2287 = null;
            }
            _SafeStr_6543.dispose();
            _SafeStr_6543 = null;
         }
      }
      
      public function dispose() : void
      {
         if(_toolbar == null)
         {
            return;
         }
         _toolbar.extensionView.detachExtension("video_offer");
         destroyWindow();
         _toolbar = null;
      }
      
      private function onCloseClicked(param1:WindowMouseEvent) : void
      {
         _SafeStr_9327 = true;
         destroyWindow();
         _toolbar.connection.send(new _SafeCls_1158("SuperSaverAds","client_action","supersaverads.video.promo.close_clicked"));
      }
      
      private function onCloseMouseOver(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_2287)
         {
            _SafeStr_2287.color = 13421772;
         }
      }
      
      private function onCloseMouseOut(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_2287)
         {
            _SafeStr_2287.color = 6710886;
         }
      }
      
      private function onTextRegionClicked(param1:WindowMouseEvent) : void
      {
         if(!_toolbar.catalog.videoOffers.launch(VideoOfferTypeEnum.CREDIT))
         {
            destroyWindow();
         }
      }
      
      private function onTextRegionMouseOver(param1:WindowMouseEvent) : void
      {
         var _loc2_:ITextWindow = null;
         if(_SafeStr_6543)
         {
            _loc2_ = _SafeStr_6543.findChildByName("promo_text") as ITextWindow;
            _loc2_.textColor = 12247545;
         }
      }
      
      private function onTextRegionMouseOut(param1:WindowMouseEvent) : void
      {
         var _loc2_:ITextWindow = null;
         if(_SafeStr_6543)
         {
            _loc2_ = _SafeStr_6543.findChildByName("promo_text") as ITextWindow;
            _loc2_.textColor = 16777215;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1158 = "_-q1Q"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafePkg_296 = "_-x1E"
 * @identifier _SafeStr_2287 = "_-X1y"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_7231 = "_-G2"
 * @identifier _SafeStr_9327 = "_-j1a"
 * @identifier _SafeStr_10264 = "_-12G"
 */
