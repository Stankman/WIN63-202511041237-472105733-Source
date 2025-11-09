package com.sulake.habbo.inventory.trading
{
   import _SafePkg_194._SafeCls_267;
   import _SafePkg_194._SafeCls_756;
   import _SafePkg_194._SafeCls_436;
   import _SafePkg_194._SafeCls_1067;
   import _SafePkg_194._SafeCls_695;
   import _SafePkg_194._SafeCls_375;
   import _SafePkg_194._SafeCls_556;
   import _SafePkg_194._SafeCls_483;
   import _SafePkg_194._SafeCls_702;
   import _SafePkg_194._SafeCls_527;
   import _SafePkg_194._SafeCls_886;
   import _SafePkg_532._SafeCls_531;
   import _SafePkg_532._SafeCls_1015;
   import _SafePkg_1344._SafeCls_1921;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.communication.messages.outgoing.inventory.trading._SafeCls_983;
   import com.sulake.habbo.communication.messages.outgoing.inventory.trading._SafeCls_516;
   import com.sulake.habbo.communication.messages.outgoing.inventory.trading._SafeCls_558;
   import com.sulake.habbo.communication.messages.outgoing.inventory.trading._SafeCls_1017;
   import com.sulake.habbo.communication.messages.outgoing.inventory.trading._SafeCls_1040;
   import com.sulake.habbo.communication.messages.outgoing.inventory.trading._SafeCls_845;
   import com.sulake.habbo.communication.messages.outgoing.inventory.trading._SafeCls_685;
   import com.sulake.habbo.communication.messages.outgoing.inventory.trading._SafeCls_675;
   import com.sulake.habbo.communication.messages.outgoing.inventory.trading._SafeCls_904;
   import com.sulake.habbo.communication.messages.outgoing.inventory.trading._SafeCls_154;
   import com.sulake.habbo.inventory.HabboInventory;
   import com.sulake.habbo.inventory.IInventoryModel;
   import com.sulake.habbo.inventory.collectibles.CollectibleGroupedItem;
   import com.sulake.habbo.inventory.collectibles.CollectiblesModel;
   import com.sulake.habbo.inventory.furni.FurniModel;
   import com.sulake.habbo.inventory.items.FurnitureItem;
   import com.sulake.habbo.inventory.items.GroupItem;
   import com.sulake.habbo.inventory.items._SafeCls_6011;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.notifications._SafeCls_4763;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.habbo.room._SafeCls_6123;
   import com.sulake.habbo.room._SafeCls_5993;
   import com.sulake.habbo.room.object.data.StringArrayStuffData;
   import com.sulake.habbo.sound._SafeCls_4770;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   import flash.events.Event;
   
   public class TradingModel implements IInventoryModel, _SafeCls_5993
   {
      
      public static const MAX_ITEMS_TO_TRADE:uint = 9;
      
      public static const TRADING_STATE_READY:uint = 0;
      
      public static const TRADING_STATE_RUNNING:uint = 1;
      
      public static const TRADING_STATE_COUNTDOWN:uint = 2;
      
      public static const TRADING_STATE_CONFIRMING:uint = 3;
      
      public static const TRADING_STATE_CONFIRMED:uint = 4;
      
      public static const TRADING_STATE_COMPLETED:uint = 5;
      
      public static const TRADING_STATE_CANCELLED:uint = 6;
      
      private var _inventory:HabboInventory;
      
      private var _SafeStr_7240:_SafeCls_55;
      
      private var _roomEngine:IRoomEngine;
      
      private var _communication:_SafeCls_59;
      
      private var _localization:_SafeCls_52;
      
      private var _soundManager:_SafeCls_4770;
      
      private var _SafeStr_6587:TradingView;
      
      private var _notifications:_SafeCls_4763;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_2202:Boolean = false;
      
      private var _SafeStr_2288:uint = 0;
      
      private var _SafeStr_7565:int = -1;
      
      private var _ownUserName:String = "";
      
      private var _ownUserItems:_SafeCls_58;
      
      private var _ownUserNumItems:int = 0;
      
      private var _SafeStr_7898:int = 0;
      
      private var _ownUserNftItems:_SafeCls_58;
      
      private var _ownUserNumNftItems:int = 0;
      
      private var _SafeStr_7190:Boolean = false;
      
      private var _SafeStr_9949:Boolean = false;
      
      private var _SafeStr_8687:int = -1;
      
      private var _otherUserName:String = "";
      
      private var _otherUserItems:_SafeCls_58;
      
      private var _otherUserNumItems:int = 0;
      
      private var _SafeStr_7909:int = 0;
      
      private var _otherUserNftItems:_SafeCls_58;
      
      private var _otherUserNumNftItems:int = 0;
      
      private var _SafeStr_7390:Boolean = false;
      
      private var _SafeStr_2766:Boolean = false;
      
      private var _SafeStr_8374:int = 0;
      
      private var _SafeStr_2711:int = 0;
      
      private var _SafeStr_2706:int = 0;
      
      public function TradingModel(param1:HabboInventory, param2:_SafeCls_4295, param3:_SafeCls_59, param4:_SafeCls_55, param5:IRoomEngine, param6:_SafeCls_52, param7:_SafeCls_4770, param8:_SafeCls_4763)
      {
         super();
         _inventory = param1;
         _communication = param3;
         _SafeStr_7240 = param4;
         _roomEngine = param5;
         _localization = param6;
         _soundManager = param7;
         _SafeStr_6587 = new TradingView(this,param2,param4,param5,param6,param7);
         _notifications = param8;
      }
      
      public static function getGuildFurniType(param1:int, param2:IStuffData) : String
      {
         var _loc5_:int = 0;
         var _loc4_:String = param1.toString();
         var _loc3_:StringArrayStuffData = param2 as StringArrayStuffData;
         if(!_loc3_)
         {
            return _loc4_;
         }
         _loc5_ = 1;
         while(_loc5_ < 5)
         {
            _loc4_ += "," + _loc3_.getValue(_loc5_);
            _loc5_++;
         }
         return _loc4_;
      }
      
      public function get running() : Boolean
      {
         return _SafeStr_2288 != 0;
      }
      
      public function get state() : uint
      {
         return _SafeStr_2288;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get ownUserId() : int
      {
         return _SafeStr_7565;
      }
      
      public function get ownUserName() : String
      {
         return _ownUserName;
      }
      
      public function get ownUserItems() : _SafeCls_58
      {
         return _ownUserItems;
      }
      
      public function get ownUserAccepts() : Boolean
      {
         return _SafeStr_7190;
      }
      
      public function get ownUserCanTrade() : Boolean
      {
         return _SafeStr_9949;
      }
      
      public function get otherUserId() : int
      {
         return _SafeStr_8687;
      }
      
      public function get otherUserName() : String
      {
         return _otherUserName;
      }
      
      public function get otherUserItems() : _SafeCls_58
      {
         return _otherUserItems;
      }
      
      public function get otherUserAccepts() : Boolean
      {
         return _SafeStr_7390;
      }
      
      public function get otherUserCanTrade() : Boolean
      {
         return _SafeStr_2766;
      }
      
      public function get ownUserNftItems() : _SafeCls_58
      {
         return _ownUserNftItems;
      }
      
      public function get ownUserNumNftItems() : int
      {
         return _ownUserNumNftItems;
      }
      
      public function get otherUserNftItems() : _SafeCls_58
      {
         return _otherUserNftItems;
      }
      
      public function get otherUserNumNftItems() : int
      {
         return _otherUserNumNftItems;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_SafeStr_6587 && !_SafeStr_6587.disposed)
            {
               _SafeStr_6587.dispose();
               _SafeStr_6587 = null;
            }
            _inventory = null;
            _communication = null;
            _SafeStr_7240 = null;
            _roomEngine = null;
            _localization = null;
            _disposed = true;
         }
      }
      
      public function startTrading(param1:int, param2:String, param3:Boolean, param4:int, param5:String, param6:Boolean) : void
      {
         _SafeStr_7565 = param1;
         _ownUserName = param2;
         _ownUserItems = new _SafeCls_58();
         _ownUserNftItems = new _SafeCls_58();
         _SafeStr_7190 = false;
         _SafeStr_9949 = param3;
         _SafeStr_8687 = param4;
         _otherUserName = param5;
         _otherUserItems = new _SafeCls_58();
         _otherUserNftItems = new _SafeCls_58();
         _SafeStr_7390 = false;
         _SafeStr_2766 = param6;
         _SafeStr_8374 = 0;
         _SafeStr_2711 = 0;
         _SafeStr_2706 = 0;
         _ownUserNumNftItems = 0;
         _ownUserNumItems = 0;
         _SafeStr_7898 = 0;
         _otherUserNumNftItems = 0;
         _otherUserNumItems = 0;
         _SafeStr_7909 = 0;
         _SafeStr_2202 = true;
         state = 1;
         _SafeStr_6587.setup(param1,param3,param4,param6);
         _SafeStr_6587.updateItemList(_SafeStr_7565);
         _SafeStr_6587.updateItemList(_SafeStr_8687);
         _SafeStr_6587.updateUserInterface();
         _SafeStr_6587.clearItemLists();
         _inventory.toggleInventoryPage("furni");
         _inventory.events.dispatchEvent(new Event("HABBO_INVENTORY_TRACKING_EVENT_TRADING"));
      }
      
      public function close() : void
      {
         if(_SafeStr_2202)
         {
            if(_SafeStr_2288 != 0 && _SafeStr_2288 != 5)
            {
               requestCancelTrading();
               state = 6;
            }
            state = 0;
            _inventory.toggleInventorySubPage("empty");
            _SafeStr_2202 = false;
         }
         _SafeStr_6587.setMinimized(false);
      }
      
      public function isConfirmingWeb3Trade() : Boolean
      {
         return isWeb3Trade() && _SafeStr_2288 == 4;
      }
      
      public function isWeb3Trade() : Boolean
      {
         return requiredSilverFee > 0 || (otherUserNftItems.length > 0 || ownUserNftItems.length > 0);
      }
      
      public function categorySwitch(param1:String) : void
      {
         _SafeStr_6587.setMinimized(param1 != "furni" && param1 != "collectibles");
         _inventory.updateSubView();
      }
      
      public function set state(param1:uint) : void
      {
         _SafeCls_48.log("OLD STATE: " + _SafeStr_2288 + " NEW STATE: " + param1 + " OWN: " + _SafeStr_7190 + " OTHER: " + _SafeStr_7390);
         if(_SafeStr_2288 == param1)
         {
            return;
         }
         switch(int(_SafeStr_2288))
         {
            case 0:
               if(param1 == 1 || param1 == 5)
               {
                  _SafeStr_2288 = param1;
                  _inventory.onTradeActiveChanged();
                  var _loc2_:Boolean = true;
               }
               break;
            case 1:
               if(param1 == 2)
               {
                  _SafeStr_2288 = param1;
                  _loc2_ = true;
                  startConfirmCountdown();
                  break;
               }
               if(param1 == 6)
               {
                  _SafeStr_2288 = param1;
                  _SafeStr_6587.setMinimized(false);
                  _loc2_ = true;
               }
               break;
            case 2:
               if(param1 == 3)
               {
                  _SafeStr_2288 = param1;
                  _loc2_ = true;
                  break;
               }
               if(param1 == 6)
               {
                  _SafeStr_2288 = param1;
                  _SafeStr_6587.setMinimized(false);
                  _loc2_ = true;
                  break;
               }
               if(param1 == 1)
               {
                  _SafeStr_2288 = param1;
                  _loc2_ = true;
                  cancelConfirmCountdown();
               }
               break;
            case 3:
               if(param1 == 4)
               {
                  _SafeStr_2288 = param1;
                  _loc2_ = true;
                  break;
               }
               if(param1 == 5)
               {
                  _SafeStr_2288 = param1;
                  _loc2_ = true;
                  close();
                  break;
               }
               if(param1 == 6)
               {
                  _SafeStr_2288 = param1;
                  _SafeStr_6587.setMinimized(false);
                  _loc2_ = true;
                  close();
               }
               break;
            case 4:
               if(param1 == 5)
               {
                  _SafeStr_2288 = param1;
                  _SafeStr_6587.setMinimized(false);
                  _loc2_ = true;
                  close();
                  break;
               }
               if(param1 == 6)
               {
                  _SafeStr_2288 = param1;
                  _SafeStr_6587.setMinimized(false);
                  _loc2_ = true;
                  close();
               }
               break;
            case 5:
               if(param1 == 0)
               {
                  _SafeStr_2288 = param1;
                  _inventory.onTradeActiveChanged(true);
                  _loc2_ = true;
               }
               break;
            case 6:
               if(param1 == 0)
               {
                  _SafeStr_2288 = param1;
                  _inventory.onTradeActiveChanged();
                  _loc2_ = true;
                  break;
               }
               if(param1 == 1)
               {
                  _SafeStr_2288 = param1;
                  _loc2_ = true;
               }
               break;
            default:
               throw new Error("Unknown trading progress state: \"" + _SafeStr_2288 + "\"");
         }
         throw new Error("Error assigning trading process status! States does not match: (from) " + _SafeStr_2288 + " (to) " + param1);
      }
      
      public function getFurniInventoryModel() : FurniModel
      {
         return _inventory.furniModel;
      }
      
      public function getInventory() : HabboInventory
      {
         return _inventory;
      }
      
      public function updateItemGroupMaps(param1:_SafeCls_1067, param2:_SafeCls_58, param3:_SafeCls_58) : void
      {
         if(_inventory == null)
         {
            return;
         }
         if(_ownUserItems != null)
         {
            _ownUserItems.dispose();
         }
         if(_otherUserItems != null)
         {
            _otherUserItems.dispose();
         }
         if(param1.firstUserID == _SafeStr_7565)
         {
            _ownUserItems = param2;
            _ownUserNumItems = param1.firstUserNumItems;
            _SafeStr_7898 = param1.firstUserNumCredits;
            _otherUserItems = param3;
            _otherUserNumItems = param1.secondUserNumItems;
            _SafeStr_7909 = param1.secondUserNumCredits;
         }
         else
         {
            _ownUserItems = param3;
            _ownUserNumItems = param1.secondUserNumItems;
            _SafeStr_7898 = param1.secondUserNumCredits;
            _otherUserItems = param2;
            _otherUserNumItems = param1.firstUserNumItems;
            _SafeStr_7909 = param1.firstUserNumCredits;
         }
         _SafeStr_7190 = false;
         _SafeStr_7390 = false;
         _SafeStr_6587.updateItemList(_SafeStr_7565);
         _SafeStr_6587.updateItemList(_SafeStr_8687);
         _SafeStr_6587.updateUserInterface();
         var _loc4_:FurniModel = _inventory.furniModel;
         if(_loc4_ != null)
         {
            _loc4_.updateItemLocks();
         }
      }
      
      public function updateNftItems(param1:_SafeCls_58, param2:_SafeCls_58, param3:Number, param4:Number) : *
      {
         if(_inventory == null)
         {
            return;
         }
         if(_ownUserNftItems != null)
         {
            _ownUserNftItems.dispose();
         }
         if(_otherUserNftItems != null)
         {
            _otherUserNftItems.dispose();
         }
         _SafeStr_7190 = false;
         _SafeStr_7390 = false;
         _ownUserNftItems = param1;
         _otherUserNftItems = param2;
         _ownUserNumNftItems = param3;
         _otherUserNumNftItems = param4;
         _SafeStr_6587.updateItemList(_SafeStr_7565);
         _SafeStr_6587.updateItemList(_SafeStr_8687);
         _SafeStr_6587.updateUserInterface();
         var _loc5_:CollectiblesModel = _inventory.collectiblesModel;
         if(_loc5_ != null)
         {
            _loc5_.updateItemLocks();
         }
      }
      
      public function getOwnItemIdsInTrade() : Array
      {
         var _loc5_:GroupItem = null;
         var _loc2_:_SafeCls_6011 = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc1_:Array = [];
         if(_ownUserItems == null || _ownUserItems.disposed)
         {
            return _loc1_;
         }
         _loc3_ = 0;
         while(_loc3_ < _ownUserItems.length)
         {
            _loc5_ = _ownUserItems.getWithIndex(_loc3_) as GroupItem;
            if(_loc5_ != null)
            {
               _loc4_ = 0;
               while(_loc4_ < _loc5_.getTotalCount())
               {
                  _loc2_ = _loc5_.getAt(_loc4_);
                  if(_loc2_ != null)
                  {
                     _loc1_.push(_loc2_.ref);
                  }
                  _loc4_++;
               }
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function get ownUserNumItems() : int
      {
         return _ownUserNumItems;
      }
      
      public function get ownHasAnyOffer() : Boolean
      {
         return _ownUserItems.length > 0 || _ownUserNftItems.length > 0;
      }
      
      public function get ownUserNumItemsTotal() : int
      {
         return _ownUserNumItems + _ownUserNumNftItems;
      }
      
      public function get ownUserNumCredits() : int
      {
         return _SafeStr_7898;
      }
      
      public function get otherUserNumItems() : int
      {
         return _otherUserNumItems;
      }
      
      public function get otherHasAnyOffer() : Boolean
      {
         return _otherUserItems.length > 0 || _otherUserNftItems.length > 0;
      }
      
      public function get otherUserNumItemsTotal() : int
      {
         return _otherUserNumItems + _otherUserNumNftItems;
      }
      
      public function get otherUserNumCredits() : int
      {
         return _SafeStr_7909;
      }
      
      public function getWindowContainer() : _SafeCls_5986
      {
         return _SafeStr_6587.getWindowContainer();
      }
      
      public function requestInitialization() : void
      {
      }
      
      public function subCategorySwitch(param1:String) : void
      {
         if(_SafeStr_2202)
         {
            if(_SafeStr_2288 != 0)
            {
               requestCancelTrading();
            }
         }
      }
      
      public function closingInventoryView() : void
      {
         if(_SafeStr_2202)
         {
            if(isConfirmingWeb3Trade())
            {
               _notifications.addItem(_localization.getLocalization("tradingdialog.minimize_web3"),"info","icon_curator_stamp_large_png");
            }
            else
            {
               close();
            }
         }
      }
      
      public function startConfirmCountdown() : void
      {
         _SafeStr_6587.startConfirmCountdown();
      }
      
      public function cancelConfirmCountdown() : void
      {
         _SafeStr_6587.cancelConfirmCountdown();
      }
      
      public function confirmCountdownReady() : void
      {
         if(_SafeStr_2288 == 2)
         {
            state = 3;
         }
      }
      
      public function getItemImage(param1:FurnitureItem) : BitmapData
      {
         var _loc2_:_SafeCls_6123 = null;
         if(!param1.isWallItem)
         {
            _loc2_ = _roomEngine.getFurnitureImage(param1.type,new Vector3d(180,0,0),64,this,0,String(param1.extra),-1,-1,param1.stuffData);
         }
         else
         {
            _loc2_ = _roomEngine.getWallItemImage(param1.type,new Vector3d(180,0,0),64,this,0,param1.stuffData.getLegacyString());
         }
         return _loc2_.data as BitmapData;
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         _SafeStr_6587.updateItemImage(param1,param2);
      }
      
      public function imageFailed(param1:int) : void
      {
      }
      
      public function handleMessageEvent(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_695 = null;
         var _loc4_:_SafeCls_756 = null;
         var _loc3_:_SafeCls_1921 = null;
         var _loc5_:_SafeCls_527 = null;
         if(param1 is _SafeCls_886)
         {
            _SafeCls_48.log("TRADING::TradingOpenFailedEvent");
            if(_SafeCls_886(param1).getParser().reason == 7 || _SafeCls_886(param1).getParser().reason == 8)
            {
               _SafeStr_6587.alertPopup(2);
            }
            else
            {
               _SafeStr_6587.alertTradeOpenFailed(_SafeCls_886(param1));
            }
         }
         else if(param1 is _SafeCls_436)
         {
            _SafeCls_48.log("TRADING::TradingAcceptEvent");
            if(_SafeCls_436(param1).userID == _SafeStr_7565)
            {
               _SafeStr_7190 = _SafeCls_436(param1).userAccepts != 0;
            }
            else
            {
               _SafeStr_7390 = _SafeCls_436(param1).userAccepts != 0;
            }
            _SafeStr_6587.updateUserInterface();
         }
         else if(param1 is _SafeCls_267)
         {
            _SafeCls_48.log("TRADING::TradingConfirmationEvent");
            state = 2;
         }
         else if(param1 is _SafeCls_702)
         {
            _SafeCls_48.log("TRADING::TradingCompletedEvent");
            if(isConfirmingWeb3Trade())
            {
               _notifications.addItem(_localization.getLocalization("tradingdialog.done_messsage"),"info","icon_curator_stamp_large_png");
            }
            state = 5;
         }
         else if(param1 is _SafeCls_695)
         {
            _SafeCls_48.log("TRADING::TradingCloseEvent");
            if(!_SafeStr_2202)
            {
               _SafeCls_48.log("Received TradingCloseEvent, but trading already stopped!!!");
               return;
            }
            _loc2_ = param1 as _SafeCls_695;
            if(_loc2_.getParser().reason == 1)
            {
               if(_inventory.getBoolean("trading.commiterror.enabled"))
               {
                  _SafeStr_6587.windowManager.simpleAlert("${inventory.trading.notification.title}","${inventory.trading.notification.commiterror.caption}","${inventory.trading.notification.commiterror.info}");
               }
            }
            else if(_loc2_.getParser().userID != _SafeStr_7565)
            {
               _SafeStr_6587.alertPopup(1);
            }
            close();
         }
         else if(param1 is _SafeCls_556)
         {
            _SafeCls_48.log("TRADING::TradingNotOpenEvent");
         }
         else if(param1 is _SafeCls_375)
         {
            _SafeStr_6587.showOtherUserNotification("${inventory.trading.warning.others_account_disabled}");
         }
         else if(param1 is _SafeCls_483)
         {
            _SafeStr_6587.showOwnUserNotification("${inventory.trading.warning.own_account_disabled}");
         }
         else if(param1 is _SafeCls_756)
         {
            _loc4_ = param1 as _SafeCls_756;
            _loc3_ = _loc4_.getParser();
            _SafeStr_2711 = _loc3_.playerSilver;
            _SafeStr_2706 = _loc3_.otherPlayerSilver;
            _SafeStr_6587.updateUserInterface();
         }
         else if(param1 is _SafeCls_527)
         {
            _loc5_ = param1 as _SafeCls_527;
            _SafeStr_8374 = _loc5_.getParser().silverFee;
            _SafeStr_6587.updateUserInterface();
         }
         else
         {
            _SafeCls_48.log("TRADING/Unknown message event: " + param1);
         }
      }
      
      public function tradeFeeReached() : Boolean
      {
         return _SafeStr_2711 + _SafeStr_2706 >= _SafeStr_8374;
      }
      
      public function requestFurniViewOpen() : void
      {
         _inventory.toggleInventoryPage("furni");
      }
      
      public function requestOpenTrading(param1:int) : void
      {
         _communication.connection.send(new _SafeCls_558(param1));
      }
      
      public function requestAddItemsToTrading(param1:Vector.<int>, param2:Boolean, param3:int, param4:int, param5:Boolean, param6:IStuffData) : void
      {
         var _loc8_:* = undefined;
         if(!param5 && param1.length > 0)
         {
            _communication.connection.send(new _SafeCls_1017(param1.pop()));
         }
         else
         {
            _loc8_ = new Vector.<int>();
            for each(var _loc7_ in param1)
            {
               if(canAddItemToTrade(param2,param3,param4,param5,param6))
               {
                  _loc8_.push(_loc7_);
               }
            }
            if(_loc8_.length > 0)
            {
               if(_loc8_.length == 1)
               {
                  _communication.connection.send(new _SafeCls_1017(_loc8_.pop()));
               }
               else
               {
                  _communication.connection.send(new _SafeCls_516(_loc8_));
               }
            }
         }
      }
      
      public function requestAddNftsToTrading(param1:Vector.<Number>) : void
      {
         var _loc3_:Vector.<int> = new Vector.<int>();
         for each(var _loc2_ in param1)
         {
            _loc3_.push(int(_loc2_));
         }
         _communication.connection.send(new _SafeCls_1015(_loc3_));
      }
      
      public function canAddItemToTrade(param1:Boolean, param2:int, param3:int, param4:Boolean, param5:IStuffData) : Boolean
      {
         var _loc6_:String = null;
         if(_SafeStr_7190)
         {
            return false;
         }
         if(_ownUserItems == null)
         {
            return false;
         }
         if(_ownUserItems.length < 9)
         {
            return true;
         }
         if(!param4)
         {
            return false;
         }
         _loc6_ = String(param2);
         if(param3 == 6)
         {
            _loc6_ = String(param2) + "poster" + param5.getLegacyString();
         }
         else if(param3 == 17)
         {
            _loc6_ = getGuildFurniType(param2,param5);
         }
         else
         {
            _loc6_ = (param1 ? "I" : "S") + _loc6_;
         }
         return _ownUserItems.getValue(_loc6_) != null;
      }
      
      public function requestRemoveItemFromTrading(param1:int) : void
      {
         var _loc3_:_SafeCls_6011 = null;
         if(_SafeStr_7190)
         {
            return;
         }
         var _loc2_:int = int(ownUserItems.length);
         if(param1 >= _loc2_)
         {
            var _loc5_:CollectibleGroupedItem = ownUserNftItems.getWithIndex(param1 - _loc2_);
            if(_loc5_ != null)
            {
               var _loc4_:Vector.<Number> = null.pop(1);
               if(_loc4_ != null && undefined.length == 1)
               {
                  _communication.connection.send(new _SafeCls_531(undefined[0]));
               }
            }
            return;
         }
         var _loc6_:GroupItem = ownUserItems.getWithIndex(param1);
         if(_loc6_)
         {
            _loc3_ = _loc6_.peek();
            if(_loc3_)
            {
               _communication.connection.send(new _SafeCls_845(_loc3_.id));
            }
         }
      }
      
      public function requestAcceptTrading() : void
      {
         _communication.connection.send(new _SafeCls_1040());
      }
      
      public function requestUnacceptTrading() : void
      {
         _communication.connection.send(new _SafeCls_983());
      }
      
      public function requestConfirmAcceptTrading() : void
      {
         state = 4;
         _communication.connection.send(new _SafeCls_675());
      }
      
      public function requestConfirmDeclineTrading() : void
      {
         _communication.connection.send(new _SafeCls_904());
      }
      
      public function requestCancelTrading() : void
      {
         if(!isConfirmingWeb3Trade())
         {
            _communication.connection.send(new _SafeCls_685());
         }
      }
      
      public function addSilverFee(param1:Boolean) : void
      {
         _communication.connection.send(new _SafeCls_154(param1));
      }
      
      public function isCreditFurniPresent() : Boolean
      {
         return _SafeStr_7898 > 0 || _SafeStr_7909 > 0;
      }
      
      private function get citizenshipTalentTrackEnabled() : Boolean
      {
         return _inventory.getBoolean("talent.track.citizenship.enabled");
      }
      
      public function updateView() : void
      {
      }
      
      public function selectItemById(param1:String) : void
      {
         _SafeCls_48.log("NOT SUPPORTED: TRADING VIEW SELECT BY ID");
      }
      
      public function get requiredSilverFee() : int
      {
         return _SafeStr_8374;
      }
      
      public function get playerSilver() : int
      {
         return _SafeStr_2711;
      }
      
      public function get otherPlayerSilver() : int
      {
         return _SafeStr_2706;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_154 = "_-xv"
 * @identifier _SafeCls_267 = "_-3n"
 * @identifier _SafeCls_375 = "_-W1t"
 * @identifier _SafeCls_436 = "_-CI"
 * @identifier _SafeCls_483 = "_-iG"
 * @identifier _SafeCls_516 = "_-C2x"
 * @identifier _SafeCls_527 = "_-nf"
 * @identifier _SafeCls_531 = "_-B2Y"
 * @identifier _SafeCls_556 = "_-bW"
 * @identifier _SafeCls_558 = "_-P1f"
 * @identifier _SafeCls_675 = "_-m1t"
 * @identifier _SafeCls_685 = "_-Z1H"
 * @identifier _SafeCls_695 = "_-MH"
 * @identifier _SafeCls_702 = "_-n1O"
 * @identifier _SafeCls_756 = "_-517"
 * @identifier _SafeCls_845 = "_-Ww"
 * @identifier _SafeCls_886 = "_-r1i"
 * @identifier _SafeCls_904 = "_-r1W"
 * @identifier _SafeCls_983 = "_-22Y"
 * @identifier _SafeCls_1015 = "_-x1U"
 * @identifier _SafeCls_1017 = "_-RS"
 * @identifier _SafeCls_1040 = "_-TI"
 * @identifier _SafeCls_1067 = "_-Gx"
 * @identifier _SafeCls_1921 = "_-Ac"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4763 = "_-N21"
 * @identifier _SafeCls_4770 = "_-51W"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5993 = "_-y1q"
 * @identifier _SafeCls_6011 = "_-zr"
 * @identifier _SafeCls_6123 = "_-d1X"
 * @identifier _SafePkg_194 = "_-7a"
 * @identifier _SafePkg_532 = "_-OB"
 * @identifier _SafePkg_1344 = "_-W1D"
 * @identifier _SafeStr_2202 = "_-A1C"
 * @identifier _SafeStr_2288 = "_-6c"
 * @identifier _SafeStr_2706 = "_-N1k"
 * @identifier _SafeStr_2711 = "_-E2u"
 * @identifier _SafeStr_2766 = "_-K2l"
 * @identifier _SafeStr_6587 = "_-l1s"
 * @identifier _SafeStr_7190 = "_-Ef"
 * @identifier _SafeStr_7240 = "_-825"
 * @identifier _SafeStr_7390 = "_-HC"
 * @identifier _SafeStr_7565 = "_-W7"
 * @identifier _SafeStr_7898 = "_-a1Q"
 * @identifier _SafeStr_7909 = "_-rO"
 * @identifier _SafeStr_8374 = "_-M2q"
 * @identifier _SafeStr_8687 = "_-Yu"
 * @identifier _SafeStr_9949 = "_-q1n"
 */
