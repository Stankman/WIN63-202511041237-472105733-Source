package com.sulake.habbo.freeflowchat.history.visualization
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_6061;
   import com.sulake.habbo.freeflowchat.HabboFreeFlowChat;
   import com.sulake.habbo.freeflowchat.history.*;
   import com.sulake.habbo.freeflowchat.history.visualization.entry._SafeCls_6161;
   import com.sulake.habbo.freeflowchat.history.visualization.entry._SafeCls_6160;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   
   public class ChatHistoryScrollView implements _SafeCls_47
   {
      
      private var _SafeStr_6578:HabboFreeFlowChat;
      
      private var _historyBuffer:ChatHistoryBuffer;
      
      private var _rootDisplayObject:DisplayObjectContainer;
      
      private var _SafeStr_6965:Stage;
      
      private var _SafeStr_6754:Vector.<_SafeCls_6161>;
      
      private var _SafeStr_8418:int = 0;
      
      private var _SafeStr_8278:Rectangle;
      
      private var _visibleWidth:int = 0;
      
      private var _SafeStr_9117:int;
      
      private var _SafeStr_9754:int;
      
      private var _SafeStr_7044:Sprite;
      
      private var _SafeStr_7283:Boolean = false;
      
      private var _scrollBar:ChatHistoryScrollBar;
      
      private var _ignore:Bitmap;
      
      private var _SafeStr_6702:_SafeCls_6161;
      
      public function ChatHistoryScrollView(param1:HabboFreeFlowChat, param2:ChatHistoryBuffer)
      {
         super();
         _SafeStr_6578 = param1;
         _historyBuffer = param2;
         _rootDisplayObject = new Sprite();
         _rootDisplayObject.x = 0;
         _rootDisplayObject.y = 0;
         _rootDisplayObject.addEventListener("addedToStage",onAddedToStage);
         _scrollBar = new ChatHistoryScrollBar(this,param1);
         _ignore = new Bitmap();
         _ignore.bitmapData = BitmapData(_SafeStr_6578.assets.getAssetByName("close_x").content);
         _SafeStr_6702 = null;
      }
      
      public function dispose() : void
      {
         deactivateScrolling();
         deactivateView();
         _SafeStr_7044 = null;
         _ignore = null;
         _SafeStr_6702 = null;
         if(_rootDisplayObject)
         {
            _rootDisplayObject.removeEventListener("addedToStage",onAddedToStage);
            _rootDisplayObject = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_7044 == null && _rootDisplayObject == null;
      }
      
      public function get rootDisplayObject() : DisplayObjectContainer
      {
         return _rootDisplayObject;
      }
      
      public function activateView() : void
      {
         if(!_historyBuffer)
         {
            return;
         }
         deactivateView();
         _SafeStr_6754 = new Vector.<_SafeCls_6161>(_historyBuffer.entries.length);
         var _loc4_:int = 0;
         var _loc3_:int = -_SafeStr_8418;
         while(0 < _historyBuffer.entries.length)
         {
            var _loc2_:_SafeCls_6161 = new _SafeCls_6161();
            var _loc1_:_SafeCls_6160 = _historyBuffer.entries[0];
            null.roomId = null.roomId;
            null.userId = null.userId;
            null.bitmapData = null.bitmap;
            null.canIgnore = null.canIgnore;
            null.userName = null.userName;
            _loc3_ = 0 - null.overlap.y;
            null.y = 0;
            null.x = 3;
            _loc3_ = 0 + null.bitmapData.height;
            _loc3_ = 0 - 8;
            _SafeStr_6754[0] = null;
            _rootDisplayObject.addChild(_SafeStr_6754[0]);
            _loc4_++;
         }
         _rootDisplayObject.addChild(_scrollBar.displayObject);
         _SafeStr_7283 = true;
      }
      
      public function deactivateView() : void
      {
         if(disposed)
         {
            return;
         }
         for each(var _loc1_ in _SafeStr_6754)
         {
            _rootDisplayObject.removeChild(_loc1_);
            _loc1_.bitmapData = null;
         }
         if(_SafeStr_6702 != null)
         {
            _rootDisplayObject.removeChild(_ignore);
            _SafeStr_6702 = null;
         }
         _SafeStr_6754 = new Vector.<_SafeCls_6161>(0);
         if(_scrollBar.displayObject != null && _scrollBar.displayObject.parent == _rootDisplayObject)
         {
            _rootDisplayObject.removeChild(_scrollBar.displayObject);
         }
         _SafeStr_7283 = false;
      }
      
      public function activateScrolling() : void
      {
         deactivateScrolling();
         _rootDisplayObject.stage.addEventListener("mouseDown",mouseDragEventHandler);
         _SafeStr_6965 = _rootDisplayObject.stage;
         _SafeStr_6965.addEventListener("resize",onStageResized);
      }
      
      public function deactivateScrolling() : void
      {
         if(_SafeStr_6965)
         {
            _SafeStr_6965.removeEventListener("mouseDown",mouseDragEventHandler);
            _SafeStr_6965.removeEventListener("mouseMove",mouseDragEventHandler,true);
            _SafeStr_6965.removeEventListener("mouseUp",mouseDragEventHandler);
            _SafeStr_6965.removeEventListener("resize",onStageResized);
         }
      }
      
      public function get topY() : int
      {
         return _SafeStr_8418;
      }
      
      public function get bufferHeight() : int
      {
         return _historyBuffer.totalHeight;
      }
      
      public function set topY(param1:int) : void
      {
         _SafeStr_8418 = param1;
         if(_SafeStr_6754)
         {
            var _loc4_:int = 0;
            var _loc3_:int = -_SafeStr_8418;
            while(0 < _historyBuffer.entries.length)
            {
               if(_SafeStr_6754.length <= 0)
               {
                  break;
               }
               var _loc2_:_SafeCls_6160 = _historyBuffer.entries[0];
               _loc3_ = 0 - null.overlap.y;
               _SafeStr_6754[0].y = 0;
               _loc3_ = 0 + (null.bitmap.height - 8);
               _loc4_++;
            }
         }
         if(_SafeStr_6702 != null)
         {
            _ignore.y = _SafeStr_6702.y + (_SafeStr_6702.height - _ignore.height) / 2;
         }
         _scrollBar.updateThumbTrack();
      }
      
      public function addHistoryEntry(param1:_SafeCls_6160) : void
      {
         var _loc2_:_SafeCls_6161 = new _SafeCls_6161();
         _loc2_.bitmapData = param1.bitmap;
         _loc2_.y = -_SafeStr_8418 + _historyBuffer.totalHeight - param1.bitmap.height + 8;
         _loc2_.x = 3;
         _loc2_.userId = param1.userId;
         _loc2_.roomId = param1.roomId;
         _loc2_.canIgnore = param1.canIgnore;
         _loc2_.userName = param1.userName;
         _SafeStr_6754.push(_loc2_);
         _rootDisplayObject.addChild(_SafeStr_6754[_SafeStr_6754.length - 1]);
      }
      
      public function scrollUpAndSpliceTopItem(param1:int) : void
      {
         if(_SafeStr_6754 && _SafeStr_6754.length > 0)
         {
            _rootDisplayObject.removeChild(_SafeStr_6754[0]);
            _SafeStr_6754.splice(0,1);
            for each(var _loc2_ in _SafeStr_6754)
            {
               _loc2_.y -= param1;
            }
         }
      }
      
      public function get viewPort() : Rectangle
      {
         return _SafeStr_8278;
      }
      
      public function set viewPort(param1:Rectangle) : void
      {
         _SafeStr_8278 = param1;
         _rootDisplayObject.width = param1.width;
         _rootDisplayObject.height = param1.height;
         _rootDisplayObject.scaleX = 1;
         _rootDisplayObject.scaleY = 1;
         if(!_SafeStr_7044)
         {
            _SafeStr_7044 = new Sprite();
            _rootDisplayObject.addChild(_SafeStr_7044);
         }
         _SafeStr_7044.graphics.clear();
         _SafeStr_7044.graphics.beginFill(16777215);
         _SafeStr_7044.graphics.drawRect(0,0,viewPort.width,viewPort.height);
         _rootDisplayObject.mask = _SafeStr_7044;
         _scrollBar.displayObject.x = _SafeStr_8278.width - 0;
         viewBottom = param1.height;
      }
      
      public function set viewBottom(param1:int) : void
      {
         _rootDisplayObject.y = param1 - _SafeStr_8278.height;
         _scrollBar.height = param1;
         _scrollBar.displayObject.y = _SafeStr_8278.height - param1;
      }
      
      public function set viewWidth(param1:int) : void
      {
         _visibleWidth = param1;
         _scrollBar.displayObject.x = _visibleWidth - 0;
      }
      
      public function scrollToBottom() : void
      {
         topY = _historyBuffer.totalHeight - viewPort.height + 100;
      }
      
      public function get isActive() : Boolean
      {
         return _SafeStr_7283;
      }
      
      private function findSpriteAtY(param1:int) : _SafeCls_6161
      {
         for each(var _loc2_ in _SafeStr_6754)
         {
            if(param1 >= _loc2_.y && param1 <= _loc2_.y + _loc2_.height)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      private function mouseDragEventHandler(param1:Event) : void
      {
         if(!_rootDisplayObject || !_rootDisplayObject.stage)
         {
            return;
         }
         var _loc2_:MouseEvent = MouseEvent(param1);
         switch(_loc2_.type)
         {
            case "mouseDown":
               if(_loc2_.stageY < _rootDisplayObject.y + _SafeStr_8278.height && _loc2_.stageX < _scrollBar.displayObject.x)
               {
                  _scrollBar.endScroll();
                  _SafeStr_9117 = _loc2_.stageY;
                  _SafeStr_9754 = topY;
                  _SafeStr_6965.addEventListener("mouseMove",mouseDragEventHandler,true);
                  _SafeStr_6965.addEventListener("mouseUp",mouseDragEventHandler);
               }
               break;
            case "mouseMove":
               var _loc5_:int = _loc2_.stageY - _SafeStr_9117;
               topY = _SafeStr_9754 - 0;
               param1.stopImmediatePropagation();
               break;
            case "mouseUp":
               _SafeStr_6965.removeEventListener("mouseMove",mouseDragEventHandler,true);
               _SafeStr_6965.removeEventListener("mouseUp",mouseDragEventHandler);
               var _loc4_:int = _loc2_.stageY - _SafeStr_9117;
               if(_loc4_ < 1 && 0 > -1)
               {
                  if(!hitIgnore(_loc2_.stageX,_loc2_.stageY))
                  {
                     var _loc3_:_SafeCls_6161 = findSpriteAtY(_loc2_.stageY);
                  }
               }
         }
      }
      
      private function onAddedToStage(param1:Event) : void
      {
         var _loc2_:Stage = _rootDisplayObject.stage;
         viewPort = new Rectangle(0,0,_loc2_.stageWidth,_loc2_.stageHeight - 50);
      }
      
      private function onStageResized(param1:Event) : void
      {
         if(_SafeStr_6965)
         {
            viewPort = new Rectangle(0,0,_SafeStr_6965.stageWidth,_SafeStr_6965.stageHeight - 50);
         }
      }
      
      private function onEntrySpriteClicked(param1:_SafeCls_6161) : void
      {
         if(!_SafeStr_6578)
         {
            return;
         }
         _SafeStr_6578.selectAvatar(param1.roomId,param1.userId);
      }
      
      private function moveIgnore(param1:_SafeCls_6161) : void
      {
         if(!_SafeStr_6578 || param1 == _SafeStr_6702)
         {
            return;
         }
         if(!param1.canIgnore || _SafeStr_6578.sessionDataManager.isIgnored(param1.userId))
         {
            if(_SafeStr_6702 != null)
            {
               _rootDisplayObject.removeChild(_ignore);
               _SafeStr_6702 = null;
            }
            return;
         }
         _ignore.x = param1.x + param1.width + 5;
         _ignore.y = param1.y + (param1.height - _ignore.height) / 2;
         _rootDisplayObject.addChild(_ignore);
         _SafeStr_6702 = param1;
      }
      
      private function hitIgnore(param1:int, param2:int) : Boolean
      {
         if(_SafeStr_6702 == null || param1 < _ignore.x || param1 > _ignore.x + _ignore.width || param2 < _ignore.y || param2 > _ignore.y + _ignore.height)
         {
            return false;
         }
         _SafeStr_6578.localizations.registerParameter("chat.ignore_user.confirm.info","username",_SafeStr_6702.userName);
         var _loc4_:String = _SafeStr_6578.localizations.getLocalization("chat.ignore_user.confirm.title");
         var _loc3_:String = _SafeStr_6578.localizations.getLocalization("chat.ignore_user.confirm.info");
         _SafeStr_6578.windowManager.confirmWithModal(_loc4_,_loc3_,0,ignoreConfirmDialogEventProcessor);
         return true;
      }
      
      private function ignoreConfirmDialogEventProcessor(param1:_SafeCls_6061, param2:_SafeCls_5966) : void
      {
         param1.dispose();
         if(param2.type == "WE_OK")
         {
            _SafeStr_6578.sessionDataManager.ignoreUser(_SafeStr_6702.userId);
         }
         if(_SafeStr_6702 != null)
         {
            _rootDisplayObject.removeChild(_ignore);
            _SafeStr_6702 = null;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_6061 = "_-82X"
 * @identifier _SafeCls_6160 = "_-JP"
 * @identifier _SafeCls_6161 = "_-H1D"
 * @identifier _SafeStr_6578 = "_-w1v"
 * @identifier _SafeStr_6702 = "_-62D"
 * @identifier _SafeStr_6754 = "_-gZ"
 * @identifier _SafeStr_6965 = "_-E2Q"
 * @identifier _SafeStr_7044 = "_-62M"
 * @identifier _SafeStr_7283 = "_-bY"
 * @identifier _SafeStr_8278 = "_-xs"
 * @identifier _SafeStr_8418 = "_-QD"
 * @identifier _SafeStr_9117 = "_-zt"
 * @identifier _SafeStr_9754 = "_-fx"
 */
