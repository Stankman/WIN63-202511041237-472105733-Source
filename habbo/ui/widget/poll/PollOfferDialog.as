package com.sulake.habbo.ui.widget.poll
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetPollMessage;
   
   public class PollOfferDialog implements _SafeCls_6319
   {
      
      public static const OK:String = "POLL_OFFER_STATE_OK";
      
      public static const CANCEL:String = "POLL_OFFER_STATE_CANCEL";
      
      public static const UNKNOWN:String = "POLL_OFFER_STATE_UNKNOWN";
      
      private var _disposed:Boolean = false;
      
      private var _window:_SafeCls_6138;
      
      private var _SafeStr_2288:String = "POLL_OFFER_STATE_UNKNOWN";
      
      private var _SafeStr_6541:PollWidget;
      
      private var _SafeStr_2485:int = -1;
      
      public function PollOfferDialog(param1:int, param2:String, param3:String, param4:PollWidget)
      {
         super();
         _SafeStr_2485 = param1;
         _SafeStr_6541 = param4;
         var _loc11_:XmlAsset = _SafeStr_6541.assets.getAssetByName("poll_offer") as XmlAsset;
         if(_loc11_ != null)
         {
            _window = _SafeStr_6541.windowManager.buildFromXML(_loc11_.content as XML) as _SafeCls_6138;
            if(_window)
            {
               _window.center();
               var _loc9_:_SafeCls_5959 = _window.findChildByName("poll_offer_button_ok");
               if(_loc9_ != null)
               {
                  null.addEventListener("WME_CLICK",onOk);
               }
               var _loc5_:_SafeCls_5959 = _window.findChildByName("poll_offer_button_cancel");
               if(_loc5_ != null)
               {
                  null.addEventListener("WME_CLICK",onCancel);
               }
               var _loc7_:_SafeCls_5959 = _window.findChildByName("poll_offer_button_later");
               if(_loc7_ != null)
               {
                  null.addEventListener("WME_CLICK",onLater);
               }
               var _loc6_:_SafeCls_5959 = _window.findChildByName("header_button_close");
               if(_loc6_ != null)
               {
                  null.addEventListener("WME_CLICK",onClose);
               }
               var _loc12_:ITextWindow = _window.findChildByName("poll_offer_headline") as ITextWindow;
               if(_loc12_)
               {
                  null.htmlText = param2;
                  var _loc8_:IItemListWindow = _window.findChildByName("poll_offer_headline_wrapper") as IItemListWindow;
                  if(_loc8_)
                  {
                     _window.height += null.scrollableRegion.height - null.visibleRegion.height;
                  }
               }
               var _loc10_:ITextWindow = _window.findChildByName("poll_offer_summary") as ITextWindow;
               if(_loc10_)
               {
                  null.htmlText = param3;
                  _loc8_ = _window.findChildByName("poll_offer_summary_wrapper") as IItemListWindow;
                  if(_loc8_)
                  {
                     _window.height += null.scrollableRegion.height - null.visibleRegion.height;
                  }
               }
            }
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get state() : String
      {
         return _SafeStr_2288;
      }
      
      public function start() : void
      {
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         _SafeStr_6541 = null;
      }
      
      private function onOk(param1:_SafeCls_5966) : void
      {
         if(_SafeStr_2288 != "POLL_OFFER_STATE_UNKNOWN")
         {
            return;
         }
         _SafeStr_2288 = "POLL_OFFER_STATE_OK";
         _SafeStr_6541.messageListener.processWidgetMessage(new RoomWidgetPollMessage("RWPM_START",_SafeStr_2485));
      }
      
      private function onCancel(param1:_SafeCls_5966) : void
      {
         if(_SafeStr_2288 != "POLL_OFFER_STATE_UNKNOWN")
         {
            return;
         }
         _SafeStr_2288 = "POLL_OFFER_STATE_CANCEL";
         _SafeStr_6541.messageListener.processWidgetMessage(new RoomWidgetPollMessage("RWPM_REJECT",_SafeStr_2485));
         _SafeStr_6541.pollCancelled(_SafeStr_2485);
      }
      
      private function onLater(param1:_SafeCls_5966) : void
      {
         if(_SafeStr_2288 != "POLL_OFFER_STATE_UNKNOWN")
         {
            return;
         }
         _SafeStr_2288 = "POLL_OFFER_STATE_CANCEL";
         _SafeStr_6541.pollCancelled(_SafeStr_2485);
      }
      
      private function onClose(param1:_SafeCls_5966) : void
      {
         if(_SafeStr_2288 != "POLL_OFFER_STATE_UNKNOWN")
         {
            return;
         }
         _SafeStr_2288 = "POLL_OFFER_STATE_CANCEL";
         _SafeStr_6541.messageListener.processWidgetMessage(new RoomWidgetPollMessage("RWPM_REJECT",_SafeStr_2485));
         _SafeStr_6541.pollCancelled(_SafeStr_2485);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6319 = "_-62I"
 * @identifier _SafeStr_2288 = "_-6c"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_6541 = "_-c1n"
 */
