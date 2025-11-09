package com.sulake.habbo.freeflowchat.viewer.simulation
{
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.freeflowchat.HabboFreeFlowChat;
   import com.sulake.habbo.freeflowchat.viewer.visualization.PooledChatBubble;
   import flash.geom.Point;
   
   public class ChatFlowStage implements _SafeCls_47, _SafeCls_75
   {
      
      public static const MOVE_UP_AMOUNT_PIXELS:int = 19;
      
      private static const CLEANUP_TIMER_DELAY:int = 5000;
      
      private static const MOVE_UP_TIMER_DEFAULT:int = 10000;
      
      private static const MAX_ITERATIONS:int = 20;
      
      private static const MAX_COLLISION_SIDEWAYS_IMPULSE:int = 15;
      
      private static const MOVE_UP_IMPULSE_LIMIT:Number = 8;
      
      private const MINIMUM_COLLIDER_WIDTH:int = 240;
      
      private var _SafeStr_6578:HabboFreeFlowChat;
      
      private var _simulationTime:uint = 0;
      
      private var _SafeStr_8799:uint = 0;
      
      private var _SafeStr_10047:uint = 0;
      
      private var _SafeStr_8293:_SafeCls_6257 = new _SafeCls_6257();
      
      private var _SafeStr_6707:Vector.<ChatBubbleSimulationEntity> = new Vector.<ChatBubbleSimulationEntity>(0);
      
      private var _toRemove:Vector.<ChatBubbleSimulationEntity> = new Vector.<ChatBubbleSimulationEntity>(0);
      
      private var _SafeStr_7642:Boolean = false;
      
      private var _SafeStr_8169:int = 10000;
      
      private var _SafeStr_9178:Boolean = true;
      
      private var _SafeStr_10816:Boolean = false;
      
      private var _SafeStr_7697:int = 0;
      
      public function ChatFlowStage(param1:HabboFreeFlowChat)
      {
         super();
         _SafeStr_6578 = param1;
         _SafeStr_6578.registerUpdateReceiver(this,2);
         refreshSettings();
      }
      
      public function refreshSettings() : void
      {
         if(_SafeStr_6578.roomChatSettings)
         {
            _SafeStr_7642 = _SafeStr_6578.roomChatSettings.mode == 1;
            _SafeStr_9178 = !_SafeStr_7642;
            switch(_SafeStr_6578.roomChatSettings.scrollSpeed)
            {
               case 0:
                  _SafeStr_8169 = 3000;
                  break;
               case 1:
                  _SafeStr_8169 = 6000;
                  break;
               case 2:
                  _SafeStr_8169 = 12000;
            }
         }
      }
      
      public function dispose() : void
      {
         if(!disposed)
         {
            if(_SafeStr_6578)
            {
               _SafeStr_6578.removeUpdateReceiver(this);
               _SafeStr_6578 = null;
            }
         }
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_6578 == null;
      }
      
      public function insertBubble(param1:PooledChatBubble) : Point
      {
         var _loc11_:ChatBubbleSimulationEntity = null;
         var _loc3_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc8_:Number = NaN;
         if(_SafeStr_7697 == 0)
         {
            _SafeStr_7697 = _SafeStr_6578.chatFlowViewer.viewBottom;
         }
         if(!_SafeStr_7642 && param1.width < 240)
         {
            _loc11_ = new ChatBubbleSimulationWithLimitedWideRect(param1);
         }
         else
         {
            _loc11_ = new ChatBubbleSimulationEntity(param1,_SafeStr_7642);
         }
         var _loc9_:Point = new Point(param1.userScreenPos.x - _loc11_.visualRect.width / 2,_SafeStr_6578.chatFlowViewer.viewBottom);
         var _loc4_:Point = _SafeStr_6578.roomEngine.getRoomCanvasScreenOffset(param1.roomId);
         if(_loc4_ != null)
         {
            _loc9_.x -= _loc4_.x;
         }
         _loc9_.y -= param1.overlap ? param1.overlap.y : 0;
         _loc9_.x -= param1.overlap ? param1.overlap.x : 0;
         _loc11_.initializePosition(_loc9_.x,_loc9_.y);
         if(!(_SafeStr_9178 && !_SafeStr_7642))
         {
            _SafeStr_6707.push(_loc11_);
            _loc9_.x -= param1.overlap ? param1.overlap.x : 0;
            if(_SafeStr_7642)
            {
               _SafeStr_8799 = _simulationTime;
            }
            return _loc9_;
         }
         var _loc6_:int = 0;
         while(true)
         {
            _loc3_ = 0;
            for each(var _loc7_ in _SafeStr_6707)
            {
               _loc3_ += _SafeStr_8293.getAttraction(_loc11_,_loc7_,60,40);
            }
            _loc11_.x += _loc3_;
            _loc6_++;
         }
      }
      
      public function update(param1:uint) : void
      {
         var _loc3_:int = 0;
         var _loc2_:ChatBubbleSimulationEntity = null;
         _simulationTime += param1;
         simulate();
         if(_SafeStr_8799 + _SafeStr_8169 < _simulationTime)
         {
            scrollUp();
            _SafeStr_8799 = _simulationTime;
         }
         _loc3_ = 0;
         while(_loc3_ < _SafeStr_6707.length)
         {
            _loc2_ = _SafeStr_6707[_loc3_];
            _loc2_.syncToVisualization();
            if(!_loc2_.isSpacer)
            {
               _loc2_.fullHeightCollision = false;
               if(_loc3_ > 0 && _loc2_.visualizationHasHitMargin)
               {
                  _loc2_.fullHeightCollision = true;
                  _SafeStr_6707[_loc3_ - 1].fullHeightCollision = true;
               }
            }
            _loc3_++;
         }
         if(_SafeStr_10047 + 5000 < _simulationTime)
         {
            cleanup();
            _SafeStr_10047 = _simulationTime;
         }
      }
      
      public function clear() : void
      {
         for each(var _loc1_ in _SafeStr_6707)
         {
            _loc1_.readyToRecycle = true;
         }
         update(0);
         _SafeStr_6578.chatFlowViewer.update(0);
      }
      
      private function simulate() : void
      {
         var _loc7_:* = undefined;
         var _loc2_:* = null;
         var _loc5_:* = null;
         var _loc11_:* = null;
         var _loc4_:* = null;
         var _loc9_:int = 0;
         var _loc6_:int = 0;
         var _loc1_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc8_:Number = NaN;
         _loc9_ = 0;
         while(_loc9_ < 20)
         {
            _loc7_ = new Vector.<ChatBubbleCollisionEvent>(0);
            for each(_loc11_ in _SafeStr_6707)
            {
               _loc11_.resetSimulationStep();
               for each(_loc4_ in _SafeStr_6707)
               {
                  if(_loc11_ != _loc4_ && _loc11_.intersectsWith(_loc4_))
                  {
                     _loc7_.push(new ChatBubbleCollisionEvent(_loc11_,_loc4_));
                  }
               }
            }
            if(_loc7_.length == 0)
            {
               break;
            }
            if(_SafeStr_7642)
            {
               for each(_loc2_ in _loc7_)
               {
                  if(!_loc2_.first.hasCollidedWith(_loc2_.second) && !_loc2_.second.hasCollidedWith(_loc2_.first))
                  {
                     if(_loc2_.areSameY)
                     {
                        _loc2_.older.addVerticalImpulse(-_loc2_.older.wideRect.height);
                     }
                     else
                     {
                        _loc6_ = _loc2_.first.visualIntertersectsWith(_loc2_.second) ? _loc2_.top.visualRect.bottom : _loc2_.top.wideRect.bottom;
                        _loc2_.top.addVerticalImpulse(-(_loc6_ - _loc2_.bottom.y + 1));
                     }
                  }
                  _loc2_.first.addCollisionHandled(_loc2_.second);
                  _loc2_.second.addCollisionHandled(_loc2_.first);
               }
            }
            else
            {
               for each(_loc2_ in _loc7_)
               {
                  if(!_loc2_.first.hasCollidedWith(_loc2_.second) && !_loc2_.second.hasCollidedWith(_loc2_.first))
                  {
                     _loc1_ = _loc2_.left is ChatBubbleSimulationWithLimitedWideRect ? ChatBubbleSimulationWithLimitedWideRect(_loc2_.left).wideRectOffset + _loc2_.left.x : _loc2_.left.x;
                     _loc10_ = _loc2_.right is ChatBubbleSimulationWithLimitedWideRect ? ChatBubbleSimulationWithLimitedWideRect(_loc2_.right).wideRectOffset + _loc2_.right.x : _loc2_.right.x;
                     _loc3_ = _loc2_.left is ChatBubbleSimulationWithLimitedWideRect ? _loc2_.left.wideRect.width : _loc2_.left.visualRect.width;
                     _loc8_ = Math.abs(_loc1_ + _loc3_ - _loc10_) / 2;
                     if(_loc8_ <= 15)
                     {
                        _loc2_.left.addHorizontalImpulse(-_loc8_);
                        _loc2_.right.addHorizontalImpulse(_loc8_ + 1);
                     }
                     else if(_loc2_.areSameY)
                     {
                        _loc2_.older.addVerticalImpulse(-_loc2_.older.visualRect.height);
                     }
                     else
                     {
                        _loc2_.top.addVerticalImpulse(-(_loc2_.top.visualRect.bottom - _loc2_.bottom.y + 1));
                     }
                     _loc2_.first.addCollisionHandled(_loc2_.second);
                     _loc2_.second.addCollisionHandled(_loc2_.first);
                  }
               }
            }
            for each(_loc5_ in _SafeStr_6707)
            {
               _loc5_.applyImpulseForces(8);
            }
            _loc9_++;
         }
      }
      
      private function scrollUp() : void
      {
         if(_SafeStr_6578.chatFlowViewer == null)
         {
            return;
         }
         for each(var _loc1_ in _SafeStr_6707)
         {
            if(_SafeStr_9178)
            {
               for each(var _loc2_ in _SafeStr_6707)
               {
                  if(_loc1_ != _loc2_)
                  {
                     _loc1_.x += _SafeStr_8293.getAttraction(_loc1_,_loc2_);
                  }
               }
            }
            _loc1_.y -= 19;
         }
         if(_SafeStr_7642)
         {
            insertBubble(_SafeStr_6578.chatBubbleFactory.getNewEmptySpace(19));
            _SafeStr_6707[_SafeStr_6707.length - 1].fullHeightCollision = true;
            _SafeStr_6707[_SafeStr_6707.length - 1].isSpacer = true;
         }
         simulate();
      }
      
      private function cleanup() : void
      {
         var _loc3_:int = 0;
         for each(var _loc1_ in _SafeStr_6707)
         {
            if(_loc1_.visualRect.bottom < -10 || _loc1_.readyToRecycle)
            {
               _loc1_.readyToRecycle = true;
               if(_toRemove.indexOf(_loc1_) == -1)
               {
                  _toRemove.push(_loc1_);
               }
            }
         }
         if(_toRemove.length > 0)
         {
            for each(var _loc2_ in _toRemove)
            {
               _loc3_ = int(_SafeStr_6707.indexOf(_loc2_));
               _loc2_.dispose();
               _SafeStr_6707.splice(_loc3_,1);
            }
            _toRemove = new Vector.<ChatBubbleSimulationEntity>(0);
         }
      }
      
      public function resize(param1:int, param2:int) : void
      {
         if(!_SafeStr_6578)
         {
            return;
         }
         if(!_SafeStr_6578.chatFlowViewer)
         {
            return;
         }
         var _loc5_:int = _SafeStr_6578.chatFlowViewer.viewBottom;
         if(_SafeStr_7697 != _loc5_)
         {
            if(_SafeStr_7697 < _loc5_)
            {
               var _loc4_:int = _loc5_ - _SafeStr_7697;
               for each(var _loc3_ in _SafeStr_6707)
               {
                  null.y += 0;
                  null.syncToVisualization(true);
               }
            }
            else
            {
               var _loc6_:int = _SafeStr_7697 - _loc5_;
               for each(_loc3_ in _SafeStr_6707)
               {
                  null.y -= 0;
                  null.syncToVisualization(true);
               }
            }
         }
         _SafeStr_7697 = _loc5_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_6257 = "_-vR"
 * @identifier _SafeStr_6578 = "_-w1v"
 * @identifier _SafeStr_6707 = "_-fz"
 * @identifier _SafeStr_7642 = "_-z1c"
 * @identifier _SafeStr_7697 = "_-81u"
 * @identifier _SafeStr_8169 = "_-82G"
 * @identifier _SafeStr_8293 = "_-A2X"
 * @identifier _SafeStr_8799 = "_-R1k"
 * @identifier _SafeStr_9178 = "_-E1E"
 * @identifier _SafeStr_10047 = "_-129"
 * @identifier _SafeStr_10816 = "_-22i"
 */
