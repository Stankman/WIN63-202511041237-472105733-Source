package com.sulake.habbo.freeflowchat.history
{
   import _SafePkg_174._SafeCls_1994;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.freeflowchat.HabboFreeFlowChat;
   import com.sulake.habbo.freeflowchat.data.ChatItem;
   import com.sulake.habbo.freeflowchat.history.visualization.entry._SafeCls_6160;
   
   public class ChatHistoryBuffer implements _SafeCls_47
   {
      
      private const MAX_CHAT_ITEMS:int = 1000;
      
      private var _SafeStr_6578:HabboFreeFlowChat;
      
      private var _SafeStr_2203:Vector.<_SafeCls_6160> = new Vector.<_SafeCls_6160>(0);
      
      public function ChatHistoryBuffer(param1:HabboFreeFlowChat)
      {
         super();
         _SafeStr_6578 = param1;
      }
      
      public function dispose() : void
      {
         _SafeStr_2203 = null;
         _SafeStr_6578 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_6578 == null;
      }
      
      public function insertChat(param1:ChatItem) : void
      {
         var _loc2_:_SafeCls_6160 = null;
         try
         {
            _loc2_ = _SafeStr_6578.chatBubbleFactory.getHistoryLineEntry(param1);
         }
         catch(e:Error)
         {
            if(e.errorID == 2015)
            {
               return;
            }
            throw e;
         }
         _SafeStr_2203.push(_loc2_);
         checkBufferOverflowAndSpliceTop(_loc2_);
         if(_SafeStr_6578.chatHistoryScrollView.isActive)
         {
            _SafeStr_6578.chatHistoryScrollView.addHistoryEntry(_SafeStr_2203[_SafeStr_2203.length - 1]);
         }
      }
      
      public function insertRoomChange(param1:_SafeCls_1994) : void
      {
         var _loc2_:_SafeCls_6160 = _SafeStr_6578.chatBubbleFactory.getHistoryRoomChangeEntry(param1);
         _SafeStr_2203.push(_loc2_);
         checkBufferOverflowAndSpliceTop(_loc2_);
      }
      
      private function checkBufferOverflowAndSpliceTop(param1:_SafeCls_6160) : void
      {
         if(_SafeStr_2203.length > 1000)
         {
            _SafeStr_6578.chatHistoryScrollView.scrollUpAndSpliceTopItem(param1.bitmap.height - param1.overlap.y - 8);
            _SafeStr_2203.splice(0,1);
         }
      }
      
      public function get entries() : Vector.<_SafeCls_6160>
      {
         return _SafeStr_2203;
      }
      
      public function get totalHeight() : int
      {
         var _loc2_:int = 0;
         for each(var _loc1_ in _SafeStr_2203)
         {
            _loc2_ += _loc1_.bitmap.height - _loc1_.overlap.y - 8;
         }
         return _loc2_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_1994 = "_-I17"
 * @identifier _SafeCls_6160 = "_-JP"
 * @identifier _SafePkg_174 = "_-y1E"
 * @identifier _SafeStr_2203 = "_-Rm"
 * @identifier _SafeStr_6578 = "_-w1v"
 */
