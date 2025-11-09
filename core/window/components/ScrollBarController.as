package com.sulake.core.window.components
{
   import com.sulake.core.window.WindowContext;
   import com.sulake.core.window.WindowController;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events.WindowTouchEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils.PropertyStruct;
   import com.sulake.core.window.utils.tablet.ITouchAwareWindow;
   import flash.geom.Rectangle;
   
   public class ScrollBarController extends InteractiveController implements IScrollbarWindow, ITouchAwareWindow
   {
      
      private static const SCROLL_BUTTON_INCREMENT:String = "increment";
      
      private static const SCROLL_BUTTON_DECREMENT:String = "decrement";
      
      private static const SCROLL_SLIDER_TRACK:String = "slider_track";
      
      private static const SCROLL_SLIDER_BAR:String = "slider_bar";
      
      protected var _offset:Number = 0;
      
      protected var _SafeStr_7993:Number = 0.1;
      
      protected var _SafeStr_6559:IScrollableWindow;
      
      private var _SafeStr_6780:Boolean;
      
      private var _targetName:String;
      
      private var _SafeStr_7687:Boolean = false;
      
      public function ScrollBarController(param1:String, param2:uint, param3:uint, param4:uint, param5:WindowContext, param6:Rectangle, param7:_SafeCls_5959, param8:Function, param9:Array = null, param10:Array = null, param11:uint = 0, param12:IScrollableWindow = null)
      {
         super(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
         _SafeStr_6807 = false;
         _SafeStr_6559 = param12;
         _SafeStr_6780 = param2 == 130;
         var _loc13_:Array = [];
         groupChildrenWithTag("_INTERNAL",_loc13_,-1);
         for each(var _loc14_ in _loc13_)
         {
            _loc14_.procedure = scrollButtonEventProc;
         }
         updateLiftSizeAndPosition();
      }
      
      public function get scrollH() : Number
      {
         return _SafeStr_6780 ? _offset : 0;
      }
      
      public function get scrollV() : Number
      {
         return _SafeStr_6780 ? 0 : _offset;
      }
      
      public function get scrollable() : IScrollableWindow
      {
         return _SafeStr_6559;
      }
      
      public function set scrollH(param1:Number) : void
      {
         if(_SafeStr_6780)
         {
            if(setScrollPosition(param1,true))
            {
               updateLiftSizeAndPosition();
            }
         }
      }
      
      public function set scrollV(param1:Number) : void
      {
         if(!_SafeStr_6780)
         {
            if(setScrollPosition(param1,true))
            {
               updateLiftSizeAndPosition();
            }
         }
      }
      
      public function set scrollable(param1:IScrollableWindow) : void
      {
         if(_SafeStr_6559 != null && !_SafeStr_6559.disposed)
         {
            _SafeStr_6559.removeEventListener("WE_RESIZED",onScrollableResized);
            _SafeStr_6559.removeEventListener("WE_SCROLL",onScrollableScrolled);
         }
         _SafeStr_6559 = param1;
         if(_SafeStr_6559 != null && !_SafeStr_6559.disposed)
         {
            _SafeStr_6559.addEventListener("WE_RESIZED",onScrollableResized);
            _SafeStr_6559.addEventListener("WE_SCROLL",onScrollableScrolled);
            updateLiftSizeAndPosition();
         }
      }
      
      public function get horizontal() : Boolean
      {
         return _SafeStr_6780;
      }
      
      public function get vertical() : Boolean
      {
         return !_SafeStr_6780;
      }
      
      override public function get properties() : Array
      {
         var _loc1_:Array = super.properties;
         var _loc2_:String = null;
         if(_SafeStr_6559 is _SafeCls_5959)
         {
            _loc2_ = _SafeCls_5959(_SafeStr_6559).name;
         }
         else if(_targetName != null)
         {
            _loc2_ = _targetName;
         }
         if(_loc2_ == null)
         {
            _loc1_.push(getDefaultProperty("scrollable"));
         }
         else
         {
            _loc1_.push(createProperty("scrollable",_loc2_));
         }
         return _loc1_;
      }
      
      override public function set properties(param1:Array) : void
      {
         for each(var _loc2_ in param1)
         {
            var _loc3_:* = _loc2_.key;
            if("scrollable" === _loc3_)
            {
               _targetName = _loc2_.value as String;
               _SafeStr_6559 = null;
            }
         }
         super.properties = param1;
      }
      
      protected function get track() : WindowController
      {
         return findChildByName("slider_track") as WindowController;
      }
      
      protected function get lift() : WindowController
      {
         return track.findChildByName("slider_bar") as WindowController;
      }
      
      override public function dispose() : void
      {
         scrollable = null;
         super.dispose();
      }
      
      override public function enable() : Boolean
      {
         var _loc1_:Array = null;
         var _loc2_:* = 0;
         if(super.enable())
         {
            _loc1_ = [];
            groupChildrenWithTag("_INTERNAL",_loc1_,-1);
            _loc2_ = 0;
            while(_loc2_ < _loc1_.length)
            {
               _SafeCls_5959(_loc1_[_loc2_]).enable();
               _loc2_++;
            }
            return true;
         }
         return false;
      }
      
      override public function disable() : Boolean
      {
         var _loc1_:Array = null;
         var _loc2_:* = 0;
         if(super.disable())
         {
            _loc1_ = [];
            groupChildrenWithTag("_INTERNAL",_loc1_,-1);
            _loc2_ = 0;
            while(_loc2_ < _loc1_.length)
            {
               _SafeCls_5959(_loc1_[_loc2_]).disable();
               _loc2_++;
            }
            return true;
         }
         return false;
      }
      
      protected function setScrollPosition(param1:Number, param2:Boolean) : Boolean
      {
         if(_SafeStr_6559 == null || Boolean(_SafeStr_6559.disposed))
         {
            if(!resolveScrollTarget())
            {
               return false;
            }
         }
         if(param1 < 0)
         {
            param1 = 0;
         }
         if(param1 > 1)
         {
            param1 = 1;
         }
         _offset = param1;
         if(param2)
         {
            if(_SafeStr_6780)
            {
               var _loc3_:* = _SafeStr_6559.scrollH != _offset;
            }
            else
            {
               _loc3_ = _SafeStr_6559.scrollV != _offset;
            }
         }
         return false;
      }
      
      override public function update(param1:WindowController, param2:_SafeCls_5966) : Boolean
      {
         var _loc5_:* = param1.name;
         if("slider_bar" === _loc5_)
         {
            if(param2.type == "WE_CHILD_RELOCATED")
            {
               if(!_SafeStr_7687)
               {
                  var _loc3_:ScrollBarLiftController = ScrollBarLiftController(param1);
                  if(_SafeStr_6780)
                  {
                     setScrollPosition(null.scrollbarOffsetX,true);
                  }
                  else
                  {
                     setScrollPosition(null.scrollbarOffsetY,true);
                  }
               }
            }
         }
         var _loc4_:Boolean = super.update(param1,param2);
         if(param2.type == "WE_PARENT_ADDED")
         {
            if(_SafeStr_6559 == null)
            {
               resolveScrollTarget();
            }
         }
         if(param1 == this)
         {
            if(param2.type == "WE_RESIZED")
            {
               updateLiftSizeAndPosition();
            }
            else if(param2.type == "WME_WHEEL")
            {
               if(WindowMouseEvent(param2).delta > 0)
               {
                  if(_SafeStr_6780)
                  {
                     scrollH -= _SafeStr_7993;
                  }
                  else
                  {
                     scrollV -= _SafeStr_7993;
                  }
               }
               else if(_SafeStr_6780)
               {
                  scrollH += _SafeStr_7993;
               }
               else
               {
                  scrollV += _SafeStr_7993;
               }
               _loc4_ = true;
            }
         }
         return _loc4_;
      }
      
      private function updateLiftSizeAndPosition() : void
      {
         var _loc3_:int = 0;
         var _loc4_:Number = NaN;
         if(_SafeStr_6559 == null || Boolean(_SafeStr_6559.disposed))
         {
            if(_disposed || !resolveScrollTarget())
            {
               return;
            }
         }
         var _loc2_:WindowController = track;
         var _loc1_:WindowController = lift;
         if(_loc1_ != null)
         {
            if(_SafeStr_6780)
            {
               _loc4_ = _SafeStr_6559.visibleRegion.width / _SafeStr_6559.scrollableRegion.width;
               if(_loc4_ > 1)
               {
                  _loc4_ = 1;
               }
               _loc3_ = _loc4_ * _loc2_.width;
               _loc1_.width = _loc3_;
               _loc1_.x = Math.round(_SafeStr_6559.scrollH * (_loc2_.width - _loc3_));
            }
            else
            {
               _loc4_ = _SafeStr_6559.visibleRegion.height / _SafeStr_6559.scrollableRegion.height;
               if(_loc4_ > 1)
               {
                  _loc4_ = 1;
               }
               _loc3_ = _loc4_ * _loc2_.height;
               _loc1_.height = _loc3_;
               _loc1_.y = Math.round(_SafeStr_6559.scrollV * (_loc2_.height - _loc1_.height));
            }
         }
         if(_loc4_ == 1)
         {
            disable();
         }
         else
         {
            enable();
         }
      }
      
      private function nullEventProc(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
      }
      
      private function scrollButtonEventProc(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:_SafeCls_5959 = null;
         var _loc6_:Boolean = false;
         if(param1.type == "WME_DOWN" || param1.type == "WTE_TAP")
         {
            if(param2.name == "increment")
            {
               if(_SafeStr_6559)
               {
                  _SafeStr_7687 = true;
                  if(_SafeStr_6780)
                  {
                     scrollH += _SafeStr_6559.scrollStepH / _SafeStr_6559.maxScrollH;
                  }
                  else
                  {
                     scrollV += _SafeStr_6559.scrollStepV / _SafeStr_6559.maxScrollV;
                  }
                  _SafeStr_7687 = false;
               }
            }
            else if(param2.name == "decrement")
            {
               if(_SafeStr_6559)
               {
                  _SafeStr_7687 = true;
                  if(_SafeStr_6780)
                  {
                     scrollH -= _SafeStr_6559.scrollStepH / _SafeStr_6559.maxScrollH;
                  }
                  else
                  {
                     scrollV -= _SafeStr_6559.scrollStepV / _SafeStr_6559.maxScrollV;
                  }
                  _SafeStr_7687 = false;
               }
            }
            else if(param2.name == "slider_track")
            {
               if(param1 is WindowMouseEvent)
               {
                  _loc5_ = int(WindowMouseEvent(param1).localX);
                  _loc4_ = int(WindowMouseEvent(param1).localY);
               }
               else if(param1 is WindowTouchEvent)
               {
                  _loc5_ = int(WindowTouchEvent(param1).localX);
                  _loc4_ = int(WindowTouchEvent(param1).localY);
               }
               _loc3_ = WindowController(param2).getChildByName("slider_bar");
               if(_SafeStr_6780)
               {
                  if(_loc5_ < _loc3_.x)
                  {
                     scrollH -= (_SafeStr_6559.visibleRegion.width - _SafeStr_6559.scrollStepH) / _SafeStr_6559.maxScrollH;
                  }
                  else if(_loc5_ > _loc3_.right)
                  {
                     scrollH += (_SafeStr_6559.visibleRegion.width - _SafeStr_6559.scrollStepH) / _SafeStr_6559.maxScrollH;
                  }
               }
               else if(_loc4_ < _loc3_.y)
               {
                  scrollV -= (_SafeStr_6559.visibleRegion.height - _SafeStr_6559.scrollStepV) / _SafeStr_6559.maxScrollV;
               }
               else if(_loc4_ > _loc3_.bottom)
               {
                  scrollV += (_SafeStr_6559.visibleRegion.height - _SafeStr_6559.scrollStepV) / _SafeStr_6559.maxScrollV;
               }
               _loc6_ = true;
            }
         }
         if(param1.type == "WME_WHEEL")
         {
            if(WindowMouseEvent(param1).delta > 0)
            {
               if(_SafeStr_6780)
               {
                  scrollH -= _SafeStr_7993;
               }
               else
               {
                  scrollV -= _SafeStr_7993;
               }
            }
            else if(_SafeStr_6780)
            {
               scrollH += _SafeStr_7993;
            }
            else
            {
               scrollV += _SafeStr_7993;
            }
            _loc6_ = true;
         }
         if(_loc6_)
         {
            updateLiftSizeAndPosition();
         }
      }
      
      private function resolveScrollTarget() : Boolean
      {
         var _loc1_:IScrollableWindow = null;
         var _loc4_:IScrollableWindow = null;
         var _loc3_:* = 0;
         var _loc2_:* = 0;
         if(_SafeStr_6559 != null)
         {
            if(!_SafeStr_6559.disposed)
            {
               return true;
            }
         }
         if(_targetName != null)
         {
            _loc1_ = findParentByName(_targetName) as IScrollableWindow;
            if(_loc1_ == null && _parent is _SafeCls_5986 && !(_parent is _SafeCls_6080))
            {
               _loc1_ = _SafeCls_5986(_parent).findChildByName(_targetName) as IScrollableWindow;
               if(_loc1_)
               {
                  scrollable = _loc1_;
                  return true;
               }
            }
         }
         if(_parent is IScrollableWindow)
         {
            scrollable = IScrollableWindow(_parent);
            return true;
         }
         if(_parent is _SafeCls_5986 && !(_parent is _SafeCls_6080))
         {
            _loc2_ = uint(_SafeCls_5986(_parent).numChildren);
            _loc3_ = 0;
            while(_loc3_ < _loc2_)
            {
               _loc4_ = _SafeCls_5986(_parent).getChildAt(_loc3_) as IScrollableWindow;
               if(_loc4_)
               {
                  scrollable = _loc4_;
                  return true;
               }
               _loc3_++;
            }
         }
         return false;
      }
      
      private function onScrollableResized(param1:_SafeCls_5966) : void
      {
         updateLiftSizeAndPosition();
         setScrollPosition(_offset,false);
      }
      
      private function onScrollableScrolled(param1:_SafeCls_5966) : void
      {
         updateLiftSizeAndPosition();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6080 = "_-jE"
 * @identifier _SafeStr_6559 = "_-c1L"
 * @identifier _SafeStr_6780 = "_-X1T"
 * @identifier _SafeStr_6807 = "_-Ga"
 * @identifier _SafeStr_7687 = "_-L11"
 * @identifier _SafeStr_7993 = "_-C1Z"
 */
