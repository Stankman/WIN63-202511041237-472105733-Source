package com.sulake.habbo.ui.widget.furniture.credit
{
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.ui.widget.events.RoomWidgetCreditFurniUpdateEvent;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetCreditFurniRedeemMessage;
   import com.sulake.habbo.utils.HabboWebTools;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.events.IEventDispatcher;
   import flash.geom.Rectangle;
   
   public class CreditFurniWidget extends RoomWidgetBase
   {
      
      private static const _SafeStr_10378:Number = 100;
      
      private static const _SafeStr_10331:Number = 100;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_8023:int = -1;
      
      private var _SafeStr_8895:Number;
      
      private var _SafeStr_9033:Boolean;
      
      public function CreditFurniWidget(param1:IRoomWidgetHandler, param2:_SafeCls_4295, param3:_SafeCls_55, param4:_SafeCls_52)
      {
         super(param1,param2,param3,param4);
      }
      
      override public function dispose() : void
      {
         hideInterface();
         super.dispose();
      }
      
      override public function registerUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.addEventListener("RWCFUE_CREDIT_FURNI_UPDATE",onObjectUpdate);
         super.registerUpdateEvents(param1);
      }
      
      override public function unregisterUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.removeEventListener("RWCFUE_CREDIT_FURNI_UPDATE",onObjectUpdate);
      }
      
      private function onObjectUpdate(param1:RoomWidgetCreditFurniUpdateEvent) : void
      {
         hideInterface();
         _SafeStr_8023 = param1.objectId;
         _SafeStr_8895 = param1.creditValue;
         _SafeStr_9033 = param1.isNftCredit;
         showInterface();
      }
      
      private function showInterface() : void
      {
         if(_SafeStr_8023 == -1)
         {
            return;
         }
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
         var _loc4_:String = _SafeStr_9033 ? "nft.creditfurni.redeem.description" : "widgets.furniture.credit.redeem.value";
         var _loc5_:String = localizations.getLocalizationWithParams(_loc4_,"","value",String(_SafeStr_8895));
         var _loc3_:String = localizations.getLocalization("nft.creditfurni.redeem.prompt");
         var _loc6_:IAsset = assets.getAssetByName("credit_redeem");
         var _loc1_:XmlAsset = XmlAsset(_loc6_);
         if(_loc1_ == null)
         {
            return;
         }
         _window = windowManager.createWindow("creditfurniui_container","",4,0,0x020000 | 1,new Rectangle(100,100,2,2),null,0) as _SafeCls_5986;
         _window.buildFromXML(XML(_loc1_.content));
         _window.background = true;
         _window.color = 33554431;
         var _loc2_:_SafeCls_5959 = _window.findChildByName("exchange_text");
         _loc2_ = _window.findChildByName("cancel");
         _loc2_ = _window.findChildByName("exchange");
         _loc2_ = _window.findChildByName("link");
         _loc2_ = _window.findChildByTag("close");
         _window.addEventListener("WME_CLICK",onMouseEvent);
      }
      
      private function hideInterface() : void
      {
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
         _SafeStr_8023 = -1;
         _SafeStr_8895 = 0;
      }
      
      private function sendRedeemMessage() : void
      {
         var _loc1_:RoomWidgetCreditFurniRedeemMessage = null;
         if(_SafeStr_8023 == -1)
         {
            return;
         }
         if(messageListener != null)
         {
            _loc1_ = new RoomWidgetCreditFurniRedeemMessage("RWFCRM_REDEEM",_SafeStr_8023);
            messageListener.processWidgetMessage(_loc1_);
            hideInterface();
         }
      }
      
      private function onMouseEvent(param1:WindowMouseEvent) : void
      {
         var _loc4_:String = null;
         var _loc2_:_SafeCls_5959 = param1.target as _SafeCls_5959;
         var _loc3_:String = _loc2_.name;
         switch(_loc3_)
         {
            case "link":
               _loc4_ = localizations.getLocalization("widget.furni.info.url");
               if(_loc4_.indexOf("http") == 0)
               {
                  HabboWebTools.navigateToURL(_loc4_,"habboMain");
               }
               break;
            case "exchange":
               sendRedeemMessage();
               break;
            case "cancel":
            case "close":
               hideInterface();
         }
      }
      
      private function onWindowClose(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         hideInterface();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_8023 = "_-C1S"
 * @identifier _SafeStr_8895 = "_-D2X"
 * @identifier _SafeStr_9033 = "_-p1d"
 * @identifier _SafeStr_10331 = "_-E3"
 * @identifier _SafeStr_10378 = "_-s1G"
 */
