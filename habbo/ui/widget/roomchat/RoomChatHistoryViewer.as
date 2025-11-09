package com.sulake.habbo.ui.widget.roomchat
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IScrollableWindow;
   import com.sulake.core.window.components.IScrollbarWindow;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   
   public class RoomChatHistoryViewer implements _SafeCls_47
   {
      
      private static const CHAT_ITEM_HEIGHT:int = 18;
      
      private static const SCROLLBAR_WIDTH:int = 20;
      
      public static const MOUSE_HYSTERESIS_TOLERANCE:int = 3;
      
      private var _historyPulldown:RoomChatHistoryPulldown;
      
      private var _historyViewerActive:Boolean = false;
      
      private var _historyViewerDragStartY:Number = -1;
      
      private var _SafeStr_6607:IScrollbarWindow;
      
      private var _SafeStr_7026:Number = 1;
      
      private var _SafeStr_8412:Boolean = false;
      
      private var _SafeStr_6541:RoomChatWidget;
      
      private var _SafeStr_2472:Boolean = false;
      
      private var _SafeStr_9271:Boolean = false;
      
      private var _SafeStr_8831:Boolean = false;
      
      public function RoomChatHistoryViewer(param1:RoomChatWidget, param2:_SafeCls_4295, param3:_SafeCls_5986, param4:_SafeCls_55)
      {
         super();
         _SafeStr_2472 = false;
         _SafeStr_6541 = param1;
         _historyPulldown = new RoomChatHistoryPulldown(param1,param2,param3,param4);
         _historyPulldown.state = 0;
         var _loc5_:IItemListWindow = param3.getChildByName("chat_contentlist") as IItemListWindow;
         if(_loc5_ == null)
         {
            return;
         }
         param3.removeChild(_loc5_);
         param3.addChild(_loc5_);
         _SafeStr_6607 = param2.createWindow("chatscroller","",131,0,0x10 | 0,new Rectangle(param3.right - 20,param3.y,20,param3.height - 39),null,0) as IScrollbarWindow;
         param3.addChild(_SafeStr_6607);
         _SafeStr_6607.visible = false;
         _SafeStr_6607.scrollable = _loc5_ as IScrollableWindow;
      }
      
      public function set disabled(param1:Boolean) : void
      {
         _SafeStr_8412 = param1;
      }
      
      public function set visible(param1:Boolean) : void
      {
         if(_historyPulldown == null || _SafeStr_8412)
         {
            return;
         }
         _historyPulldown.state = param1 ? 1 : 0;
      }
      
      public function get active() : Boolean
      {
         return _historyViewerActive;
      }
      
      public function get scrollbarWidth() : Number
      {
         return _historyViewerActive ? 20 : 0;
      }
      
      public function get pulldownBarHeight() : Number
      {
         return 39;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      public function get visible() : Boolean
      {
         if(_historyPulldown == null)
         {
            return false;
         }
         return _historyPulldown.state == 1 || _historyPulldown.state == 2;
      }
      
      public function dispose() : void
      {
         hideHistoryViewer();
         if(_SafeStr_6607 != null)
         {
            _SafeStr_6607.dispose();
            _SafeStr_6607 = null;
         }
         if(_historyPulldown != null)
         {
            _historyPulldown.dispose();
            _historyPulldown = null;
         }
         _SafeStr_2472 = true;
      }
      
      public function update(param1:uint) : void
      {
         if(_historyPulldown != null)
         {
            _historyPulldown.update(param1);
         }
         moveHistoryScroll();
      }
      
      public function toggleHistoryViewer() : void
      {
         if(_historyViewerActive)
         {
            hideHistoryViewer();
         }
         else
         {
            showHistoryViewer();
         }
      }
      
      public function hideHistoryViewer() : void
      {
         _SafeStr_7026 = 1;
         cancelDrag();
         _historyViewerActive = false;
         setHistoryViewerScrollbar(false);
         _historyPulldown.state = 0;
         if(_SafeStr_6541 != null)
         {
            _SafeStr_6541.resetArea();
            _SafeStr_6541.enableDragTooltips();
            _SafeStr_6541.handler.container.toolbar.extensionView.extraMargin = 0;
         }
      }
      
      public function showHistoryViewer() : void
      {
         if(!_historyViewerActive && !_SafeStr_8412)
         {
            _historyViewerActive = true;
            setHistoryViewerScrollbar(true);
            _historyPulldown.state = 1;
            if(_SafeStr_6541 != null)
            {
               _SafeStr_6541.reAlignItemsToHistoryContent();
               _SafeStr_6541.disableDragTooltips();
            }
         }
      }
      
      private function setHistoryViewerScrollbar(param1:Boolean) : void
      {
         if(_SafeStr_6607 != null)
         {
            _SafeStr_6607.visible = param1;
            if(param1)
            {
               _SafeStr_6607.scrollV = 1;
               _SafeStr_7026 = 1;
            }
            else
            {
               _historyViewerActive = false;
               _historyViewerDragStartY = -1;
            }
         }
      }
      
      public function containerResized(param1:Rectangle, param2:Boolean = false) : void
      {
         if(_SafeStr_6607 != null)
         {
            _SafeStr_6607.x = param1.x + param1.width - _SafeStr_6607.width;
            _SafeStr_6607.y = param1.y;
            _SafeStr_6607.height = param1.height - 39;
            if(param2)
            {
               _SafeStr_6607.scrollV = _SafeStr_7026;
            }
         }
         if(_historyPulldown != null)
         {
            _historyPulldown.containerResized(param1);
         }
      }
      
      private function processDrag(param1:Number, param2:Boolean = false) : void
      {
         var _loc8_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc3_:int = 0;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = false;
         if(_historyViewerDragStartY > 0 && param2)
         {
            if(_SafeStr_8831)
            {
               if(Math.abs(param1 - _historyViewerDragStartY) <= 3)
               {
                  return;
               }
               _SafeStr_8831 = false;
            }
            if(!_historyViewerActive)
            {
               _SafeStr_6541.resizeContainerToLowestItem();
               showHistoryViewer();
               moveHistoryScroll();
            }
            if(_historyViewerActive)
            {
               _SafeStr_6541.handler.container.toolbar.extensionView.extraMargin = 20;
               moveHistoryScroll();
               _loc4_ = _SafeStr_6607.scrollable.scrollableRegion.height / _SafeStr_6607.scrollable.visibleRegion.height;
               _loc5_ = (param1 - _historyViewerDragStartY) / _SafeStr_6607.height;
               _loc8_ = _SafeStr_7026 - _loc5_ / _loc4_;
               _loc8_ = Math.max(0,_loc8_);
               _loc8_ = Math.min(1,_loc8_);
               _loc3_ = param1 - _historyViewerDragStartY;
               _loc6_ = true;
               _loc7_ = true;
               if(_SafeStr_6607.scrollV < 1 - 18 / _SafeStr_6607.scrollable.scrollableRegion.height)
               {
                  _loc7_ = false;
               }
               if(_loc7_ || _SafeStr_9271)
               {
                  _SafeStr_6541.stretchAreaBottomBy(_loc3_);
                  _loc6_ = false;
                  _SafeStr_7026 = 1;
                  _SafeStr_6607.scrollV = 1;
               }
               if(_loc6_)
               {
                  _SafeStr_7026 = _loc8_;
               }
               _historyViewerDragStartY = param1;
            }
         }
         else
         {
            _historyViewerDragStartY = -1;
         }
      }
      
      public function beginDrag(param1:Number, param2:Boolean = false) : void
      {
         if(_SafeStr_8412)
         {
            return;
         }
         _historyViewerDragStartY = param1;
         _SafeStr_9271 = param2;
         _SafeStr_8831 = true;
         if(_SafeStr_6607 != null)
         {
            _SafeStr_7026 = _SafeStr_6607.scrollV;
         }
         if(_SafeStr_6607 != null)
         {
            var _loc3_:DisplayObject = _SafeStr_6607.context.getDesktopWindow().getDisplayObject();
         }
      }
      
      public function cancelDrag() : void
      {
         _historyViewerDragStartY = -1;
         if(_SafeStr_6607 != null)
         {
            var _loc1_:DisplayObject = _SafeStr_6607.context.getDesktopWindow().getDisplayObject();
         }
      }
      
      private function moveHistoryScroll() : void
      {
         if(!_historyViewerActive)
         {
            return;
         }
         if(_historyViewerDragStartY < 0)
         {
            return;
         }
         if(_SafeStr_9271)
         {
            return;
         }
         var _loc1_:Number = _SafeStr_7026 - _SafeStr_6607.scrollV;
         if(_loc1_ == 0)
         {
            return;
         }
         if(Math.abs(_loc1_) < 0.01)
         {
            _SafeStr_6607.scrollV = _SafeStr_7026;
         }
         else
         {
            _SafeStr_6607.scrollV += _loc1_ / 2;
         }
      }
      
      private function onStageMouseUp(param1:MouseEvent) : void
      {
         cancelDrag();
         if(_SafeStr_6541 != null)
         {
            _SafeStr_6541.mouseUp();
         }
      }
      
      private function onStageMouseMove(param1:MouseEvent) : void
      {
         processDrag(param1.stageY,param1.buttonDown);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_6607 = "_-x1r"
 * @identifier _SafeStr_7026 = "_-Tw"
 * @identifier _SafeStr_8412 = "_-cI"
 * @identifier _SafeStr_8831 = "_-213"
 * @identifier _SafeStr_9271 = "_-I1L"
 */
