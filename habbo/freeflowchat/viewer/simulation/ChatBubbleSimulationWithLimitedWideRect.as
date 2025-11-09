package com.sulake.habbo.freeflowchat.viewer.simulation
{
   import com.sulake.habbo.freeflowchat.viewer.visualization.PooledChatBubble;
   import flash.geom.Rectangle;
   
   public class ChatBubbleSimulationWithLimitedWideRect extends ChatBubbleSimulationEntity
   {
      
      public static const WIDERECT_WIDTH:int = 240;
      
      private var _wideRectOffset:Number;
      
      public function ChatBubbleSimulationWithLimitedWideRect(param1:PooledChatBubble)
      {
         super(param1,false);
         _SafeStr_6599 = new Rectangle();
         _SafeStr_6599.width = 240;
         _SafeStr_6599.height = _SafeStr_6575.height / 2;
         _wideRectOffset = -(240 - _SafeStr_6575.width) / 2;
         _SafeStr_6599.x = _SafeStr_6575.x + _wideRectOffset;
         _SafeStr_6599.y = _SafeStr_6575.y;
      }
      
      override public function set x(param1:Number) : void
      {
         _SafeStr_2146 += (param1 - _SafeStr_2146) * (1 - 0.1);
         _SafeStr_6575.x = _SafeStr_2146;
         if(_SafeStr_6599)
         {
            _SafeStr_6599.x = _SafeStr_6575.x + _wideRectOffset;
         }
      }
      
      override public function initializePosition(param1:Number, param2:Number) : void
      {
         var _loc3_:Rectangle = _visualization.overlap;
         _SafeStr_2146 = param1 + (_loc3_ ? _loc3_.x : 0);
         _SafeStr_2143 = param2 + (_loc3_ ? _loc3_.y : 0);
         _SafeStr_6575.x = _SafeStr_2146;
         _SafeStr_6575.y = _SafeStr_2143;
         if(_SafeStr_6599)
         {
            _SafeStr_6599.x = _SafeStr_6575.x + _wideRectOffset;
            _SafeStr_6599.y = _SafeStr_6575.y;
         }
      }
      
      public function get wideRectOffset() : Number
      {
         return _wideRectOffset;
      }
      
      public function set wideRectOffset(param1:Number) : void
      {
         _wideRectOffset = param1;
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
 */
