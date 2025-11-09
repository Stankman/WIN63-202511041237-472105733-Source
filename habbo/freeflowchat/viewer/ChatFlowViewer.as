package com.sulake.habbo.freeflowchat.viewer
{
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.freeflowchat.HabboFreeFlowChat;
   import com.sulake.habbo.freeflowchat.viewer.simulation.ChatFlowStage;
   import com.sulake.habbo.freeflowchat.viewer.visualization.PooledChatBubble;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.geom.Point;
   
   public class ChatFlowViewer implements _SafeCls_47, _SafeCls_75
   {
      
      private const VIEW_BOTTOM_DEFAULT:int = 230;
      
      private var _SafeStr_6578:HabboFreeFlowChat;
      
      private var _SafeStr_6948:ChatFlowStage;
      
      private var _rootDisplayObject:DisplayObjectContainer;
      
      private var _SafeStr_9801:int;
      
      private var _SafeStr_9325:int = 0;
      
      private var _runTime:uint = 0;
      
      private var _SafeStr_10190:Number = 0.25;
      
      private var _SafeStr_6707:Vector.<PooledChatBubble> = new Vector.<PooledChatBubble>(0);
      
      private var _toRemove:Vector.<PooledChatBubble> = new Vector.<PooledChatBubble>(0);
      
      public function ChatFlowViewer(param1:HabboFreeFlowChat, param2:ChatFlowStage)
      {
         super();
         _rootDisplayObject = new Sprite();
         _SafeStr_6578 = param1;
         _SafeStr_6578.registerUpdateReceiver(this,1);
         _SafeStr_6948 = param2;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_6578)
         {
            _SafeStr_6578.removeUpdateReceiver(this);
            _SafeStr_6578 = null;
         }
         _SafeStr_6948 = null;
         _rootDisplayObject = null;
      }
      
      public function get disposed() : Boolean
      {
         return _rootDisplayObject == null && _SafeStr_6578 == null;
      }
      
      public function insertBubble(param1:PooledChatBubble, param2:Point) : void
      {
         param1.roomPanOffsetX = _SafeStr_9325;
         _SafeStr_6707.push(param1);
         _rootDisplayObject.addChild(param1);
         param1.warpTo(param2.x,param2.y);
         param1.repositionPointer();
         _SafeStr_9801 = param1.roomId;
      }
      
      public function update(param1:uint) : void
      {
         var _loc6_:int = 0;
         _runTime += param1;
         var _loc3_:Point = _SafeStr_6578.roomEngine.getRoomCanvasScreenOffset(_SafeStr_9801);
         if(_loc3_ != null)
         {
            if(_loc3_.x != _SafeStr_9325 && _SafeStr_6707.length > 0)
            {
               for each(var _loc2_ in _SafeStr_6707)
               {
                  _loc2_.roomPanOffsetX = _loc3_.x;
               }
            }
            _SafeStr_9325 = _loc3_.x;
         }
         for each(var _loc4_ in _SafeStr_6707)
         {
            _loc4_.update(param1);
            if(_loc4_.readyToRecycle)
            {
               _toRemove.push(_loc4_);
            }
         }
         if(_toRemove.length > 0)
         {
            for each(var _loc5_ in _toRemove)
            {
               _rootDisplayObject.removeChild(_loc5_);
               _loc6_ = int(_SafeStr_6707.indexOf(_loc5_));
               _SafeStr_6707.splice(_loc6_,1);
               _loc5_.unregister();
               _SafeStr_6578.chatBubbleFactory.recycle(_loc5_);
            }
            _toRemove = new Vector.<PooledChatBubble>(0);
         }
      }
      
      public function get rootDisplayObject() : DisplayObjectContainer
      {
         return _rootDisplayObject;
      }
      
      public function get viewBottom() : int
      {
         if(!_rootDisplayObject.stage)
         {
            return 230;
         }
         return _rootDisplayObject.stage.stageHeight * _SafeStr_10190;
      }
      
      public function resize(param1:int, param2:int) : void
      {
         if(_SafeStr_6948)
         {
            _SafeStr_6948.resize(param1,param2);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeStr_6578 = "_-w1v"
 * @identifier _SafeStr_6707 = "_-fz"
 * @identifier _SafeStr_6948 = "_-I2W"
 * @identifier _SafeStr_9325 = "_-oP"
 * @identifier _SafeStr_9801 = "_-i1p"
 * @identifier _SafeStr_10190 = "_-j0"
 */
