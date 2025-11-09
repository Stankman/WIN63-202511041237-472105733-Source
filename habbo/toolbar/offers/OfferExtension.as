package com.sulake.habbo.toolbar.offers
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.catalog.offers.IOfferCenter;
   import com.sulake.habbo.catalog.offers.IOfferExtension;
   import com.sulake.habbo.toolbar.HabboToolbar;
   import com.sulake.habbo.window._SafeCls_4295;
   
   public class OfferExtension implements IOfferExtension, _SafeCls_47
   {
      
      private var _disposed:Boolean;
      
      private var _window:_SafeCls_5986;
      
      private var _toolbar:HabboToolbar;
      
      private var _offerCenter:IOfferCenter;
      
      private var _SafeStr_2134:IItemListWindow;
      
      public function OfferExtension(param1:HabboToolbar, param2:_SafeCls_4295, param3:_SafeCls_55, param4:IHabboCatalog)
      {
         super();
         _toolbar = param1;
         _window = param2.buildFromXML(param3.getAssetByName("offer_extension_xml").content as XML) as _SafeCls_5986;
         _window.procedure = windowProcedure;
         _window.visible = false;
         _SafeStr_2134 = _window.findChildByName("list") as IItemListWindow;
         _offerCenter = param4.getOfferCenter(this);
         param1.extensionView.attachExtension("video_offers",window,8);
         refresh();
      }
      
      private function windowProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         switch(param2.name)
         {
            case "start_video":
               _offerCenter.showVideo();
               break;
            case "check_rewards":
               _offerCenter.showRewards();
         }
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _SafeStr_2134 = null;
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
         _toolbar = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get window() : _SafeCls_5986
      {
         return _window;
      }
      
      public function indicateRewards() : void
      {
         if(_window != null)
         {
            _window.visible = true;
            _window.findChildByName("check_rewards").visible = true;
            refresh();
         }
      }
      
      public function indicateVideoAvailable(param1:Boolean) : void
      {
         var _loc2_:_SafeCls_5959 = null;
         if(_window != null)
         {
            _window.visible ||= param1;
            _loc2_ = _window.findChildByName("start_video");
            _loc2_.visible = param1;
            if(_offerCenter.showingVideo)
            {
               _loc2_.disable();
               _loc2_.color = 10066329;
            }
            else
            {
               _loc2_.enable();
               _loc2_.color = 12932417;
            }
            refresh();
         }
      }
      
      private function refresh() : void
      {
         _SafeStr_2134.arrangeListItems();
         _window.visible = _SafeStr_2134.getListItemAt(0).visible || _SafeStr_2134.getListItemAt(1).visible;
         _toolbar.extensionView.refreshItemWindow();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_2134 = "_-q1N"
 */
