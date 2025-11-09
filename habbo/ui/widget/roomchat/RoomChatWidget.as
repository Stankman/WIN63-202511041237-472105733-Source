package com.sulake.habbo.ui.widget.roomchat
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_53;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components._SafeCls_6080;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.ui.IRoomDesktop;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.handler.ChatWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.ui.widget.events.RoomWidgetChatUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetRoomViewUpdateEvent;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetChatSelectAvatarMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetRoomObjectMessage;
   import com.sulake.habbo.ui.widget.roomchat.style.ChatBubbleFactory;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.room.utils.RoomEnterEffect;
   import flash.display.BitmapData;
   import flash.events.IEventDispatcher;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.getTimer;
   
   public class RoomChatWidget extends RoomWidgetBase implements _SafeCls_75
   {
      
      private static var _SafeStr_7368:ChatBubbleFactory = null;
      
      private static const CHAT_ITEM_LEVEL_HEIGHT:int = 19;
      
      private static const CHAT_ITEM_LEVEL_HEIGHT_SMALL:int = 10;
      
      private static const CHAT_ITEM_NONVISIBLE_MARGIN:int = 20;
      
      private static const CHAT_ITEM_REAL_HEIGHT:int = 32;
      
      private static const ANIMATION_STEP_INTERVAL_MS:int = 25;
      
      private static const ANIMATION_TIMEOUT_MS:int = 4000;
      
      private static const ANIMATION_TIMEOUT_SLOW_MS:int = 6000;
      
      private static const ANIMATION_STEP_PIXELS:int = 3;
      
      private static const MAX_BUFFER_SIZE:int = 1;
      
      private static const MAX_FAST_LEVELS_LORES:int = 8;
      
      private static const MAX_FAST_LEVELS_MIDRES:int = 10;
      
      private static const MAX_FAST_LEVELS_HIRES:int = 12;
      
      private static const MAX_SLOW_LEVELS:int = 0;
      
      private static const CHAT_AREA_HEIGHT_LORES:int = 171;
      
      private static const CHAT_AREA_HEIGHT_MIDRES:int = 209;
      
      private static const CHAT_AREA_HEIGHT_HIRES:int = 247;
      
      private static const CHAT_AREA_MARGIN_BOTTOM:int = 23;
      
      private static const FRIEND_BAR_MARGIN:int = 40;
      
      private static const DESKTOP_WINDOW_LAYER:uint = 1;
      
      private static const _SafeStr_10421:int = 750;
      
      private static const _SafeStr_10465:int = 1000;
      
      private var _timeoutTime:int = 0;
      
      private var _SafeStr_7981:int = 0;
      
      private var _SafeStr_6588:_SafeCls_5986;
      
      private var _SafeStr_7015:IItemListWindow;
      
      private var _SafeStr_6742:_SafeCls_5986;
      
      private var _itemList:Array = [];
      
      private var _SafeStr_6650:Array = [];
      
      private var _movingItems:Array = [];
      
      private var _SafeStr_9838:int;
      
      private var _SafeStr_9926:int = 0;
      
      private var _SafeStr_7487:Number = 1;
      
      private var _SafeStr_2303:String;
      
      private var _SafeStr_8119:Number = 1;
      
      private var _SafeStr_9398:Number = 0;
      
      private var _cameraOffset:Point = new Point();
      
      private var _historyViewer:RoomChatHistoryViewer;
      
      private var _SafeStr_7087:Boolean = false;
      
      private var _SafeStr_8889:Boolean = false;
      
      private var _SafeStr_6578:_SafeCls_54 = null;
      
      private var _config:_SafeCls_53;
      
      private var _SafeStr_9805:int = 150;
      
      private var _SafeStr_6797:int;
      
      private var _SafeStr_7729:int = 19;
      
      private var _SafeStr_10177:int = 100;
      
      private var _SafeStr_10189:int = 205;
      
      private var _SafeStr_7591:int;
      
      private var _maxFastLevels:int;
      
      public function RoomChatWidget(param1:IRoomWidgetHandler, param2:_SafeCls_4295, param3:_SafeCls_55, param4:_SafeCls_52, param5:_SafeCls_53, param6:int, param7:_SafeCls_54)
      {
         super(param1,param2,param3,param4);
         (param1 as ChatWidgetHandler).widget = this;
         _config = param5;
         _SafeStr_9838 = param6;
         var _loc9_:_SafeCls_6080 = param2.getDesktop(1);
         if(_loc9_.height >= 1000)
         {
            _SafeStr_7591 = 247;
            _maxFastLevels = 12;
            _SafeCls_48.log("Hi-res chat desktop selected");
         }
         else if(_loc9_.height >= 750)
         {
            _SafeStr_7591 = 209;
            _maxFastLevels = 10;
            _SafeCls_48.log("Mid-res chat desktop selected");
         }
         else
         {
            _SafeStr_7591 = 171;
            _maxFastLevels = 12;
            _SafeCls_48.log("Lo-res chat desktop selected");
         }
         _SafeStr_6797 = _SafeStr_7591 + 23;
         _SafeStr_6588 = param2.createWindow("chat_container","",4,0,0,new Rectangle(0,0,200,_SafeStr_6797 + 39),null,0) as _SafeCls_5986;
         _SafeStr_6588.background = true;
         _SafeStr_6588.color = 33554431;
         _SafeStr_6588.tags.push("room_widget_chat");
         _SafeStr_7015 = param2.createWindow("chat_contentlist","",50,0,0x10 | 0x0880,new Rectangle(0,0,200,_SafeStr_6797),null,0) as IItemListWindow;
         _SafeStr_7015.disableAutodrag = true;
         _SafeStr_6588.addChild(_SafeStr_7015);
         _SafeStr_6742 = param2.createWindow("chat_active_content","",4,0,16,new Rectangle(0,0,200,_SafeStr_6797),null,0) as _SafeCls_5986;
         _SafeStr_6742.clipping = false;
         _SafeStr_7015.addListItem(_SafeStr_6742);
         _historyViewer = new RoomChatHistoryViewer(this,param2,_SafeStr_6588,param3);
         _SafeStr_2303 = param5.getProperty("site.url");
         _SafeStr_9805 = param5.getInteger("chat.history.item.max.count",150);
         var _loc8_:Boolean = param5.getBoolean("chat.history.disabled") || isGameSession;
         if(_historyViewer != null)
         {
            _historyViewer.disabled = _loc8_;
         }
         if(param7 != null)
         {
            _SafeStr_6578 = param7;
            _SafeStr_6578.registerUpdateReceiver(this,1);
         }
         if(!_SafeStr_7368)
         {
            _SafeStr_7368 = new ChatBubbleFactory(param3,param2,XML(_assets.getAssetByName("roomchat_styles_chatstyles_xml").content));
         }
      }
      
      public static function get chatBubbleFactory() : ChatBubbleFactory
      {
         return _SafeStr_7368;
      }
      
      override public function get mainWindow() : _SafeCls_5959
      {
         return _SafeStr_6588;
      }
      
      public function get config() : _SafeCls_53
      {
         return _config;
      }
      
      public function get handler() : ChatWidgetHandler
      {
         return _SafeStr_6562 as ChatWidgetHandler;
      }
      
      private function clearChatItems() : void
      {
         var _loc1_:RoomChatItem = null;
         while(_movingItems.length > 0)
         {
            _loc1_ = _movingItems.shift();
         }
         while(_itemList.length > 0)
         {
            _loc1_ = _itemList.shift();
            _loc1_.dispose();
         }
         while(_SafeStr_6650.length > 0)
         {
            _loc1_ = _SafeStr_6650.shift();
            _loc1_.dispose();
         }
      }
      
      override public function reuse(param1:IRoomDesktop) : void
      {
         super.reuse(param1);
         _SafeStr_6588.background = true;
         _SafeStr_6588.color = 33554431;
      }
      
      override public function release() : void
      {
         clearChatItems();
         super.release();
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         clearChatItems();
         _historyViewer.dispose();
         _historyViewer = null;
         _SafeStr_6588.dispose();
         if(_SafeStr_6578 != null)
         {
            _SafeStr_6578.removeUpdateReceiver(this);
            _SafeStr_6578 = null;
         }
         super.dispose();
      }
      
      public function update(param1:uint) : void
      {
         var _loc2_:int = 0;
         if(getTimer() > _timeoutTime && _timeoutTime > 0)
         {
            _timeoutTime = -1;
            animationStart();
         }
         if(_SafeStr_7087)
         {
            _loc2_ = param1 / 25 * 3;
            if(_loc2_ + _SafeStr_7981 > _SafeStr_7729)
            {
               _loc2_ = _SafeStr_7729 - _SafeStr_7981;
            }
            if(_loc2_ > 0)
            {
               moveItemsUp(_loc2_);
               _SafeStr_7981 += _loc2_;
            }
            if(_SafeStr_7981 >= _SafeStr_7729)
            {
               _SafeStr_7729 = 19;
               _SafeStr_7981 = 0;
               animationStop();
               processBuffer();
               _timeoutTime = getTimer() + 4000;
            }
         }
         if(_historyViewer != null)
         {
            _historyViewer.update(param1);
         }
      }
      
      override public function registerUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.addEventListener("RWCUE_EVENT_CHAT",onChatMessage);
         param1.addEventListener("RWRVUE_ROOM_VIEW_SIZE_CHANGED",onRoomViewUpdate);
         param1.addEventListener("RWRVUE_ROOM_VIEW_POSITION_CHANGED",onRoomViewUpdate);
         param1.addEventListener("RWRVUE_ROOM_VIEW_SCALE_CHANGED",onRoomViewUpdate);
         super.registerUpdateEvents(param1);
      }
      
      override public function unregisterUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.removeEventListener("RWCUE_EVENT_CHAT",onChatMessage);
         param1.removeEventListener("RWRVUE_ROOM_VIEW_SIZE_CHANGED",onRoomViewUpdate);
         param1.removeEventListener("RWRVUE_ROOM_VIEW_POSITION_CHANGED",onRoomViewUpdate);
         param1.removeEventListener("RWRVUE_ROOM_VIEW_SCALE_CHANGED",onRoomViewUpdate);
      }
      
      private function onChatMessage(param1:RoomWidgetChatUpdateEvent) : void
      {
         if(RoomEnterEffect.isRunning() && param1.chatType != 1)
         {
            return;
         }
         var _loc2_:RoomChatItem = new RoomChatItem(this,windowManager,assets,getFreeItemId(),localizations,_SafeStr_2303);
         _loc2_.define(param1);
         addChatItem(_loc2_);
      }
      
      public function addChatMessage(param1:String, param2:String, param3:int, param4:BitmapData, param5:uint, param6:Boolean) : void
      {
         var _loc7_:RoomChatItem = new RoomChatItem(this,windowManager,assets,getFreeItemId(),localizations,_SafeStr_2303);
         _loc7_.message = param1;
         _loc7_.senderName = param2;
         _loc7_.senderX = param3;
         _loc7_.senderImage = param4;
         _loc7_.senderColor = param5;
         if(param6)
         {
            _loc7_.chatType = 5;
         }
         _loc7_.renderView();
         addChatItem(_loc7_);
      }
      
      private function addChatItem(param1:RoomChatItem) : void
      {
         if(_SafeStr_8119 != 1)
         {
            param1.senderX /= _SafeStr_8119;
         }
         param1.senderX -= _cameraOffset.x;
         setChatItemLocHorizontal(param1);
         _SafeStr_6650.push(param1);
         processBuffer();
      }
      
      private function onRoomViewUpdate(param1:RoomWidgetRoomViewUpdateEvent) : void
      {
         var _loc2_:Rectangle = param1.rect;
         if(param1.scale > 0)
         {
            if(_SafeStr_9398 == 0)
            {
               _SafeStr_9398 = param1.scale;
            }
            else
            {
               _SafeStr_8119 = param1.scale / _SafeStr_9398;
            }
         }
         if(param1.positionDelta != null)
         {
            _cameraOffset.x += param1.positionDelta.x / _SafeStr_8119;
            _cameraOffset.y += param1.positionDelta.y / _SafeStr_8119;
         }
         if(param1.rect != null)
         {
            if(_historyViewer == null)
            {
               return;
            }
            _SafeStr_6588.width = _loc2_.width;
            _SafeStr_6588.height = _SafeStr_6797 + _historyViewer.pulldownBarHeight;
            _SafeStr_7015.width = _SafeStr_6588.width - _historyViewer.scrollbarWidth;
            _SafeStr_7015.height = _SafeStr_6797;
            _SafeStr_7015.x = _SafeStr_6588.x;
            _SafeStr_7015.y = _SafeStr_6588.y;
            _SafeStr_6742.width = _SafeStr_6588.width - _historyViewer.scrollbarWidth;
            _SafeStr_6742.height = _SafeStr_6797;
            if(historyViewerActive())
            {
               reAlignItemsToHistoryContent();
            }
            _historyViewer.containerResized(_SafeStr_6588.rectangle,true);
         }
         alignItems();
      }
      
      private function processBuffer() : void
      {
         if(_SafeStr_7087)
         {
            return;
         }
         if(_SafeStr_6650.length == 0)
         {
            return;
         }
         while(_SafeStr_6650.length > 1 || historyViewerActive() && _SafeStr_6650.length > 0)
         {
            activateItemFromBuffer();
         }
         var _loc1_:Boolean = false;
         if(_itemList.length == 0)
         {
            _loc1_ = true;
         }
         else
         {
            _loc1_ = checkLastItemAllowsAdding(_SafeStr_6650[0]);
         }
         if(_loc1_)
         {
            activateItemFromBuffer();
            _timeoutTime = getTimer() + 4000;
         }
         else
         {
            if(_itemList.length > 0 && _SafeStr_6650.length > 0)
            {
               _SafeStr_7729 = getItemSpacing(_itemList[_itemList.length - 1],_SafeStr_6650[0]);
            }
            else
            {
               _SafeStr_7729 = 19;
            }
            animationStart();
         }
      }
      
      private function activateItemFromBuffer() : void
      {
         var _loc2_:RoomChatItem = null;
         var _loc3_:_SafeCls_5986 = null;
         var _loc1_:int = 0;
         if(_SafeStr_6650.length == 0)
         {
            return;
         }
         if(historyViewerMinimized())
         {
            resetArea();
            hideHistoryViewer();
         }
         if(!checkLastItemAllowsAdding(_SafeStr_6650[0]))
         {
            selectItemsToMove();
            moveItemsUp(getItemSpacing(_itemList[_itemList.length - 1],_SafeStr_6650[0]));
            if(!checkLastItemAllowsAdding(_SafeStr_6650[0]))
            {
               _SafeStr_6742.height += 19;
               if(_historyViewer != null)
               {
                  _historyViewer.containerResized(_SafeStr_6588.rectangle);
               }
            }
         }
         _loc2_ = _SafeStr_6650.shift();
         if(_loc2_ != null)
         {
            _loc2_.renderView();
            _loc3_ = _loc2_.view;
            if(_loc3_ != null)
            {
               _SafeStr_6742.addChild(_loc3_);
               _loc2_.timeStamp = new Date().time;
               _itemList.push(_loc2_);
               _loc1_ = 0;
               if(_itemList.length > 1)
               {
                  _loc1_ = int(_itemList[_itemList.length - 2].screenLevel);
                  if(historyViewerActive())
                  {
                     _loc2_.screenLevel = _loc1_ + 1;
                  }
                  else
                  {
                     _loc2_.screenLevel = _loc1_ + Math.max(_SafeStr_7487,1);
                  }
               }
               else
               {
                  _loc2_.screenLevel = 100;
               }
               _loc2_.aboveLevels = _SafeStr_7487;
               if(_loc2_.aboveLevels > _maxFastLevels + 0 + 2)
               {
                  _loc2_.aboveLevels = _maxFastLevels + 0 + 2;
               }
               _SafeStr_7487 = 0;
               setChatItemLocHorizontal(_loc2_);
               setChatItemLocVertical(_loc2_);
               setChatItemRenderable(_loc2_);
            }
         }
      }
      
      private function checkLastItemAllowsAdding(param1:RoomChatItem) : Boolean
      {
         if(_itemList.length == 0)
         {
            return true;
         }
         var _loc2_:RoomChatItem = _itemList[_itemList.length - 1];
         if(param1 == null || _loc2_ == null)
         {
            return false;
         }
         if(_loc2_.view == null)
         {
            return true;
         }
         if(_SafeStr_6742.bottom - (_SafeStr_6742.y + _loc2_.y + _loc2_.height) - 23 <= getItemSpacing(_loc2_,param1))
         {
            return false;
         }
         return true;
      }
      
      public function alignItems() : void
      {
         var _loc3_:int = 0;
         var _loc1_:RoomChatItem = null;
         if(_historyViewer == null)
         {
            return;
         }
         _loc3_ = _itemList.length - 1;
         while(_loc3_ >= 0)
         {
            _loc1_ = _itemList[_loc3_];
            if(_loc1_ != null)
            {
               setChatItemLocHorizontal(_loc1_);
               setChatItemLocVertical(_loc1_);
            }
            _loc3_--;
         }
         _loc3_ = 0;
         while(_loc3_ < _itemList.length)
         {
            _loc1_ = _itemList[_loc3_];
            if(_loc1_ != null)
            {
               setChatItemRenderable(_loc1_);
            }
            _loc3_++;
         }
         _loc3_ = 0;
         while(_loc3_ < _SafeStr_6650.length)
         {
            _loc1_ = _SafeStr_6650[_loc3_];
            if(_loc1_ != null)
            {
               setChatItemLocHorizontal(_loc1_);
            }
            _loc3_++;
         }
      }
      
      private function animationStart() : void
      {
         if(_SafeStr_7087)
         {
            return;
         }
         selectItemsToMove();
         _SafeStr_7087 = true;
      }
      
      private function animationStop() : void
      {
         _SafeStr_7087 = false;
      }
      
      private function selectItemsToMove() : void
      {
         if(_SafeStr_7087)
         {
            return;
         }
         purgeItems();
         _movingItems = [];
         var _loc2_:int = new Date().time;
         var _loc4_:int = 0;
         if(_itemList.length == 0)
         {
            _SafeStr_7487 = 1;
            return;
         }
         if(historyViewerActive())
         {
            return;
         }
         _SafeStr_7487 = _SafeStr_7487 + 1;
         var _loc3_:int = _itemList.length - 1;
         while(true)
         {
            var _loc1_:RoomChatItem = _itemList[0];
            if(null.view != null)
            {
               if(null.screenLevel > 0 || null.screenLevel == _loc4_ - 1 || _loc2_ - null.timeStamp >= 6000)
               {
                  null.timeStamp = _loc2_;
                  _loc4_ = int(null.screenLevel);
                  null.screenLevel--;
                  _movingItems.push(null);
               }
            }
            _loc3_--;
         }
      }
      
      private function moveItemsUp(param1:int) : void
      {
         var _loc5_:int = 0;
         if(_movingItems == null)
         {
            return;
         }
         if(_movingItems.length == 0)
         {
            return;
         }
         var _loc3_:RoomChatItem = null;
         _loc5_ = _movingItems.length - 1;
         while(_loc5_ >= 0)
         {
            _loc3_ = _movingItems[_loc5_];
            if(_loc3_ != null)
            {
               var _loc4_:int = int(_itemList.indexOf(_loc3_));
               var _loc2_:Boolean = true;
               if(historyViewerActive())
               {
                  if(_loc3_.y - param1 + _loc3_.height < 0)
                  {
                     _loc2_ = false;
                  }
               }
            }
            _loc5_--;
         }
      }
      
      private function setChatItemLocHorizontal(param1:RoomChatItem) : void
      {
         var _loc4_:* = NaN;
         var _loc5_:* = NaN;
         if(param1 == null || _historyViewer == null)
         {
            return;
         }
         var _loc2_:Number = (param1.senderX + _cameraOffset.x) * _SafeStr_8119;
         var _loc3_:Number = _loc2_ - param1.width / 2;
         var _loc8_:Number = _loc3_ + param1.width;
         var _loc7_:Number = -_SafeStr_6588.width / 2 - 20 + _SafeStr_10177;
         var _loc6_:Number = _SafeStr_6588.width / 2 + 20 - _historyViewer.scrollbarWidth - _SafeStr_10189;
         var _loc9_:Boolean = _loc3_ >= _loc7_ && _loc3_ <= _loc6_;
         var _loc10_:Boolean = _loc8_ >= _loc7_ && _loc8_ <= _loc6_;
         if(_loc9_ && _loc10_)
         {
            _loc5_ = _loc4_ = _loc3_;
         }
         else if(_loc2_ >= 0)
         {
            _loc4_ = _loc6_ - param1.width;
         }
         else
         {
            _loc4_ = _loc7_;
         }
         param1.x = _loc4_ + _SafeStr_6588.width / 2 + _SafeStr_6588.x;
         if(_loc2_ < _loc7_ || _loc2_ > _loc6_)
         {
            param1.hidePointer();
         }
         else
         {
            param1.setPointerOffset(_loc3_ - _loc4_);
         }
      }
      
      private function setChatItemLocVertical(param1:RoomChatItem) : void
      {
         var _loc4_:Number = NaN;
         var _loc3_:Number = NaN;
         if(param1 != null)
         {
            var _loc2_:int = int(_itemList.indexOf(param1));
            _loc4_ = historyViewerActive() ? 0 : _SafeStr_7487;
            if(0 == _itemList.length - 1)
            {
               param1.y = getAreaBottom() - (_loc4_ + 1) * 19 - 23;
            }
            else
            {
               _loc3_ = Number(_itemList[0 + 1].aboveLevels);
               if(_loc3_ < 2)
               {
                  param1.y = _itemList[0 + 1].y - getItemSpacing(param1,_itemList[0 + 1]);
               }
               else
               {
                  param1.y = _itemList[0 + 1].y - _loc3_ * 19;
               }
            }
         }
      }
      
      private function setChatItemRenderable(param1:RoomChatItem) : void
      {
         if(param1 != null)
         {
            if(param1.y < -32)
            {
               if(param1.view != null)
               {
                  _SafeStr_6742.removeChild(param1.view);
                  param1.hideView();
               }
            }
            else if(param1.view == null)
            {
               param1.renderView();
               if(param1.view != null)
               {
                  _SafeStr_6742.addChild(param1.view);
               }
            }
         }
      }
      
      public function getTotalContentHeight() : int
      {
         var _loc1_:RoomChatItem = null;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _itemList.length)
         {
            _loc1_ = _itemList[_loc3_];
            if(_loc1_ != null)
            {
               if(_loc3_ == 0)
               {
                  _loc2_ += 19;
               }
               else
               {
                  _loc2_ += getItemSpacing(_itemList[_loc3_ - 1],_loc1_);
               }
               _loc2_ += (_loc1_.aboveLevels - 1) * 19;
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      private function getAreaBottom() : Number
      {
         if(historyViewerActive())
         {
            return _SafeStr_6742.height;
         }
         return _SafeStr_6797 + _SafeStr_6588.y;
      }
      
      private function getItemSpacing(param1:RoomChatItem, param2:RoomChatItem) : Number
      {
         var _loc3_:int = chatBubbleFactory.getActualBubbleHeight(param1.chatStyle);
         if(param1.checkOverlap(_loc3_,param2.x,param1.y,param2.width,param2.height))
         {
            return 19;
         }
         return 10;
      }
      
      private function purgeItems() : void
      {
         var _loc1_:RoomChatItem = null;
         if(historyViewerActive())
         {
            return;
         }
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         while(_itemList.length > _SafeStr_9805)
         {
            _loc1_ = _itemList.shift();
            _loc4_ = int(_movingItems.indexOf(_loc1_));
            if(_loc4_ > -1)
            {
               _movingItems.splice(_loc4_,1);
            }
            if(_loc1_.view != null)
            {
               _SafeStr_6742.removeChild(_loc1_.view);
               _loc1_.hideView();
            }
            _loc1_.dispose();
            _loc1_ = null;
         }
         var _loc2_:Boolean = false;
         _loc3_ = 0;
         while(_loc3_ < _itemList.length)
         {
            _loc1_ = _itemList[_loc3_];
            if(_loc1_ != null)
            {
               if(_loc1_.y > -32)
               {
                  _loc2_ = true;
                  break;
               }
               _loc1_.aboveLevels = 1;
               if(_loc1_.view != null)
               {
                  _loc4_ = int(_movingItems.indexOf(_loc1_));
                  if(_loc4_ > -1)
                  {
                     _movingItems.splice(_loc4_,1);
                  }
                  _SafeStr_6742.removeChild(_loc1_.view);
                  _loc1_.hideView();
               }
            }
            _loc3_++;
         }
         if(_SafeStr_6650.length > 0)
         {
            _loc2_ = true;
         }
         if(getTotalContentHeight() > 19 && !_loc2_ && !historyViewerActive())
         {
            if(_historyViewer != null)
            {
               stretchAreaBottomTo(_SafeStr_6588.y);
               alignItems();
               if(!historyViewerActive())
               {
                  _historyViewer.showHistoryViewer();
               }
               if(!historyViewerVisible())
               {
                  _historyViewer.visible = true;
               }
            }
         }
         else if(historyViewerVisible())
         {
            _historyViewer.visible = false;
         }
      }
      
      private function getFreeItemId() : String
      {
         return "chat_" + _SafeStr_9838.toString() + "_item_" + (_SafeStr_9926++).toString();
      }
      
      public function onItemMouseClick(param1:int, param2:String, param3:int, param4:int, param5:WindowMouseEvent) : void
      {
         if(param5.shiftKey)
         {
            if(_historyViewer != null)
            {
               _historyViewer.toggleHistoryViewer();
            }
            return;
         }
         var _loc7_:RoomWidgetRoomObjectMessage = new RoomWidgetRoomObjectMessage("RWROM_GET_OBJECT_INFO",param1,param3);
         messageListener.processWidgetMessage(_loc7_);
         var _loc6_:RoomWidgetChatSelectAvatarMessage = new RoomWidgetChatSelectAvatarMessage("RWCSAM_MESSAGE_SELECT_AVATAR",param1,param2,param4);
         messageListener.processWidgetMessage(_loc6_);
      }
      
      public function onItemMouseDown(param1:int, param2:int, param3:int, param4:WindowMouseEvent) : void
      {
         if(historyViewerVisible())
         {
            return;
         }
         if(_historyViewer != null)
         {
            _historyViewer.beginDrag(param4.stageY,true);
         }
      }
      
      public function onItemMouseOver(param1:int, param2:int, param3:int, param4:WindowMouseEvent) : void
      {
      }
      
      public function onItemMouseOut(param1:int, param2:int, param3:int, param4:WindowMouseEvent) : void
      {
      }
      
      public function onPulldownMouseDown(param1:WindowMouseEvent) : void
      {
         if(_historyViewer != null)
         {
            _historyViewer.beginDrag(param1.stageY,true);
         }
      }
      
      public function onPulldownCloseButtonClicked(param1:WindowMouseEvent) : void
      {
         if(_historyViewer != null)
         {
            _historyViewer.hideHistoryViewer();
         }
      }
      
      public function stretchAreaBottomBy(param1:Number) : void
      {
         var _loc2_:Number = _SafeStr_6588.bottom + param1 - 39;
         stretchAreaBottomTo(_loc2_);
      }
      
      public function stretchAreaBottomTo(param1:Number) : void
      {
         var _loc2_:int = _SafeStr_6588.context.getDesktopWindow().height - 39 - 40;
         param1 = Math.min(param1,_loc2_);
         _SafeStr_6797 = param1 - _SafeStr_6588.y;
         _SafeStr_6588.height = _SafeStr_6797 + 39;
         if(_historyViewer != null)
         {
            _historyViewer.containerResized(_SafeStr_6588.rectangle);
         }
      }
      
      public function resetArea(param1:Boolean = true) : void
      {
         if(_historyViewer == null)
         {
            return;
         }
         animationStop();
         _SafeStr_6797 = _SafeStr_7591 + 23;
         _SafeStr_6588.height = _SafeStr_6797 + _historyViewer.pulldownBarHeight;
         _SafeStr_7015.width = _SafeStr_6588.width - _historyViewer.scrollbarWidth;
         _SafeStr_7015.height = _SafeStr_6797;
         _SafeStr_6742.width = _SafeStr_6588.width - _historyViewer.scrollbarWidth;
         if(historyViewerActive())
         {
            _SafeStr_6742.height = getTotalContentHeight() + 23;
         }
         else
         {
            _SafeStr_6742.height = _SafeStr_6797;
         }
         _SafeStr_7015.scrollV = 1;
         if(!historyViewerActive())
         {
            _historyViewer.containerResized(_SafeStr_6588.rectangle);
         }
         purgeItems();
         if(historyViewerActive() || param1)
         {
            alignItems();
         }
      }
      
      private function historyViewerActive() : Boolean
      {
         return _historyViewer?.active;
      }
      
      private function historyViewerVisible() : Boolean
      {
         return _historyViewer?.visible;
      }
      
      public function hideHistoryViewer() : void
      {
         if(_historyViewer != null)
         {
            _historyViewer.hideHistoryViewer();
         }
      }
      
      private function historyViewerMinimized() : Boolean
      {
         return _SafeStr_7015.height <= 1;
      }
      
      public function resizeContainerToLowestItem() : void
      {
         var _loc3_:int = 0;
         var _loc1_:RoomChatItem = null;
         var _loc4_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _itemList.length)
         {
            _loc1_ = _itemList[_loc3_];
            if(_loc1_.y > _loc4_)
            {
               _loc4_ = _loc1_.y;
            }
            _loc3_++;
         }
         _loc3_ = 0;
         while(_loc3_ < _SafeStr_6650.length)
         {
            _loc1_ = _SafeStr_6650[_loc3_];
            if(_loc1_.y > _loc4_)
            {
               _loc4_ = _loc1_.y;
            }
            _loc3_++;
         }
         _loc4_ += 32;
         _loc4_ = int(_loc4_ < 0 ? 0 : _loc4_);
         var _loc2_:int = int(_SafeStr_6588.bottom);
         stretchAreaBottomTo(_SafeStr_6588.top + _loc4_);
         _loc2_ -= _SafeStr_6588.bottom;
         if(Math.abs(_loc2_) < 3)
         {
            resetArea();
            return;
         }
         _loc3_ = 0;
         while(_loc3_ < _itemList.length)
         {
            _loc1_ = _itemList[_loc3_];
            _loc1_.y += _loc2_;
            _loc3_++;
         }
         _loc3_ = 0;
         while(_loc3_ < _SafeStr_6650.length)
         {
            _loc1_ = _SafeStr_6650[_loc3_];
            _loc1_.y += _loc2_;
            _loc3_++;
         }
         _SafeStr_8889 = true;
      }
      
      public function mouseUp() : void
      {
         _SafeStr_7015.stopDragging();
         var _loc1_:Number = _SafeStr_6588.bottom - 39;
         if(_loc1_ < _SafeStr_7591)
         {
            if(_loc1_ <= _SafeStr_6797 + _SafeStr_6588.y)
            {
               if(historyViewerActive())
               {
                  hideHistoryViewer();
               }
               resetArea();
               return;
            }
         }
         if(_SafeStr_8889 && !historyViewerActive())
         {
            resetArea();
            _SafeStr_8889 = false;
         }
      }
      
      public function reAlignItemsToHistoryContent() : void
      {
         if(historyViewerActive())
         {
            _SafeStr_6742.height = getTotalContentHeight() + 23;
            alignItems();
         }
      }
      
      public function enableDragTooltips() : void
      {
         var _loc2_:int = 0;
         var _loc1_:RoomChatItem = null;
         _loc2_ = 0;
         while(_loc2_ < _itemList.length)
         {
            _loc1_ = _itemList[_loc2_];
            _loc1_.enableDragTooltip();
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < _SafeStr_6650.length)
         {
            _loc1_ = _SafeStr_6650[_loc2_];
            _loc1_.enableDragTooltip();
            _loc2_++;
         }
      }
      
      public function disableDragTooltips() : void
      {
         var _loc2_:int = 0;
         var _loc1_:RoomChatItem = null;
         _loc2_ = 0;
         while(_loc2_ < _itemList.length)
         {
            _loc1_ = _itemList[_loc2_];
            _loc1_.disableDragTooltip();
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < _SafeStr_6650.length)
         {
            _loc1_ = _SafeStr_6650[_loc2_];
            _loc1_.disableDragTooltip();
            _loc2_++;
         }
      }
      
      public function get isGameSession() : Boolean
      {
         return handler.container.roomSession.isGameSession;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_53 = "_-pa"
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6080 = "_-jE"
 * @identifier _SafeStr_2303 = "_-D2F"
 * @identifier _SafeStr_6562 = "_-61m"
 * @identifier _SafeStr_6578 = "_-w1v"
 * @identifier _SafeStr_6588 = "_-u1v"
 * @identifier _SafeStr_6650 = "_-vN"
 * @identifier _SafeStr_6742 = "_-22y"
 * @identifier _SafeStr_6797 = "_-mn"
 * @identifier _SafeStr_7015 = "_-T3"
 * @identifier _SafeStr_7087 = "_-A26"
 * @identifier _SafeStr_7368 = "_-D13"
 * @identifier _SafeStr_7487 = "_-VI"
 * @identifier _SafeStr_7591 = "_-LF"
 * @identifier _SafeStr_7729 = "_-z7"
 * @identifier _SafeStr_7981 = "_-Qt"
 * @identifier _SafeStr_8119 = "_-7H"
 * @identifier _SafeStr_8889 = "_-yu"
 * @identifier _SafeStr_9398 = "_-F1g"
 * @identifier _SafeStr_9805 = "_-WP"
 * @identifier _SafeStr_9838 = "_-q1w"
 * @identifier _SafeStr_9926 = "_-wt"
 * @identifier _SafeStr_10177 = "_-71v"
 * @identifier _SafeStr_10189 = "_-t1H"
 * @identifier _SafeStr_10421 = "_-a1W"
 * @identifier _SafeStr_10465 = "_-QM"
 */
