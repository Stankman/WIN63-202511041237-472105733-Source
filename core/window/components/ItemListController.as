package com.sulake.core.window.components
{
   import com.sulake.core.window.WindowContext;
   import com.sulake.core.window.WindowController;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.iterators.ItemListIterator;
   import com.sulake.core.window.theme.IThemeManager;
   import com.sulake.core.window.utils.IInputProcessorRoot;
   import com.sulake.core.window.utils.IIterator;
   import com.sulake.core.window.utils.PropertyStruct;
   import flash.display.BitmapData;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   public class ItemListController extends WindowController implements IItemListWindow, IInputProcessorRoot
   {
      
      private var _SafeStr_9850:Boolean = false;
      
      private var _SafeStr_9291:Boolean = false;
      
      private var _SafeStr_9326:Boolean = false;
      
      protected var _SafeStr_7138:Number = 0;
      
      protected var _SafeStr_7214:Number = 0;
      
      protected var _scrollAreaWidth:Number = 0;
      
      protected var _SafeStr_6648:Number = 0;
      
      protected var _container:_SafeCls_5986;
      
      protected var _SafeStr_9086:Boolean = false;
      
      protected var _SafeStr_6839:Boolean = false;
      
      protected var _SafeStr_6993:int;
      
      protected var _SafeStr_6780:Boolean = false;
      
      protected var _arrangeListItems:Boolean;
      
      protected var _scaleToFitItems:Boolean;
      
      protected var _resizeOnItemUpdate:Boolean;
      
      protected var _inverseResizeOnItemUpdate:Boolean;
      
      protected var _SafeStr_9808:Number;
      
      protected var _SafeStr_9117:Number;
      
      protected var _SafeStr_9478:Number;
      
      protected var _SafeStr_10086:Number;
      
      protected var _SafeStr_7960:Boolean;
      
      protected var _scrollWheelStartTime:Number;
      
      protected var _SafeStr_7073:Number;
      
      protected var _SafeStr_9696:Number = 200;
      
      protected var _SafeStr_8409:Number = 25;
      
      protected var _SafeStr_8361:Number = 25;
      
      protected var _SafeStr_7753:Number = 0;
      
      protected var _SafeStr_7527:Timer;
      
      public function ItemListController(param1:String, param2:uint, param3:uint, param4:uint, param5:WindowContext, param6:Rectangle, param7:_SafeCls_5959, param8:Function = null, param9:Array = null, param10:Array = null, param11:uint = 0)
      {
         _SafeStr_6780 = param2 == 51;
         var _loc13_:IThemeManager = param5.getWindowFactory().getThemeManager();
         _SafeStr_6993 = int(_loc13_.getPropertyDefaults(param3)._SafeStr_2484("spacing").value);
         _arrangeListItems = _loc13_.getPropertyDefaults(param3)._SafeStr_2484("auto_arrange_items").value;
         _scaleToFitItems = _loc13_.getPropertyDefaults(param3)._SafeStr_2484("scale_to_fit_items").value;
         _resizeOnItemUpdate = _loc13_.getPropertyDefaults(param3)._SafeStr_2484("resize_on_item_update").value;
         _inverseResizeOnItemUpdate = _loc13_.getPropertyDefaults(param3)._SafeStr_2484("inverse_resize_on_item_update").value;
         super(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
         _SafeStr_6807 = _background || !testParamFlag(16);
         _container = _context.create("_CONTAINER","",4,0,0x10 | 0 | 0,new Rectangle(0,0,width,height),null,this,0,null,"",["_INTERNAL","_EXCLUDE"]) as _SafeCls_5986;
         _container.addEventListener("WE_RESIZED",containerEventHandler);
         _container.addEventListener("WE_CHILD_REMOVED",containerEventHandler);
         _container.addEventListener("WE_CHILD_RESIZED",containerEventHandler);
         _container.addEventListener("WE_CHILD_VISIBILITY",containerEventHandler);
         _container.addEventListener("WE_CHILD_RELOCATED",containerEventHandler);
         _container.clipping = clipping;
         resizeOnItemUpdate = _resizeOnItemUpdate;
         var _loc14_:int = 60;
         var _loc12_:int = 1000 / _loc14_;
         var _loc15_:int = _SafeStr_9696 / _loc12_ + 10;
         _SafeStr_7527 = new Timer(_loc12_,_loc15_);
         _SafeStr_7527.addEventListener("timer",updateScrolling);
         _SafeStr_7527.addEventListener("timerComplete",endScrollWheel);
      }
      
      private static function smoothInterpolation(param1:Number, param2:Number, param3:Number) : Number
      {
         if(param3 > 1)
         {
            param3 = 1;
         }
         if(param3 < 0)
         {
            param3 = 0;
         }
         return param1 + (param2 - param1) * param3;
      }
      
      public function get spacing() : int
      {
         return _SafeStr_6993;
      }
      
      public function set spacing(param1:int) : void
      {
         if(param1 != _SafeStr_6993)
         {
            _SafeStr_6993 = param1;
            updateScrollAreaRegion();
         }
      }
      
      public function get scrollH() : Number
      {
         return _SafeStr_7138;
      }
      
      public function get scrollV() : Number
      {
         return _SafeStr_7214;
      }
      
      public function get maxScrollH() : int
      {
         return Math.max(0,_scrollAreaWidth - width);
      }
      
      public function get maxScrollV() : int
      {
         return Math.max(0,_SafeStr_6648 - height);
      }
      
      public function get isPartOfGridWindow() : Boolean
      {
         return _SafeStr_9291;
      }
      
      public function set isPartOfGridWindow(param1:Boolean) : void
      {
         _SafeStr_9291 = param1;
      }
      
      public function get enableScrollByDragging() : Boolean
      {
         return _SafeStr_9326;
      }
      
      public function set enableScrollByDragging(param1:Boolean) : void
      {
         _SafeStr_9326 = param1;
      }
      
      public function get scrollableWindow() : _SafeCls_5959
      {
         return this;
      }
      
      public function get visibleRegion() : Rectangle
      {
         return new Rectangle(_SafeStr_7138 * maxScrollH,_SafeStr_7214 * maxScrollV,width,height);
      }
      
      public function get scrollableRegion() : Rectangle
      {
         return _container.rectangle;
      }
      
      public function set scrollH(param1:Number) : void
      {
         setScrollH(param1,false);
      }
      
      private function setScrollH(param1:Number, param2:Boolean) : void
      {
         if(param1 < 0)
         {
            param1 = 0;
         }
         if(param1 > 1)
         {
            param1 = 1;
         }
         var _loc3_:Number = param1 - _SafeStr_7138;
         if(param1 != _SafeStr_7138)
         {
            _SafeStr_7138 = param1;
            _container.x = -_SafeStr_7138 * maxScrollH;
            _context.invalidate(_container,visibleRegion,1);
            if(_SafeStr_2128)
            {
               var _loc4_:_SafeCls_5966 = _SafeCls_5966.allocate("WE_SCROLL",this,null);
               _SafeStr_2128.dispatchEvent(null);
               null.recycle();
            }
         }
         if(!param2 && isScrollingWithWheel)
         {
            _SafeStr_7073 += _loc3_;
         }
      }
      
      public function set scrollV(param1:Number) : void
      {
         setScrollV(param1,false);
      }
      
      private function setScrollV(param1:Number, param2:Boolean) : void
      {
         if(param1 < 0)
         {
            param1 = 0;
         }
         if(param1 > 1)
         {
            param1 = 1;
         }
         var _loc3_:Number = param1 - _SafeStr_7214;
         if(param1 != _SafeStr_7214)
         {
            _SafeStr_7214 = param1;
            _container.y = -_SafeStr_7214 * maxScrollV;
            _context.invalidate(_container,visibleRegion,1);
            if(_SafeStr_2128)
            {
               var _loc4_:_SafeCls_5966 = _SafeCls_5966.allocate("WE_SCROLL",this,null);
               _SafeStr_2128.dispatchEvent(null);
               null.recycle();
            }
         }
         if(!param2 && isScrollingWithWheel)
         {
            _SafeStr_7073 += _loc3_;
         }
      }
      
      public function get scrollStepH() : Number
      {
         return _SafeStr_8409;
      }
      
      public function get scrollStepV() : Number
      {
         return _SafeStr_8361;
      }
      
      public function set scrollStepH(param1:Number) : void
      {
         _SafeStr_8409 = param1;
      }
      
      public function set scrollStepV(param1:Number) : void
      {
         _SafeStr_8361 = param1;
      }
      
      public function set scaleToFitItems(param1:Boolean) : void
      {
         if(_scaleToFitItems != param1)
         {
            _scaleToFitItems = param1;
            updateScrollAreaRegion();
         }
      }
      
      public function get scaleToFitItems() : Boolean
      {
         return _scaleToFitItems;
      }
      
      public function set autoArrangeItems(param1:Boolean) : void
      {
         _arrangeListItems = param1;
         updateScrollAreaRegion();
      }
      
      public function get autoArrangeItems() : Boolean
      {
         return _arrangeListItems;
      }
      
      public function set resizeOnItemUpdate(param1:Boolean) : void
      {
         _resizeOnItemUpdate = param1;
         if(_container)
         {
            if(_SafeStr_6780)
            {
               _container.setParamFlag(4194304,param1);
            }
            else
            {
               _container.setParamFlag(8388608,param1);
            }
         }
      }
      
      public function set inverseResizeOnItemUpdate(param1:Boolean) : void
      {
         if(param1 != _inverseResizeOnItemUpdate)
         {
            _inverseResizeOnItemUpdate = param1;
            if(_container)
            {
               if(_SafeStr_6780)
               {
                  _container.setParamFlag(8388608,param1);
               }
               else
               {
                  _container.setParamFlag(4194304,param1);
               }
            }
            updateScrollAreaRegion();
         }
      }
      
      public function get resizeOnItemUpdate() : Boolean
      {
         return _resizeOnItemUpdate;
      }
      
      public function get inverseResizeOnItemUpdate() : Boolean
      {
         return _inverseResizeOnItemUpdate;
      }
      
      public function get iterator() : IIterator
      {
         return new ItemListIterator(this);
      }
      
      public function get firstListItem() : _SafeCls_5959
      {
         return numListItems > 0 ? getListItemAt(0) : null;
      }
      
      public function get lastListItem() : _SafeCls_5959
      {
         return numListItems > 0 ? getListItemAt(numListItems - 1) : null;
      }
      
      override public function set clipping(param1:Boolean) : void
      {
         super.clipping = param1;
         if(_container)
         {
            _container.clipping = param1;
         }
      }
      
      override public function dispose() : void
      {
         if(!_disposed)
         {
            _container.removeEventListener("WE_RESIZED",containerEventHandler);
            _container.removeEventListener("WE_CHILD_REMOVED",containerEventHandler);
            _container.removeEventListener("WE_CHILD_RESIZED",containerEventHandler);
            _container.removeEventListener("WE_CHILD_VISIBILITY",containerEventHandler);
            _container.removeEventListener("WE_CHILD_RELOCATED",containerEventHandler);
            _SafeStr_7527.removeEventListener("timer",updateScrolling);
            _SafeStr_7527.removeEventListener("timerComplete",endScrollWheel);
            super.dispose();
         }
      }
      
      override protected function cloneChildWindows(param1:WindowController) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < numListItems)
         {
            IItemListWindow(param1).addListItem(getListItemAt(_loc2_).clone());
            _loc2_++;
         }
      }
      
      public function get numListItems() : int
      {
         return _container != null ? _container.numChildren : 0;
      }
      
      public function addListItem(param1:_SafeCls_5959) : _SafeCls_5959
      {
         _SafeStr_6839 = true;
         if(_SafeStr_6780)
         {
            param1.x = _scrollAreaWidth + (numListItems > 0 ? _SafeStr_6993 : 0);
            _scrollAreaWidth = param1.right;
            _container.width = _scrollAreaWidth;
         }
         else
         {
            if(autoArrangeItems)
            {
               param1.y = _SafeStr_6648 + (numListItems > 0 ? _SafeStr_6993 : 0);
               _SafeStr_6648 = param1.bottom;
            }
            else
            {
               _SafeStr_6648 = Math.max(_SafeStr_6648,param1.bottom);
            }
            _container.height = _SafeStr_6648;
         }
         param1 = _container.addChild(param1);
         _SafeStr_6839 = false;
         return param1;
      }
      
      public function addListItemAt(param1:_SafeCls_5959, param2:uint) : _SafeCls_5959
      {
         param1 = _container.addChildAt(param1,param2);
         updateScrollAreaRegion();
         return param1;
      }
      
      public function getListItemAt(param1:uint) : _SafeCls_5959
      {
         return _container.getChildAt(param1);
      }
      
      public function getListItemByID(param1:uint) : _SafeCls_5959
      {
         return _container.getChildByID(param1);
      }
      
      public function getListItemByName(param1:String) : _SafeCls_5959
      {
         return _container.getChildByName(param1);
      }
      
      public function getListItemByTag(param1:String) : _SafeCls_5959
      {
         return _container.getChildByTag(param1);
      }
      
      public function getListItemIndex(param1:_SafeCls_5959) : int
      {
         return _container.getChildIndex(param1);
      }
      
      public function removeListItem(param1:_SafeCls_5959) : _SafeCls_5959
      {
         param1 = _container.removeChild(param1);
         if(param1)
         {
            updateScrollAreaRegion();
         }
         return param1;
      }
      
      public function removeListItemAt(param1:int) : _SafeCls_5959
      {
         return _container.removeChildAt(param1);
      }
      
      public function setListItemIndex(param1:_SafeCls_5959, param2:int) : void
      {
         _container.setChildIndex(param1,param2);
      }
      
      public function swapListItems(param1:_SafeCls_5959, param2:_SafeCls_5959) : void
      {
         _container.swapChildren(param1,param2);
         updateScrollAreaRegion();
      }
      
      public function swapListItemsAt(param1:int, param2:int) : void
      {
         _container.swapChildrenAt(param1,param2);
         updateScrollAreaRegion();
      }
      
      public function groupListItemsWithID(param1:uint, param2:Array, param3:int = 0) : uint
      {
         return _container.groupChildrenWithID(param1,param2,param3);
      }
      
      public function groupListItemsWithTag(param1:String, param2:Array, param3:int = 0) : uint
      {
         return _container.groupChildrenWithTag(param1,param2,param3);
      }
      
      public function removeListItems() : void
      {
         _SafeStr_6839 = true;
         while(numListItems > 0)
         {
            _container.removeChildAt(0);
         }
         _SafeStr_6839 = false;
         updateScrollAreaRegion();
      }
      
      public function destroyListItems() : void
      {
         _SafeStr_6839 = true;
         while(numListItems > 0)
         {
            _container.removeChildAt(0).destroy();
         }
         _SafeStr_6839 = false;
         updateScrollAreaRegion();
      }
      
      public function arrangeListItems() : void
      {
         updateScrollAreaRegion();
      }
      
      override public function populate(param1:Array) : void
      {
         WindowController(_container).populate(param1);
         updateScrollAreaRegion();
      }
      
      override public function update(param1:WindowController, param2:_SafeCls_5966) : Boolean
      {
         var _loc3_:Boolean = super.update(param1,param2);
         switch(param2.type)
         {
            case "WE_RESIZE":
               _SafeStr_9086 = true;
               break;
            case "WE_RESIZED":
               if(!_scaleToFitItems && !_inverseResizeOnItemUpdate)
               {
                  if(_SafeStr_6780)
                  {
                     _container.height = _SafeStr_6554;
                  }
                  else
                  {
                     _container.width = _SafeStr_6551;
                  }
               }
               updateScrollAreaRegion();
               _SafeStr_9086 = false;
               break;
            default:
               if(param2 is _SafeCls_5966)
               {
                  _loc3_ = process(param2 as _SafeCls_5966);
               }
         }
         return _loc3_;
      }
      
      override public function validateLocalPointIntersection(param1:Point, param2:BitmapData) : Boolean
      {
         return isInWindowBounds(param1);
      }
      
      public function process(param1:_SafeCls_5966) : Boolean
      {
         var _loc5_:* = false;
         if(param1 is WindowMouseEvent)
         {
            var _loc3_:int = int(WindowMouseEvent(param1).localX);
            var _loc4_:int = int(WindowMouseEvent(param1).localY);
         }
         switch(param1.type)
         {
            case "WME_WHEEL":
               handleScrollWheelEvent(param1);
               _loc5_ = !_SafeStr_9291;
               break;
            case "WME_DOWN":
               _SafeStr_9808 = 0;
               _SafeStr_9117 = 0;
               _SafeStr_9478 = _SafeStr_7138 * maxScrollH;
               _SafeStr_10086 = _SafeStr_7214 * maxScrollV;
               _SafeStr_7960 = true;
               _loc5_ = true;
               break;
            case "WME_MOVE":
               if(_SafeStr_7960 && !_SafeStr_9850 && _SafeStr_9326)
               {
                  if(_SafeStr_6780)
                  {
                     scrollH = (_SafeStr_9478 + _SafeStr_9808 - 0) / maxScrollH;
                  }
                  else
                  {
                     scrollV = (_SafeStr_10086 + _SafeStr_9117 - 0) / maxScrollV;
                  }
                  _loc5_ = true;
               }
               break;
            case "WME_UP":
            case "WME_UP_OUTSIDE":
               if(_SafeStr_7960)
               {
                  _SafeStr_7960 = false;
                  _loc5_ = true;
               }
         }
         return _loc5_;
      }
      
      protected function get isScrollHorizontal() : Boolean
      {
         return _SafeStr_6780;
      }
      
      protected function updateScrolling(param1:TimerEvent) : void
      {
         var _loc2_:Number = getTimer();
         var _loc5_:Number = (_loc2_ - _scrollWheelStartTime + 16.6) / _SafeStr_9696;
         var _loc3_:* = _loc2_ + 16.6 >= _scrollWheelStartTime + _SafeStr_9696;
         var _loc4_:Number = smoothInterpolation(_SafeStr_7073,scrollWheelTargetPos,_loc5_);
         if(isScrollHorizontal)
         {
            setScrollH(_loc4_,true);
         }
         else
         {
            setScrollV(_loc4_,true);
         }
         if(_loc3_)
         {
            endScrollWheel();
         }
      }
      
      private function endScrollWheel(param1:TimerEvent = null) : void
      {
         if(!isScrollingWithWheel)
         {
            return;
         }
         _scrollWheelStartTime = 0;
         _SafeStr_7073 = 0;
         _SafeStr_7753 = 0;
         _SafeStr_7527.reset();
      }
      
      private function get isScrollingWithWheel() : Boolean
      {
         return _SafeStr_7527.running;
      }
      
      private function get scrollWheelTargetPos() : Number
      {
         if(isScrollHorizontal)
         {
            return _SafeStr_7073 - _SafeStr_7753 * scrollStepH / maxScrollH;
         }
         return _SafeStr_7073 - _SafeStr_7753 * scrollStepV / maxScrollV;
      }
      
      public function scrollWithWheel(param1:int) : void
      {
         if(isScrollingWithWheel && (_SafeStr_7753 > 0 && param1 < 0 || _SafeStr_7753 < 0 && param1 > 0))
         {
            endScrollWheel();
         }
         _scrollWheelStartTime = getTimer();
         _SafeStr_7073 = isScrollHorizontal ? scrollH : scrollV;
         _SafeStr_7753 += param1;
         _SafeStr_7527.reset();
         _SafeStr_7527.start();
         updateScrolling(null);
      }
      
      protected function handleScrollWheelEvent(param1:_SafeCls_5966) : void
      {
         scrollWithWheel(WindowMouseEvent(param1).delta);
      }
      
      private function containerEventHandler(param1:_SafeCls_5966) : void
      {
         switch(param1.type)
         {
            case "WE_CHILD_REMOVED":
               updateScrollAreaRegion();
               break;
            case "WE_CHILD_RESIZED":
               if(!_SafeStr_9086)
               {
                  updateScrollAreaRegion();
               }
               break;
            case "WE_CHILD_VISIBILITY":
               updateScrollAreaRegion();
               break;
            case "WE_CHILD_RELOCATED":
               updateScrollAreaRegion();
               break;
            case "WE_RESIZED":
               if(_SafeStr_2128)
               {
                  var _loc2_:_SafeCls_5966 = _SafeCls_5966.allocate("WE_RESIZED",this,null);
                  _SafeStr_2128.dispatchEvent(null);
                  null.recycle();
               }
         }
      }
      
      protected function updateScrollAreaRegion() : void
      {
         if(_arrangeListItems && !_SafeStr_6839 && _container)
         {
            _SafeStr_6839 = true;
            var _loc2_:uint = uint(_container.numChildren);
            if(_SafeStr_6780)
            {
               _scrollAreaWidth = 0;
               _SafeStr_6648 = _SafeStr_6554;
               var _loc4_:int = 0;
               var _loc3_:uint = 0;
            }
            else
            {
               _scrollAreaWidth = _SafeStr_6551;
               _SafeStr_6648 = 0;
               _loc4_ = 0;
               _loc3_ = 0;
            }
            if(_SafeStr_7138 > 0)
            {
               if(_scrollAreaWidth <= _SafeStr_6551)
               {
                  scrollH = 0;
               }
               else
               {
                  _container.x = -(_SafeStr_7138 * maxScrollH);
               }
            }
            if(_SafeStr_7214 > 0)
            {
               if(_SafeStr_6648 <= _SafeStr_6554)
               {
                  scrollV = 0;
               }
               else
               {
                  _container.y = -(_SafeStr_7214 * maxScrollV);
               }
            }
            _container.height = _SafeStr_6648;
            _container.width = _scrollAreaWidth;
            if(_inverseResizeOnItemUpdate)
            {
               if(_SafeStr_6780)
               {
                  limits.minHeight = 0;
                  limits.maxHeight = 0;
                  _container.height = 0;
               }
               else
               {
                  limits.minWidth = 0;
                  limits.maxWidth = 0;
                  _container.width = 0;
               }
            }
            _SafeStr_6839 = false;
         }
      }
      
      private function getChildRequiredHorizontalSpace(param1:_SafeCls_5959) : int
      {
         var _loc2_:uint = uint(param1.param & 0xC0);
         if(_loc2_ == 128)
         {
            var _loc4_:int = Math.max(0,param1.x);
            var _loc3_:int = Math.max(0,_SafeStr_6551 - param1.x - param1.width);
            return param1.limits.minWidth + 0 + 0;
         }
         if(_loc2_ == 64)
         {
            return _SafeStr_6551 - param1.x;
         }
         if(_loc2_ == 192)
         {
            return param1.width;
         }
         return param1.x + param1.width;
      }
      
      private function getChildRequiredVerticalSpace(param1:_SafeCls_5959) : int
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:uint = uint(param1.param & 0x0C00);
         if(_loc4_ == 2048)
         {
            _loc2_ = param1.y;
            _loc3_ = _SafeStr_6554 - param1.y - param1.height;
            return param1.limits.minWidth + _loc2_ + _loc3_;
         }
         if(_loc4_ == 1024)
         {
            return _SafeStr_6554 - param1.y;
         }
         if(_loc4_ == 3072)
         {
            return param1.height;
         }
         return param1.y + param1.height;
      }
      
      override public function get properties() : Array
      {
         var _loc1_:Array = super.properties;
         _loc1_.push(createProperty("spacing",_SafeStr_6993));
         _loc1_.push(createProperty("auto_arrange_items",_arrangeListItems));
         _loc1_.push(createProperty("scale_to_fit_items",_scaleToFitItems));
         _loc1_.push(createProperty("resize_on_item_update",_resizeOnItemUpdate));
         _loc1_.push(createProperty("inverse_resize_on_item_update",_inverseResizeOnItemUpdate));
         _loc1_.push(createProperty("scroll_step_h",_SafeStr_8409));
         _loc1_.push(createProperty("scroll_step_v",_SafeStr_8361));
         return _loc1_;
      }
      
      override public function set properties(param1:Array) : void
      {
         for each(var _loc2_ in param1)
         {
            switch(_loc2_.key)
            {
               case "spacing":
                  spacing = _loc2_.value as int;
                  break;
               case "scale_to_fit_items":
                  scaleToFitItems = _loc2_.value as Boolean;
                  break;
               case "resize_on_item_update":
                  resizeOnItemUpdate = _loc2_.value as Boolean;
                  break;
               case "inverse_resize_on_item_update":
                  inverseResizeOnItemUpdate = _loc2_.value as Boolean;
                  break;
               case "auto_arrange_items":
                  _arrangeListItems = _loc2_.value as Boolean;
                  break;
               case "scroll_step_h":
                  _SafeStr_8409 = _loc2_.value as Number;
                  break;
               case "scroll_step_v":
                  _SafeStr_8361 = _loc2_.value as Number;
            }
         }
         super.properties = param1;
      }
      
      public function stopDragging() : void
      {
         _SafeStr_7960 = false;
      }
      
      public function set disableAutodrag(param1:Boolean) : void
      {
         _SafeStr_9850 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_2128 = "_-125"
 * @identifier _SafeStr_2484 = "get"
 * @identifier _SafeStr_6551 = "_-m1U"
 * @identifier _SafeStr_6554 = "_-NP"
 * @identifier _SafeStr_6648 = "_-m11"
 * @identifier _SafeStr_6780 = "_-X1T"
 * @identifier _SafeStr_6807 = "_-Ga"
 * @identifier _SafeStr_6839 = "_-M23"
 * @identifier _SafeStr_6993 = "_-Fo"
 * @identifier _SafeStr_7073 = "_-82"
 * @identifier _SafeStr_7138 = "_-5E"
 * @identifier _SafeStr_7214 = "_-yP"
 * @identifier _SafeStr_7527 = "_-x12"
 * @identifier _SafeStr_7753 = "_-t1A"
 * @identifier _SafeStr_7960 = "_-a1n"
 * @identifier _SafeStr_8361 = "_-Z1q"
 * @identifier _SafeStr_8409 = "_-u16"
 * @identifier _SafeStr_9086 = "_-f1o"
 * @identifier _SafeStr_9117 = "_-zt"
 * @identifier _SafeStr_9291 = "_-j1q"
 * @identifier _SafeStr_9326 = "_-iE"
 * @identifier _SafeStr_9478 = "_-G2r"
 * @identifier _SafeStr_9696 = "_-GF"
 * @identifier _SafeStr_9808 = "_-d1H"
 * @identifier _SafeStr_9850 = "_-C2g"
 * @identifier _SafeStr_10086 = "_-H3"
 */
