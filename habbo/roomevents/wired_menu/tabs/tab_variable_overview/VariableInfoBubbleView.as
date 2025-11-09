package com.sulake.habbo.roomevents.wired_menu.tabs.tab_variable_overview
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6080;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.ui.IRoomDesktop;
   import com.sulake.habbo.utils.FixedSizeStack;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class VariableInfoBubbleView implements _SafeCls_47, _SafeCls_75
   {
      
      private static const _SafeStr_10820:int = 18;
      
      public static const _SafeStr_10258:int = 3;
      
      private static var STATE_IDLE:int = 0;
      
      private static var STATE_AWAIT_TARGET_RECT:int = 1;
      
      private static var STATE_ACTIVE:int = 1;
      
      private var _disposed:Boolean;
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _SafeStr_2288:int = STATE_IDLE;
      
      private var _SafeStr_2599:int;
      
      private var _SafeStr_2537:int;
      
      private var _SafeStr_9843:Boolean;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_8532:int = 0;
      
      protected var _SafeStr_8219:FixedSizeStack = new FixedSizeStack(18);
      
      public function VariableInfoBubbleView(param1:HabboUserDefinedRoomEvents)
      {
         super();
         _roomEvents = param1;
         var _loc2_:XmlAsset = _roomEvents.assets.getAssetByName("variable_value_info_bubble_xml") as XmlAsset;
         _window = _roomEvents.windowManager.buildFromXML(_loc2_.content as XML,0) as _SafeCls_5986;
         _window.ignoreMouseEvents = true;
      }
      
      public function updateValue(param1:String) : void
      {
         if(_SafeStr_2288 == STATE_IDLE)
         {
            return;
         }
         valueText.text = param1;
      }
      
      public function setActive(param1:String, param2:int, param3:int, param4:Boolean) : void
      {
         if(_SafeStr_2288 != STATE_IDLE)
         {
            return;
         }
         valueText.text = param1;
         _SafeStr_2599 = param2;
         _SafeStr_2537 = param3;
         _SafeStr_9843 = param4;
         _SafeStr_2288 = STATE_AWAIT_TARGET_RECT;
      }
      
      public function setInactive() : void
      {
         valueText.text = "";
         _SafeStr_2599 = 0;
         _SafeStr_2537 = 0;
         _SafeStr_8532 = 0;
         _SafeStr_8219.reset();
         _SafeStr_2288 = STATE_IDLE;
         hide();
      }
      
      private function show() : void
      {
         var _loc1_:_SafeCls_6080 = null;
         _window.visible = true;
         if(_window.parent == null)
         {
            _loc1_ = _roomEvents.windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.addChild(_window);
            }
         }
         else
         {
            _window.activate();
         }
      }
      
      private function hide() : void
      {
         var _loc1_:_SafeCls_6080 = null;
         _window.visible = false;
         if(_window.parent != null)
         {
            _loc1_ = _roomEvents.windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.removeChild(_window);
            }
         }
      }
      
      private function get valueText() : ITextWindow
      {
         return _window.findChildByName("value") as ITextWindow;
      }
      
      public function update(param1:uint) : void
      {
         if(_SafeStr_2288 == STATE_IDLE)
         {
            return;
         }
         var _loc10_:IRoomEngine = _roomEvents.roomEngine;
         var _loc3_:IRoomDesktop = _roomEvents.roomDesktop;
         var _loc4_:Rectangle = _loc10_.getRoomObjectBoundingRectangle(_loc10_.activeRoomId,_SafeStr_2599,_SafeStr_2537,_loc3_.getFirstCanvasId());
         var _loc5_:Point = _loc10_.getRoomObjectScreenLocation(_loc10_.activeRoomId,_SafeStr_2599,_SafeStr_2537,_loc3_.getFirstCanvasId());
         var _loc6_:Rectangle = _loc3_.getRoomViewRect();
         if(_loc4_ && _loc5_ && _loc6_)
         {
            _loc4_.offset(_loc6_.x,_loc6_.y);
            _loc5_.offset(_loc6_.x,_loc6_.y);
         }
         if(!_loc4_ || !_loc5_)
         {
            return;
         }
         var _loc2_:int = getOffset(_loc4_);
         var _loc7_:int = _loc5_.y - _loc4_.top;
         _SafeStr_8219.addValue(_loc7_);
         var _loc8_:int = _SafeStr_8219.getMax();
         if(_loc8_ < _SafeStr_8532 - 3)
         {
            _loc8_ = _SafeStr_8532 - 3;
         }
         var _loc9_:int = _loc5_.y - _loc8_;
         _SafeStr_8532 = _loc8_;
         _window.x = _loc5_.x - _window.width / 2;
         _window.y = _loc9_ + _loc2_;
         if(_SafeStr_2288 == STATE_AWAIT_TARGET_RECT)
         {
            _SafeStr_2288 = STATE_ACTIVE;
            show();
         }
      }
      
      private function getOffset(param1:Rectangle) : int
      {
         var _loc2_:int = -_window.height;
         if(_SafeStr_9843)
         {
            _loc2_ += param1.height > 50 ? 25 : 0;
         }
         else
         {
            _loc2_ -= 4;
         }
         return _loc2_;
      }
      
      public function get objectId() : int
      {
         return _SafeStr_2599;
      }
      
      public function get category() : int
      {
         return _SafeStr_2537;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         hide();
         _window.dispose();
         _window = null;
         _roomEvents = null;
         _SafeStr_8219 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6080 = "_-jE"
 * @identifier _SafeStr_2288 = "_-6c"
 * @identifier _SafeStr_2537 = "_-mx"
 * @identifier _SafeStr_2599 = "_-b1d"
 * @identifier _SafeStr_8219 = "_-Ge"
 * @identifier _SafeStr_8532 = "_-b2"
 * @identifier _SafeStr_9843 = "_-fZ"
 * @identifier _SafeStr_10258 = "_-E1z"
 * @identifier _SafeStr_10820 = "_-V9"
 */
