package com.sulake.habbo.toolbar.extensions
{
   import _SafePkg_368._SafeCls_367;
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.localization._SafeCls_51;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_6057;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.communication.messages.outgoing.quest._SafeCls_937;
   import com.sulake.habbo.toolbar.HabboToolbar;
   import com.sulake.habbo.toolbar.IExtensionView;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.events.IEventDispatcher;
   
   public class CitizenshipVipQuestsPromoExtension
   {
      
      private var _windowManager:_SafeCls_4295;
      
      private var _assets:_SafeCls_55;
      
      private var _SafeStr_2128:IEventDispatcher;
      
      private var _localization:_SafeCls_51;
      
      private var _SafeStr_2139:IConnection;
      
      private var _SafeStr_6876:IExtensionView;
      
      private var _SafeStr_6543:_SafeCls_6057;
      
      private var _disposed:Boolean = false;
      
      private var _expanded:Boolean = true;
      
      private var _SafeStr_9444:int = 216;
      
      private var _vipQuestsCampaignName:String;
      
      private var _SafeStr_8335:IMessageEvent = null;
      
      public function CitizenshipVipQuestsPromoExtension(param1:HabboToolbar, param2:_SafeCls_4295, param3:_SafeCls_55, param4:IEventDispatcher, param5:_SafeCls_51, param6:IConnection)
      {
         super();
         _windowManager = param2;
         _assets = param3;
         _SafeStr_2128 = param4;
         _localization = param5;
         _SafeStr_2139 = param6;
         _SafeStr_6876 = param1.extensionView;
         _SafeStr_8335 = new _SafeCls_367(onCitizenshipQuestPromoEnabled);
         _SafeStr_2139.addMessageEvent(_SafeStr_8335);
         _vipQuestsCampaignName = param1.getProperty("citizenship.vip.tutorial.quest.campaign.name");
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         if(_SafeStr_2139 && _SafeStr_8335)
         {
            _SafeStr_2139.removeMessageEvent(_SafeStr_8335);
            _SafeStr_8335 = null;
         }
         destroyWindow();
         _localization = null;
         _assets = null;
         _SafeStr_2128 = null;
         _windowManager = null;
         _SafeStr_2139 = null;
         _SafeStr_6876 = null;
         _disposed = true;
      }
      
      private function createWindow() : _SafeCls_6057
      {
         var _loc2_:IAsset = _assets.getAssetByName("vip_quests_promo_xml");
         if(_loc2_)
         {
            var _loc1_:_SafeCls_6057 = _windowManager.buildFromXML(_loc2_.content as XML,1) as _SafeCls_6057;
         }
         return null;
      }
      
      private function destroyWindow() : void
      {
         if(_SafeStr_6876)
         {
            _SafeStr_6876.detachExtension("vip_quests");
         }
         if(_SafeStr_6543)
         {
            _SafeStr_6543.dispose();
            _SafeStr_6543 = null;
         }
      }
      
      private function onButtonClicked(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_2139)
         {
            _SafeStr_2139.send(new _SafeCls_937(_vipQuestsCampaignName));
         }
         destroyWindow();
      }
      
      private function onMinMax(param1:WindowMouseEvent) : void
      {
         _expanded = !_expanded;
         assignState();
      }
      
      private function assignState() : void
      {
         IItemListWindow(_SafeStr_6543.findChildByName("content_itemlist")).visible = _expanded;
         IStaticBitmapWrapperWindow(_SafeStr_6543.findChildByName("promo_img")).visible = _expanded;
         _SafeStr_6543.height = _expanded ? _SafeStr_9444 : 33;
      }
      
      private function onCitizenshipQuestPromoEnabled(param1:IMessageEvent) : void
      {
         if(_SafeStr_6543 == null)
         {
            _SafeStr_6543 = createWindow();
         }
         assignState();
         _SafeStr_6876.detachExtension("club_promo");
         _SafeStr_6876.attachExtension("vip_quests",_SafeStr_6543,10);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-12t"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_367 = "_-21D"
 * @identifier _SafeCls_937 = "_-A2o"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_6057 = "_-P1v"
 * @identifier _SafePkg_368 = "_-6r"
 * @identifier _SafeStr_2128 = "_-125"
 * @identifier _SafeStr_2139 = "_-2R"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_6876 = "_-an"
 * @identifier _SafeStr_8335 = "_-Rj"
 * @identifier _SafeStr_9444 = "_-cg"
 */
