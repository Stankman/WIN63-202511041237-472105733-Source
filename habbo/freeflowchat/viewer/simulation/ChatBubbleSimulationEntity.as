package com.sulake.habbo.freeflowchat.viewer.simulation
{
   import com.sulake.habbo.freeflowchat.viewer.visualization.PooledChatBubble;
   import flash.geom.Rectangle;
   
   public class ChatBubbleSimulationEntity
   {
      
      public static const VISUALIZATION_OVERLAP_VERTICAL:int = 10;
      
      protected const MOVE_NEGATIVE_FEEDBACK:Number = 0.1;
      
      protected var _visualization:PooledChatBubble;
      
      protected var _SafeStr_2146:Number;
      
      protected var _SafeStr_2143:Number;
      
      protected var _SafeStr_6575:Rectangle = new Rectangle();
      
      protected var _SafeStr_6599:Rectangle = null;
      
      protected var _SafeStr_8382:Number;
      
      protected var _SafeStr_8519:Number;
      
      private const _SafeStr_10423:int = 2500;
      
      private var _SafeStr_7775:Vector.<ChatBubbleSimulationEntity> = new Vector.<ChatBubbleSimulationEntity>(0);
      
      private var _SafeStr_9593:Boolean = false;
      
      public function ChatBubbleSimulationEntity(param1:PooledChatBubble, param2:Boolean = false)
      {
         super();
         _visualization = param1;
         var _loc3_:Rectangle = param1.overlap;
         _SafeStr_2146 = param1.x + (_loc3_ ? _loc3_.x : 0);
         _SafeStr_2143 = param1.y + (_loc3_ ? _loc3_.y : 0);
         _SafeStr_6575.x = _SafeStr_2146;
         _SafeStr_6575.y = _SafeStr_2143;
         _SafeStr_6575.width = _visualization.width - (_loc3_ ? _loc3_.x + _loc3_.width : 0);
         _SafeStr_6575.height = _visualization.displayedHeight - 10 - (_loc3_ ? _loc3_.y + _loc3_.height : 0);
         if(_visualization.minHeight != -1)
         {
            _SafeStr_6575.height = _visualization.minHeight;
         }
         if(param2)
         {
            _SafeStr_6599 = new Rectangle();
            _SafeStr_6599.width = _SafeStr_6575.width + 2 * 2500;
            _SafeStr_6599.height = _visualization.minHeight != -1 ? _visualization.minHeight : _SafeStr_6575.height / 2;
            _SafeStr_6599.x = _SafeStr_6575.x - 2500;
            _SafeStr_6599.y = _SafeStr_6575.y;
         }
      }
      
      public function dispose() : void
      {
         if(_visualization)
         {
            _visualization.readyToRecycle = true;
         }
         _visualization = null;
         _SafeStr_6575 = null;
         _SafeStr_7775 = null;
         _SafeStr_6599 = null;
      }
      
      public function get y() : Number
      {
         return _SafeStr_2143;
      }
      
      public function set y(param1:Number) : void
      {
         _SafeStr_2143 = param1;
         _SafeStr_6575.y = _SafeStr_2143;
         if(_SafeStr_6599)
         {
            _SafeStr_6599.y = _SafeStr_6575.y;
         }
      }
      
      public function get x() : Number
      {
         return _SafeStr_2146;
      }
      
      public function set x(param1:Number) : void
      {
         _SafeStr_2146 += (param1 - _SafeStr_2146) * (1 - 0.1);
         _SafeStr_6575.x = _SafeStr_2146;
         if(_SafeStr_6599)
         {
            _SafeStr_6599.x = _SafeStr_6575.x - 2500;
         }
      }
      
      public function get visualRect() : Rectangle
      {
         return _SafeStr_6575;
      }
      
      public function get wideRect() : Rectangle
      {
         return _SafeStr_6599 ? _SafeStr_6599 : _SafeStr_6575;
      }
      
      public function get hasWideRect() : Boolean
      {
         return _SafeStr_6599 != null;
      }
      
      public function get centerX() : Number
      {
         return _SafeStr_2146 + _SafeStr_6575.width / 2;
      }
      
      public function initializePosition(param1:Number, param2:Number) : void
      {
         var _loc3_:Rectangle = _visualization.overlap;
         _SafeStr_2146 = param1 + (_loc3_ ? _loc3_.x : 0);
         _SafeStr_2143 = param2 + (_loc3_ ? _loc3_.y : 0);
         _SafeStr_6575.x = _SafeStr_2146;
         _SafeStr_6575.y = _SafeStr_2143;
         if(_SafeStr_6599)
         {
            _SafeStr_6599.x = _SafeStr_6575.x - 2500;
            _SafeStr_6599.y = _SafeStr_6575.y;
         }
      }
      
      public function addHorizontalImpulse(param1:Number) : void
      {
         _SafeStr_8382 += param1;
      }
      
      public function addCollisionHandled(param1:ChatBubbleSimulationEntity) : void
      {
         _SafeStr_7775.push(param1);
      }
      
      public function hasCollidedWith(param1:ChatBubbleSimulationEntity) : Boolean
      {
         return _SafeStr_7775.indexOf(param1) != -1;
      }
      
      public function addVerticalImpulse(param1:Number) : void
      {
         _SafeStr_8519 += param1;
      }
      
      public function applyImpulseForces(param1:int) : void
      {
         x += _SafeStr_8382;
         y += Math.max(_SafeStr_8519,-param1);
      }
      
      public function resetSimulationStep() : void
      {
         _SafeStr_8382 = 0;
         _SafeStr_8519 = 0;
         _SafeStr_7775 = new Vector.<ChatBubbleSimulationEntity>(0);
      }
      
      public function syncToVisualization(param1:Boolean = false) : void
      {
         var _loc2_:Rectangle = _visualization.overlap;
         if(!param1)
         {
            _visualization.moveTo(int(_SafeStr_2146 - (_loc2_ ? _loc2_.x : 0)),int(_SafeStr_2143 - (_loc2_ ? _loc2_.y : 0)));
         }
         else
         {
            _visualization.warpTo(int(_SafeStr_2146 - (_loc2_ ? _loc2_.x : 0)),int(_SafeStr_2143 - (_loc2_ ? _loc2_.y : 0)));
         }
      }
      
      public function set fullHeightCollision(param1:Boolean) : void
      {
         if(_SafeStr_6599)
         {
            _SafeStr_6599.height = param1 ? _SafeStr_6575.height : _SafeStr_6575.height / 2;
         }
      }
      
      public function get visualizationHasHitMargin() : Boolean
      {
         return _visualization.hasHitDesktopMargin;
      }
      
      public function set readyToRecycle(param1:Boolean) : void
      {
         _visualization.readyToRecycle = param1;
      }
      
      public function get readyToRecycle() : Boolean
      {
         return _visualization.readyToRecycle;
      }
      
      public function get timeStamp() : uint
      {
         return _visualization.timeStamp;
      }
      
      public function get isSpacer() : Boolean
      {
         return _SafeStr_9593;
      }
      
      public function set isSpacer(param1:Boolean) : void
      {
         _SafeStr_9593 = param1;
      }
      
      public function intersectsWith(param1:ChatBubbleSimulationEntity) : Boolean
      {
         if(_SafeStr_6599)
         {
            return _SafeStr_6575.intersects(param1._SafeStr_6575) || _SafeStr_6599.intersects(param1.wideRect);
         }
         if(param1._SafeStr_6599)
         {
            return _SafeStr_6575.intersects(param1._SafeStr_6575) || _SafeStr_6575.intersects(param1._SafeStr_6599);
         }
         return _SafeStr_6575.intersects(param1._SafeStr_6575);
      }
      
      public function visualIntertersectsWith(param1:ChatBubbleSimulationEntity) : Boolean
      {
         return _SafeStr_6575.intersects(param1._SafeStr_6575);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2143 = "_-35"
 * @identifier _SafeStr_2146 = "_-B2y"
 * @identifier _SafeStr_6575 = "_-Gw"
 * @identifier _SafeStr_6599 = "_-yk"
 * @identifier _SafeStr_7775 = "_-RB"
 * @identifier _SafeStr_8382 = "_-jI"
 * @identifier _SafeStr_8519 = "_-34"
 * @identifier _SafeStr_9593 = "_-61V"
 * @identifier _SafeStr_10423 = "_-e1x"
 */
