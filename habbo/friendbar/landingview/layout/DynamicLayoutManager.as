package com.sulake.habbo.friendbar.landingview.layout
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IScrollbarWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   import flash.geom.Rectangle;
   
   public class DynamicLayoutManager implements _SafeCls_47
   {
      
      public static const PLACEHOLDER_NAME:String = "placeholder_dynamic_widget_slots";
      
      public static const CONTENT_AREA_START_X:int = 230;
      
      private static const NUMBER_OF_SLOTS:int = 5;
      
      private static const RESIZE_TOLERANCE_SCROLLBAR_VISIBILITY:int = 6;
      
      private static const ABSOLUTE_MINIMUM_HEIGHT:int = 360;
      
      private var _layout:WidgetContainerLayout;
      
      private var _SafeStr_6678:IItemListWindow;
      
      private var _SafeStr_7678:IItemListWindow;
      
      private var _SafeStr_7033:IItemListWindow;
      
      private var _SafeStr_8776:_SafeCls_5986;
      
      private var _SafeStr_7056:IItemListWindow;
      
      private var _SafeStr_9009:_SafeCls_5986;
      
      private var _SafeStr_6626:Vector.<_SafeCls_5986> = new Vector.<_SafeCls_5986>(5);
      
      private var _SafeStr_9337:IItemListWindow;
      
      private var _SafeStr_9155:IItemListWindow;
      
      private var _SafeStr_8377:_SafeCls_5986;
      
      private var _SafeStr_9979:_SafeCls_5959;
      
      private var _fromTopScrollbar:IScrollbarWindow;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_9699:Boolean = false;
      
      private var _SafeStr_7575:CommonWidgetSettings;
      
      private var _SafeStr_8474:int = 10;
      
      private var _SafeStr_8065:int = 50;
      
      private var _SafeStr_8483:int = 10;
      
      private var _SafeStr_10110:int = 80;
      
      private var _SafeStr_10094:int = 10;
      
      private var _SafeStr_9383:int = 60;
      
      private var _SafeStr_9112:int = -1;
      
      private var _topItemListInitialWidth:int = -1;
      
      private var _SafeStr_2186:Boolean = false;
      
      private var _SafeStr_8874:_SafeCls_5959 = null;
      
      public function DynamicLayoutManager(param1:WidgetContainerLayout, param2:CommonWidgetSettings)
      {
         super();
         _layout = param1;
         _SafeStr_7575 = param2;
         _window = _SafeCls_5986(_layout.landingView.getXmlWindow("dynamic_widget_grid"));
         var _loc6_:_SafeCls_5959 = _layout.window.findChildByName("placeholder_dynamic_widget_slots");
         var _loc3_:_SafeCls_5986 = _SafeCls_5986(_loc6_.parent);
         _loc3_.addChildAt(_window,_loc3_.getChildIndex(_loc6_));
         _loc3_.removeChild(_loc6_);
         _SafeStr_6678 = IItemListWindow(_window.findChildByName("widgetlist_fromtop"));
         _SafeStr_8776 = _SafeCls_5986(_window.findChildByName("center_slots_container"));
         _SafeStr_7678 = IItemListWindow(_window.findChildByName("widget_slots_center_scrollable"));
         _SafeStr_7033 = IItemListWindow(_window.findChildByName("widget_slots_center_left"));
         _SafeStr_7056 = IItemListWindow(_window.findChildByName("widget_slots_center_right"));
         _SafeStr_9009 = _SafeCls_5986(_window.findChildByName("widget_slots_right"));
         _SafeStr_9337 = IItemListWindow(_window.findChildByName("widget_slot_4_root"));
         _SafeStr_9155 = IItemListWindow(_window.findChildByName("widget_slot_5_root"));
         _SafeStr_9979 = _layout.landingView.getXmlWindow("dynamic_widget_grid_separator");
         var _loc5_:int = 0;
         while(true)
         {
            _SafeStr_6626[0] = _SafeCls_5986(_window.findChildByName("widget_slot_" + (0 + 1)));
            if(_SafeStr_6626[0] != null)
            {
               _SafeStr_6626[0].addEventListener("WE_RESIZED",contractCenterContainer);
            }
            _loc5_++;
         }
      }
      
      public function dispose() : void
      {
         var _loc1_:int = 0;
         if(!disposed)
         {
            _loc1_ = 0;
            while(_loc1_ < 6)
            {
               if(_SafeStr_6626[_loc1_])
               {
                  _SafeStr_6626[_loc1_].dispose();
               }
               _SafeStr_6626[_loc1_] = null;
               _loc1_++;
            }
            if(_window)
            {
               _window.dispose();
               _window = null;
            }
            _layout = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _layout == null;
      }
      
      public function getDynamicSlotContainer(param1:int) : _SafeCls_5986
      {
         return _SafeStr_6626[param1];
      }
      
      public function enableSeparator(param1:int, param2:String) : void
      {
         var _loc3_:IItemListWindow = null;
         var _loc4_:ITextWindow = null;
         switch(param1 - 4)
         {
            case 0:
               _loc3_ = _SafeStr_9337;
               break;
            case 1:
               _loc3_ = _SafeStr_9155;
               break;
            default:
               _loc3_ = null;
         }
         if(_loc3_)
         {
            if(_loc3_.numListItems < 2)
            {
               _loc3_.addListItemAt(_SafeStr_9979.clone(),0);
            }
            _loc4_ = ITextWindow(IItemListWindow(_loc3_.getListItemAt(0)).getListItemByName("separator_title"));
            _loc4_.caption = "${" + param2 + "}";
            if(_SafeStr_7575 != null)
            {
               if(_SafeStr_7575.isTextColorSet)
               {
                  _loc4_.textColor = _SafeStr_7575.textColor;
               }
               if(_SafeStr_7575.isEtchingColorSet)
               {
                  _loc4_.etchingColor = _SafeStr_7575.etchingColor;
               }
               if(_SafeStr_7575.isEtchingPositionSet)
               {
                  _loc4_.etchingPosition = _SafeStr_7575.etchingPosition;
               }
            }
         }
      }
      
      private function isSlotOccupied(param1:int) : Boolean
      {
         return _SafeStr_6626[param1].numChildren > 0;
      }
      
      public function resizeTo(param1:int, param2:int) : void
      {
         _SafeStr_6678.height = Math.min(param2,topItemListInitialHeight);
         _SafeStr_6678.height = Math.max(360,_SafeStr_6678.height);
         _SafeStr_6678.width = Math.min(param1,topItemListInitialWidth);
         applyVerticalSize();
      }
      
      public function set scrollbarRightEdgeRelativeToScreen(param1:int) : void
      {
         var _loc2_:int = int(_layout.window.width);
         param1 = Math.min(param1,_loc2_) - _window.x;
         _fromTopScrollbar.x = param1 - _fromTopScrollbar.width;
      }
      
      public function get topItemListInitialHeight() : int
      {
         if(_SafeStr_9112 == -1)
         {
            _SafeStr_9112 = _SafeStr_6678.height;
         }
         return _SafeStr_9112;
      }
      
      public function get topItemListInitialWidth() : int
      {
         if(_topItemListInitialWidth == -1)
         {
            _topItemListInitialWidth = _SafeStr_6678.width;
         }
         return _topItemListInitialWidth;
      }
      
      private function applyVerticalSize() : void
      {
         var _loc1_:int = 0;
         clearEmptySlotsForSpace();
         alignTopWidgetRow();
         alignBottomWidgetRow();
         resetToMaximumSpacing();
         setVerticalSpacing(topItemListContentHeight - _SafeStr_6678.height);
         contractCenterContainer();
         adjustScrollbarVisibility();
         setHorizontalSpacing();
         if(!_SafeStr_2186)
         {
            _loc1_ = 0;
            while(_loc1_ < 6)
            {
               if(_SafeStr_6626[_loc1_] != null)
               {
                  _SafeStr_6626[_loc1_].addEventListener("WE_RESIZED",updateLayout);
               }
               _loc1_++;
            }
         }
         _SafeStr_2186 = true;
         _SafeStr_8874 = null;
      }
      
      private function updateLayout(param1:_SafeCls_5966 = null) : void
      {
         if(_SafeStr_8874 == null)
         {
            _SafeStr_8874 = param1.window;
            applyVerticalSize();
         }
      }
      
      private function clearEmptySlotsForSpace() : void
      {
         var _loc1_:int = 0;
         if(!isSlotOccupied(0))
         {
            _SafeStr_6626[0].height = 0;
         }
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            if(!isSlotOccupied(_loc1_))
            {
               _SafeStr_6626[_loc1_].height = 1;
            }
            _loc1_++;
         }
      }
      
      private function alignBottomWidgetRow() : void
      {
         var _loc1_:int = 0;
         if(isSlotOccupied(3) || isSlotOccupied(4))
         {
            _loc1_ = Math.max(_SafeStr_6626[3].height,_SafeStr_6626[4].height);
            _SafeStr_6626[3].height = _loc1_;
            _SafeStr_6626[4].height = _loc1_;
            if(isSlotOccupied(3))
            {
               _SafeStr_6626[3].getChildAt(0).y = 0;
               _SafeStr_6626[3].width = _layout.landingView.dynamicLayoutLeftPaneWidth;
            }
            if(isSlotOccupied(4))
            {
               _SafeStr_6626[4].getChildAt(0).y = 0;
               _SafeStr_6626[4].width = _layout.landingView.dynamicLayoutRightPaneWidth;
            }
         }
      }
      
      private function alignTopWidgetRow() : int
      {
         var _loc1_:int = 0;
         if(isSlotOccupied(1) || isSlotOccupied(2))
         {
            if(!_SafeStr_9699)
            {
               _loc1_ = Math.max(_SafeStr_6626[1].height,_SafeStr_6626[2].height);
               _SafeStr_6626[1].height = _loc1_;
               _SafeStr_6626[2].height = _loc1_;
            }
            if(isSlotOccupied(1))
            {
               _SafeStr_6626[1].getChildAt(0).y = 0;
               _SafeStr_6626[1].width = _layout.landingView.dynamicLayoutLeftPaneWidth;
            }
            if(isSlotOccupied(2))
            {
               _SafeStr_6626[2].getChildAt(0).y = 0;
               _SafeStr_6626[2].width = _layout.landingView.dynamicLayoutRightPaneWidth;
            }
         }
         return _loc1_;
      }
      
      private function setHorizontalSpacing() : void
      {
         var _loc1_:int = _topItemListInitialWidth - _SafeStr_6678.width;
         if(_loc1_ > _SafeStr_9383 - _SafeStr_10094)
         {
            _SafeStr_7678.spacing = _SafeStr_10094;
         }
         else
         {
            _SafeStr_7678.spacing = Math.min(_SafeStr_9383,_SafeStr_9383 - _loc1_);
         }
      }
      
      private function setVerticalSpacing(param1:int) : void
      {
         var _loc2_:int = _SafeStr_8065 - _SafeStr_8474;
         var _loc3_:int = _SafeStr_10110 - _SafeStr_8483;
         param1 += _SafeStr_8474 + _SafeStr_8483;
         if(param1 <= 0)
         {
            _SafeStr_6678.spacing = _SafeStr_8483;
            _SafeStr_7033.spacing = _SafeStr_8065;
            _SafeStr_7056.spacing = _SafeStr_8065;
         }
         else if(param1 < _loc2_)
         {
            _SafeStr_6678.spacing = _SafeStr_8483;
            _SafeStr_7033.spacing = _SafeStr_8065 - param1;
            _SafeStr_7056.spacing = _SafeStr_8065 - param1;
         }
         else if(param1 < _loc2_ + _loc3_)
         {
            _SafeStr_6678.spacing = _SafeStr_8483;
            _SafeStr_7033.spacing = _SafeStr_8474;
            _SafeStr_7056.spacing = _SafeStr_8474;
         }
         else
         {
            _SafeStr_6678.spacing = _SafeStr_8483;
            _SafeStr_7033.spacing = _SafeStr_8474;
            _SafeStr_7056.spacing = _SafeStr_8474;
         }
      }
      
      private function adjustScrollbarVisibility() : void
      {
         _SafeStr_6678.invalidate();
         if(_SafeStr_6678.height < topItemListContentHeight - 6)
         {
            _fromTopScrollbar.y = _SafeStr_6678.y;
            _fromTopScrollbar.height = _SafeStr_6678.height;
            _fromTopScrollbar.visible = true;
            _fromTopScrollbar.scrollV = 0;
            _SafeStr_8377.y = topItemListContentHeight;
            _SafeStr_8377.height = 25;
            _layout.landingView.toolbarExtensionExtraMargin = true;
         }
         else
         {
            _SafeStr_8377.y = 0;
            _SafeStr_8377.height = 1;
            _layout.landingView.toolbarExtensionExtraMargin = false;
         }
      }
      
      private function resetToMaximumSpacing() : void
      {
         _SafeStr_7678.spacing = _SafeStr_9383;
         _SafeStr_7033.spacing = _SafeStr_8065;
         _SafeStr_7056.spacing = _SafeStr_8065;
         _SafeStr_6678.spacing = _SafeStr_10110;
         _fromTopScrollbar.visible = false;
         _SafeStr_7033.invalidate();
         _SafeStr_7056.invalidate();
         _SafeStr_7678.invalidate();
         _SafeStr_6678.invalidate();
         _SafeStr_8776.invalidate();
      }
      
      private function get topItemListContentHeight() : int
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _SafeStr_6678.numListItems)
         {
            _loc2_ = _SafeStr_6678.getListItemAt(_loc3_).height;
            _loc1_ += _loc2_;
            if(_loc3_ > 0)
            {
               _loc1_ += _SafeStr_6678.spacing;
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      private function contractCenterContainer(param1:_SafeCls_5966 = null) : void
      {
         if(param1 != null && !_SafeStr_2186)
         {
            return;
         }
         _SafeStr_7033.invalidate();
         _SafeStr_7056.invalidate();
         _SafeStr_7678.height = Math.max(_SafeStr_7033.height,_SafeStr_7056.height);
         _SafeStr_8776.height = Math.max(_SafeStr_7033.height,_SafeStr_7056.height);
      }
      
      public function set ignoreBottomRightSlot(param1:Boolean) : void
      {
         _SafeStr_9699 = param1;
      }
      
      private function logFinalPositions() : void
      {
         var _loc2_:int = 0;
         _SafeCls_48.log("***** Final positions *****");
         var _loc1_:Rectangle = new Rectangle();
         _window.getGlobalRectangle(_loc1_);
         _SafeCls_48.log("Window rect\t\t\t\t\t\t: " + _loc1_);
         _SafeStr_6678.getGlobalRectangle(_loc1_);
         _SafeCls_48.log("All items list rect\t\t\t\t: " + _loc1_);
         _SafeStr_8776.getGlobalRectangle(_loc1_);
         _SafeCls_48.log("Center container itemlist rect\t: " + _loc1_);
         _SafeStr_7678.getGlobalRectangle(_loc1_);
         _SafeCls_48.log("Center itemlist rect\t\t\t: " + _loc1_);
         _SafeStr_7033.getGlobalRectangle(_loc1_);
         _SafeCls_48.log("Left pane itemlist rect\t\t\t: " + _loc1_);
         _SafeStr_7056.getGlobalRectangle(_loc1_);
         _SafeCls_48.log("Right pane itemlist rect\t\t: " + _loc1_);
         _SafeStr_9009.getGlobalRectangle(_loc1_);
         _SafeCls_48.log("Right pane container rect\t\t: " + _loc1_);
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            _SafeStr_6626[_loc2_].getGlobalRectangle(_loc1_);
            _SafeCls_48.log("Slot " + _loc2_ + " rect\t\t\t    : " + _loc1_);
            _loc2_++;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_2186 = "_-to"
 * @identifier _SafeStr_6626 = "_-n1u"
 * @identifier _SafeStr_6678 = "_-48"
 * @identifier _SafeStr_7033 = "_-Il"
 * @identifier _SafeStr_7056 = "_-tA"
 * @identifier _SafeStr_7575 = "_-IQ"
 * @identifier _SafeStr_7678 = "_-3j"
 * @identifier _SafeStr_8065 = "_-q1y"
 * @identifier _SafeStr_8377 = "_-116"
 * @identifier _SafeStr_8474 = "_-J1b"
 * @identifier _SafeStr_8483 = "_-z10"
 * @identifier _SafeStr_8776 = "_-j"
 * @identifier _SafeStr_8874 = "_-bu"
 * @identifier _SafeStr_9009 = "_-B2s"
 * @identifier _SafeStr_9112 = "_-O13"
 * @identifier _SafeStr_9155 = "_-cW"
 * @identifier _SafeStr_9337 = "_-R1t"
 * @identifier _SafeStr_9383 = "_-U1h"
 * @identifier _SafeStr_9699 = "_-013"
 * @identifier _SafeStr_9979 = "_-i17"
 * @identifier _SafeStr_10094 = "_-Xa"
 * @identifier _SafeStr_10110 = "_-mJ"
 */
