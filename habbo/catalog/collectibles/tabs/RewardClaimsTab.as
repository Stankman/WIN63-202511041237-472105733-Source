package com.sulake.habbo.catalog.collectibles.tabs
{
   import _SafePkg_222._SafeCls_1102;
   import _SafePkg_222._SafeCls_406;
   import _SafePkg_309._SafeCls_767;
   import _SafePkg_309._SafeCls_1295;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.catalog.collectibles.CollectiblesController;
   import com.sulake.habbo.catalog.collectibles.CollectiblesView;
   import com.sulake.habbo.catalog.collectibles.renderer.RewardCollectibleItemRenderer;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_1646;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_2005;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_1913;
   import com.sulake.habbo.localization._SafeCls_52;
   import flash.events.TimerEvent;
   import flash.globalization.DateTimeFormatter;
   import flash.utils.Timer;
   
   public class RewardClaimsTab implements _SafeCls_75
   {
      
      private var _disposed:Boolean;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_7274:CollectiblesView;
      
      private var _SafeStr_6628:_SafeCls_5986;
      
      private var _SafeStr_6677:CollectiblesController;
      
      private var _SafeStr_7333:IItemListWindow;
      
      private var _listItems:Vector.<RewardCollectibleItemRenderer>;
      
      private var _SafeStr_8396:_SafeCls_5959;
      
      private var _SafeStr_8460:DateTimeFormatter;
      
      private var _SafeStr_2221:Boolean;
      
      private var _SafeStr_8729:Boolean;
      
      private var _SafeStr_8360:Array = [];
      
      private var _SafeStr_8096:Timer;
      
      private var _isRequestInProgress:Boolean = false;
      
      private var _loadingIcon:IStaticBitmapWrapperWindow;
      
      public function RewardClaimsTab(param1:CollectiblesView, param2:CollectiblesController)
      {
         super();
         _SafeStr_7274 = param1;
         _SafeStr_6677 = param2;
         _SafeStr_8460 = new DateTimeFormatter("i-default");
         _SafeStr_8460.setDateTimePattern("dd/MM/yyyy");
         _SafeStr_8096 = new Timer(600);
         _SafeStr_8096.addEventListener("timer",processNextRequest);
         _SafeStr_6628 = _SafeStr_7274.window.findChildByName("rewardsContainer") as _SafeCls_5986;
         _loadingIcon = IStaticBitmapWrapperWindow(_SafeStr_6628.findChildByName("loading_icon"));
         _SafeStr_7333 = IItemListWindow(_SafeStr_6628.findChildByName("itemlist"));
         _SafeStr_8396 = _SafeStr_7333.removeListItem(_SafeStr_7333.getListItemByName("item_template"));
         _listItems = new Vector.<RewardCollectibleItemRenderer>();
         setReady(false);
         addMessageEvents();
         updateClaimButtonState();
         param2.registerUpdateReceiver(this,1);
         claimButton.addEventListener("WME_CLICK",onClaimClicked);
      }
      
      private function addMessageEvents() : void
      {
         if(!_SafeStr_6677)
         {
            return;
         }
         _messageEvents = new Vector.<IMessageEvent>(0);
         _messageEvents.push(new _SafeCls_406(onNftClaimsMessage));
         _messageEvents.push(new _SafeCls_1102(onNftClaimResultMessage));
         for each(var _loc1_ in _messageEvents)
         {
            _SafeStr_6677.addMessageEvent(_loc1_);
         }
      }
      
      private function requestRewardClaims(param1:Array) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            requestClaimsForWallet(param1[_loc2_]);
            _loc2_++;
         }
      }
      
      public function onWalletsAddressesUpdated(param1:Array) : void
      {
         requestRewardClaims(param1);
      }
      
      private function requestClaimsForWallet(param1:String) : void
      {
         _SafeStr_8360.push(param1);
         if(!_SafeStr_8096.running)
         {
            _SafeStr_8096.start();
         }
      }
      
      private function processNextRequest(param1:TimerEvent) : void
      {
         if(_isRequestInProgress || _SafeStr_8360.length == 0)
         {
            return;
         }
         var _loc2_:String = _SafeStr_8360.shift();
         _SafeStr_6677.send(new _SafeCls_1295(_loc2_));
         _isRequestInProgress = true;
      }
      
      private function updateClaimButtonState() : void
      {
         var _loc1_:Boolean = _SafeStr_7333 != null && _SafeStr_7333.numListItems > 0;
         var _loc2_:Boolean = !_SafeStr_8729 && !_isRequestInProgress;
         if(_loc1_ && _loc2_)
         {
            claimButton.enable();
         }
         else
         {
            claimButton.disable();
         }
      }
      
      private function onClaimClicked(param1:WindowMouseEvent) : void
      {
         claimButton.disable();
         _SafeStr_8729 = true;
         _SafeStr_6677.send(new _SafeCls_767());
         setReady(false);
      }
      
      private function onNftClaimsMessage(param1:_SafeCls_406) : void
      {
         var _loc3_:_SafeCls_1913 = param1.getParser();
         for each(var _loc2_ in _loc3_.nftClaims)
         {
            if(_loc2_.claimedAmount < _loc2_.claimLimit)
            {
               createRewardItem(_loc2_);
            }
         }
         _isRequestInProgress = false;
         if(_SafeStr_8360.length == 0)
         {
            _SafeStr_8096.stop();
            setReady(true);
            updateClaimButtonState();
         }
      }
      
      private function onNftClaimResultMessage(param1:_SafeCls_1102) : void
      {
         var _loc2_:_SafeCls_1646 = param1.getParser();
         _SafeStr_6677.notifications.addItem(_loc2_.success ? localization.getLocalization("collectibles.claiming.success") : localization.getLocalizationWithParams("collectibles.claiming.failed","","id",_loc2_.resultCode),"info","icon_curator_stamp_large_png");
         if(_loc2_.success)
         {
            clearItems();
         }
         _SafeStr_8729 = false;
         updateClaimButtonState();
         setReady(true);
      }
      
      private function createRewardItem(param1:_SafeCls_2005) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc3_:_SafeCls_5986 = _SafeStr_8396.clone() as _SafeCls_5986;
         var _loc2_:RewardCollectibleItemRenderer = new RewardCollectibleItemRenderer(_SafeStr_6677,param1,_loc3_,this);
         _listItems.push(_loc2_);
         _SafeStr_7333.addListItem(_loc3_);
         _loc2_.updateVisuals();
         _loc2_.updateExpiresText(_SafeStr_8460.format(new Date(param1.validTo)));
      }
      
      private function setReady(param1:Boolean) : void
      {
         var _loc2_:Boolean = _SafeStr_7333 != null && _SafeStr_7333.numListItems > 0;
         loadedContainer.visible = param1 && _loc2_;
         noContentContainer.visible = param1 && !_loc2_;
         loadingContainer.visible = !param1;
         _SafeStr_2221 = param1;
      }
      
      private function get isReady() : Boolean
      {
         return _SafeStr_2221;
      }
      
      private function get localization() : _SafeCls_52
      {
         return _SafeStr_6677.localizationManager;
      }
      
      private function removeMessageEvents() : void
      {
         if(!_SafeStr_6677 || !_messageEvents)
         {
            return;
         }
         for each(var _loc1_ in _messageEvents)
         {
            _SafeStr_6677.removeMessageEvent(_loc1_);
            _loc1_.dispose();
         }
         _messageEvents = null;
      }
      
      private function clearItems() : void
      {
         if(_listItems)
         {
            for each(var _loc1_ in _listItems)
            {
               _loc1_.dispose();
            }
            _listItems.length = 0;
         }
         if(_SafeStr_7333)
         {
            _SafeStr_7333.destroyListItems();
         }
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         clearItems();
         _SafeStr_8096.removeEventListener("timer",processNextRequest);
         removeMessageEvents();
         _SafeStr_6677.removeUpdateReceiver(this);
         super.dispose();
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function update(param1:uint) : void
      {
         var _loc2_:Number = NaN;
         if(!isReady)
         {
            _loc2_ = CollectionsTab._SafeStr_8528 * (param1 / 1000);
            _loadingIcon.rotation += _loc2_;
            _loadingIcon.rotation %= 360;
            _loadingIcon.invalidate();
         }
      }
      
      private function get loadingContainer() : _SafeCls_5986
      {
         return _SafeStr_6628.findChildByName("loading_contents") as _SafeCls_5986;
      }
      
      private function get loadedContainer() : _SafeCls_5986
      {
         return _SafeStr_6628.findChildByName("loaded_content") as _SafeCls_5986;
      }
      
      private function get noContentContainer() : _SafeCls_5986
      {
         return _SafeStr_6628.findChildByName("no_content_container") as _SafeCls_5986;
      }
      
      private function get claimButton() : _SafeCls_5973
      {
         return _SafeStr_6628.findChildByName("claim_button") as _SafeCls_5973;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_406 = "_-R1A"
 * @identifier _SafeCls_767 = "_-9u"
 * @identifier _SafeCls_1102 = "_-M2z"
 * @identifier _SafeCls_1295 = "_-d1u"
 * @identifier _SafeCls_1646 = "_-E2o"
 * @identifier _SafeCls_1913 = "_-s1O"
 * @identifier _SafeCls_2005 = "_-F2s"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafePkg_222 = "_-IA"
 * @identifier _SafePkg_309 = "_-N1Y"
 * @identifier _SafeStr_2221 = "_-II"
 * @identifier _SafeStr_6628 = "_-51p"
 * @identifier _SafeStr_6677 = "_-7v"
 * @identifier _SafeStr_7274 = "_-PV"
 * @identifier _SafeStr_7333 = "_-71H"
 * @identifier _SafeStr_8096 = "_-pb"
 * @identifier _SafeStr_8360 = "_-re"
 * @identifier _SafeStr_8396 = "_-z17"
 * @identifier _SafeStr_8460 = "_-S1f"
 * @identifier _SafeStr_8528 = "_-O2G"
 * @identifier _SafeStr_8729 = "_-i1R"
 */
