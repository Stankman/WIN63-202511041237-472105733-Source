package com.sulake.habbo.catalog.collectibles.tabs
{
   import _SafePkg_222._SafeCls_1078;
   import _SafePkg_222._SafeCls_518;
   import _SafePkg_309._SafeCls_745;
   import _SafePkg_309._SafeCls_308;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6144;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_6061;
   import com.sulake.habbo.catalog.collectibles.CollectiblesController;
   import com.sulake.habbo.catalog.collectibles.CollectiblesView;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_1610;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_1514;
   import com.sulake.habbo.localization._SafeCls_52;
   
   public class TransferNftsTab implements _SafeCls_75
   {
      
      private var _disposed:Boolean;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_7274:CollectiblesView;
      
      private var _SafeStr_6628:_SafeCls_5986;
      
      private var _SafeStr_6677:CollectiblesController;
      
      private var _SafeStr_8804:Boolean;
      
      private var _SafeStr_8870:Boolean;
      
      private var _SafeStr_8438:int;
      
      private var _isTransferring:Boolean;
      
      private var _SafeStr_8826:Array;
      
      private var _loadingIcon:IStaticBitmapWrapperWindow;
      
      public function TransferNftsTab(param1:CollectiblesView, param2:CollectiblesController)
      {
         super();
         _SafeStr_7274 = param1;
         _SafeStr_6677 = param2;
         _SafeStr_6628 = _SafeStr_7274.window.findChildByName("transferContainer") as _SafeCls_5986;
         _loadingIcon = IStaticBitmapWrapperWindow(_SafeStr_6628.findChildByName("loading_icon"));
         addMessageEvents();
         initializeData();
         updateReadyState();
         updateTransferButtonState();
         param2.registerUpdateReceiver(this,1);
         transferButton.addEventListener("WME_CLICK",onTransferClicked);
         transferWalletSelection.addEventListener("WE_SELECTED",onSelectWallet);
      }
      
      private function onSelectWallet(param1:_SafeCls_5966) : void
      {
         var _loc3_:int = transferWalletSelection.selection;
         if(_loc3_ >= 0)
         {
            var _loc2_:String = transferWalletSelection.enumerateSelection()[_loc3_];
            if(null.length > 32)
            {
               transferWalletSelection.caption = null.substring(0,32) + "...";
            }
         }
         updateReadyState();
      }
      
      private function addMessageEvents() : void
      {
         if(!_SafeStr_6677)
         {
            return;
         }
         _messageEvents = new Vector.<IMessageEvent>(0);
         _messageEvents.push(new _SafeCls_518(onNftTransferFeeMessage));
         _messageEvents.push(new _SafeCls_1078(onNftTransferResultMessage));
         for each(var _loc1_ in _messageEvents)
         {
            _SafeStr_6677.addMessageEvent(_loc1_);
         }
      }
      
      private function onNftTransferFeeMessage(param1:_SafeCls_518) : void
      {
         _SafeStr_8804 = false;
         var _loc2_:_SafeCls_1514 = param1.getParser();
         _SafeStr_8438 = _loc2_.transferFee;
         silverFeeText.text = String(_SafeStr_8438);
         silverFeeText.visible = _SafeStr_8438 > 0;
         silverIcon.visible = _SafeStr_8438 > 0;
         updateReadyState();
         updateTransferButtonState();
      }
      
      private function updateReadyState() : void
      {
         loadedContainer.visible = isReady;
         loadingContainer.visible = !isReady;
      }
      
      private function updateTransferButtonState() : void
      {
         var _loc1_:* = _SafeStr_8438 <= _SafeStr_6677.catalog.getPurse().silverBalance;
         var _loc2_:Boolean = _SafeStr_7274.stardustWallet != null && _SafeStr_7274.stardustWallet != "";
         var _loc4_:* = !_isTransferring;
         var _loc3_:* = selectedWallet != null;
         if(_loc1_ && _loc2_ && _loc4_ && _loc3_)
         {
            transferButton.enable();
         }
         else
         {
            transferButton.disable();
         }
      }
      
      public function onSilverBalanceUpdated() : void
      {
         updateTransferButtonState();
      }
      
      private function onTransferClicked(param1:WindowMouseEvent) : void
      {
         transferButton.disable();
         var _loc2_:_SafeCls_6061 = _SafeStr_6677.windowManager.confirm("${collectibles.transfer}","${collectibles.transfer.confirm}",0,onTransferConfirm);
         _loc2_.titleBarColor = 2763306;
      }
      
      private function onTransferConfirm(param1:_SafeCls_6061, param2:_SafeCls_5966) : void
      {
         param1.dispose();
         if(param2.type == "WE_OK")
         {
            _isTransferring = true;
            _SafeStr_6677.send(new _SafeCls_745(selectedWallet));
         }
         updateTransferButtonState();
      }
      
      private function onNftTransferResultMessage(param1:_SafeCls_1078) : void
      {
         var _loc2_:_SafeCls_1610 = param1.getParser();
         _SafeStr_6677.notifications.addItem(_loc2_.success ? localization.getLocalization("collectibles.transfer.success") : localization.getLocalizationWithParams("collectibles.transfer.error","","id",_loc2_.resultCode),"info","icon_curator_stamp_large_png");
         _isTransferring = false;
         updateTransferButtonState();
      }
      
      public function onWalletsAddressesUpdated(param1:Array) : void
      {
         initializeTransferWallets(param1);
      }
      
      private function initializeTransferWallets(param1:Array) : void
      {
         transferWalletSelection.populate(param1);
         _SafeStr_8826 = param1;
         if(param1.length == 0)
         {
            transferWalletSelection.color = 13421772;
            transferWalletSelection.disable();
         }
         else
         {
            transferWalletSelection.color = 16777215;
            transferWalletSelection.enable();
            transferWalletSelection.selection = 0;
         }
         _SafeStr_8870 = false;
         updateReadyState();
         updateTransferButtonState();
      }
      
      private function get selectedWallet() : String
      {
         if(_SafeStr_8826 == null)
         {
            return null;
         }
         var _loc1_:int = transferWalletSelection.selection;
         if(_loc1_ < 0 || _loc1_ >= _SafeStr_8826.length)
         {
            return null;
         }
         return _SafeStr_8826[_loc1_];
      }
      
      private function initializeData() : void
      {
         _SafeStr_8804 = true;
         _SafeStr_6677.send(new _SafeCls_308());
         var _loc1_:Array = _SafeStr_7274.walletAddresses;
         if(_loc1_)
         {
            initializeTransferWallets(_loc1_);
         }
         _SafeStr_8870 = _loc1_ == null;
      }
      
      private function get isReady() : Boolean
      {
         return !_SafeStr_8870 && !_SafeStr_8804;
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
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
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
      
      private function get silverFeeText() : ITextWindow
      {
         return _SafeStr_6628.findChildByName("transfer_fee_text") as ITextWindow;
      }
      
      private function get transferButton() : _SafeCls_5973
      {
         return _SafeStr_6628.findChildByName("transfer_button") as _SafeCls_5973;
      }
      
      private function get transferWalletSelection() : _SafeCls_6144
      {
         return _SafeStr_6628.findChildByName("transfer_wallet_selection") as _SafeCls_6144;
      }
      
      private function get silverIcon() : IStaticBitmapWrapperWindow
      {
         return _SafeStr_6628.findChildByName("transfer_fee_icon") as IStaticBitmapWrapperWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_308 = "_-ld"
 * @identifier _SafeCls_518 = "_-ix"
 * @identifier _SafeCls_745 = "_-L1l"
 * @identifier _SafeCls_1078 = "_-42K"
 * @identifier _SafeCls_1514 = "_-7s"
 * @identifier _SafeCls_1610 = "_-6"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6061 = "_-82X"
 * @identifier _SafeCls_6144 = "_-Qo"
 * @identifier _SafePkg_222 = "_-IA"
 * @identifier _SafePkg_309 = "_-N1Y"
 * @identifier _SafeStr_6628 = "_-51p"
 * @identifier _SafeStr_6677 = "_-7v"
 * @identifier _SafeStr_7274 = "_-PV"
 * @identifier _SafeStr_8438 = "_-r9"
 * @identifier _SafeStr_8528 = "_-O2G"
 * @identifier _SafeStr_8804 = "_-12h"
 * @identifier _SafeStr_8826 = "_-BI"
 * @identifier _SafeStr_8870 = "_-L1W"
 */
