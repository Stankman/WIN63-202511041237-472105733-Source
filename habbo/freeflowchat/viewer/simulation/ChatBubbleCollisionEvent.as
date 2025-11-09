package com.sulake.habbo.freeflowchat.viewer.simulation
{
   public class ChatBubbleCollisionEvent
   {
      
      private var _SafeStr_7032:ChatBubbleSimulationEntity;
      
      private var _SafeStr_6994:ChatBubbleSimulationEntity;
      
      public function ChatBubbleCollisionEvent(param1:ChatBubbleSimulationEntity, param2:ChatBubbleSimulationEntity)
      {
         super();
         _SafeStr_7032 = param1;
         _SafeStr_6994 = param2;
      }
      
      public function get first() : ChatBubbleSimulationEntity
      {
         return _SafeStr_7032;
      }
      
      public function get second() : ChatBubbleSimulationEntity
      {
         return _SafeStr_6994;
      }
      
      public function get top() : ChatBubbleSimulationEntity
      {
         return _SafeStr_7032.y < _SafeStr_6994.y ? _SafeStr_7032 : _SafeStr_6994;
      }
      
      public function get bottom() : ChatBubbleSimulationEntity
      {
         return _SafeStr_7032.y >= _SafeStr_6994.y ? _SafeStr_7032 : _SafeStr_6994;
      }
      
      public function get left() : ChatBubbleSimulationEntity
      {
         return _SafeStr_7032.x < _SafeStr_6994.x ? _SafeStr_7032 : _SafeStr_6994;
      }
      
      public function get right() : ChatBubbleSimulationEntity
      {
         return _SafeStr_7032.x >= _SafeStr_6994.x ? _SafeStr_7032 : _SafeStr_6994;
      }
      
      public function get areSameY() : Boolean
      {
         return int(_SafeStr_7032.y) == int(_SafeStr_6994.y);
      }
      
      public function get older() : ChatBubbleSimulationEntity
      {
         return _SafeStr_7032.timeStamp < _SafeStr_6994.timeStamp ? _SafeStr_7032 : _SafeStr_6994;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6994 = "_-x1a"
 * @identifier _SafeStr_7032 = "_-jc"
 */
