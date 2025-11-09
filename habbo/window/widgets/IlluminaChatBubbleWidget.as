package com.sulake.habbo.window.widgets
{
   import _SafePkg_166._SafeCls_450;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ILabelWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.iterators.EmptyIterator;
   import com.sulake.core.window.utils.IIterator;
   import com.sulake.core.window.utils.PropertyStruct;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   
   public class IlluminaChatBubbleWidget implements IIlluminaChatBubbleWidget
   {
      
      public static const TYPE:String = "illumina_chat_bubble";
      
      private static const _SafeStr_10446:String = "illumina_chat_bubble:flipped";
      
      private static const USER_NAME_KEY:String = "illumina_chat_bubble:user_name";
      
      private static const FIGURE_KEY:String = "illumina_chat_bubble:figure";
      
      private static const MESSAGE_KEY:String = "illumina_chat_bubble:message";
      
      private static var RESIZING_OFFSETS:int = 10;
      
      private static const FLIPPED_DEFAULT:PropertyStruct = new PropertyStruct("illumina_chat_bubble:flipped",false,"Boolean");
      
      private static const USER_NAME_DEFAULT:PropertyStruct = new PropertyStruct("illumina_chat_bubble:user_name","","String");
      
      private static const FIGURE_DEFAULT:PropertyStruct = new PropertyStruct("illumina_chat_bubble:figure","","String");
      
      private static const MESSAGE_DEFAULT:PropertyStruct = new PropertyStruct("illumina_chat_bubble:message","","String");
      
      private var _SafeStr_9164:ITextWindow;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_6691:_SafeCls_6062;
      
      private var _windowManager:HabboWindowManagerComponent;
      
      private var _SafeStr_2622:_SafeCls_5986;
      
      private var _SafeStr_8222:Boolean = Boolean(FLIPPED_DEFAULT.value);
      
      private var _userName:ILabelWindow;
      
      private var _SafeStr_7663:_SafeCls_5959;
      
      private var _avatarWidget:_SafeCls_6167;
      
      private var _SafeStr_7463:_SafeCls_5959;
      
      private var _postTime:_SafeCls_6243;
      
      private var _offline:IRegionWindow;
      
      private var _arrowPoint:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_8151:Boolean;
      
      private var _SafeStr_6966:IItemListWindow;
      
      private var _SafeStr_10091:IItemListWindow;
      
      private var _SafeStr_7984:Array = [];
      
      private var _SafeStr_10035:int = 0;
      
      public function IlluminaChatBubbleWidget(param1:_SafeCls_6062, param2:HabboWindowManagerComponent)
      {
         super();
         _SafeStr_6691 = param1;
         _windowManager = param2;
         _SafeStr_2622 = _windowManager.buildFromXML(_windowManager.assets.getAssetByName("illumina_chat_bubble_xml").content as XML) as _SafeCls_5986;
         _SafeStr_6966 = _SafeStr_2622.findChildByName("message_container") as IItemListWindow;
         _SafeStr_9164 = _SafeStr_6966.getListItemByName("message_template") as ITextWindow;
         _SafeStr_6966.removeListItem(_SafeStr_9164);
         _SafeStr_10091 = _SafeStr_2622.findChildByName("spaced_message_container") as IItemListWindow;
         _userName = _SafeStr_2622.findChildByName("user_name") as ILabelWindow;
         var _loc3_:_SafeCls_6062 = _SafeStr_2622.findChildByName("user_avatar") as _SafeCls_6062;
         _SafeStr_7663 = _loc3_.parent;
         _avatarWidget = _loc3_.widget as _SafeCls_6167;
         _SafeStr_7463 = _SafeStr_2622.findChildByName("bubble_wrapper");
         _postTime = _SafeCls_6062(_SafeStr_2622.findChildByName("post_time")).widget as _SafeCls_6243;
         _offline = _SafeStr_2622.findChildByName("offline_placeholder") as IRegionWindow;
         _offline.height = 0;
         _arrowPoint = _SafeStr_2622.findChildByName("arrow_point") as IStaticBitmapWrapperWindow;
         _SafeStr_2622.findChildByName("message_region").setParamFlag(1,false);
         _SafeStr_2622.procedure = rootProcedure;
         userName = String(USER_NAME_DEFAULT.value);
         figure = String(FIGURE_DEFAULT.value);
         setMessages(getMessagesFromProperty(String(MESSAGE_DEFAULT.value)));
         _SafeStr_6691.rootWindow = _SafeStr_2622;
         _SafeStr_6691.setParamFlag(147456);
         _SafeStr_2622.width = _SafeStr_6691.width;
      }
      
      public static function getMessagesFromProperty(param1:String) : Array
      {
         var _loc2_:Array = param1.split("\t");
         if(_loc2_.length == 1 && _loc2_[0] == "")
         {
            return [];
         }
         return _loc2_;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_SafeStr_2622 != null)
            {
               _SafeStr_2622.dispose();
               _SafeStr_2622 = null;
            }
            if(_SafeStr_6691 != null)
            {
               _SafeStr_6691.rootWindow = null;
               _SafeStr_6691 = null;
            }
            _windowManager = null;
            _disposed = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get iterator() : IIterator
      {
         return EmptyIterator.INSTANCE;
      }
      
      public function get properties() : Array
      {
         var _loc1_:Array = [];
         if(_disposed)
         {
            return _loc1_;
         }
         _loc1_.push(FLIPPED_DEFAULT.withValue(flipped));
         _loc1_.push(USER_NAME_DEFAULT.withValue(userName));
         _loc1_.push(FIGURE_DEFAULT.withValue(figure));
         _loc1_.push(MESSAGE_DEFAULT.withValue(getMessages().join("\t")));
         return _loc1_;
      }
      
      public function set properties(param1:Array) : void
      {
         if(_disposed)
         {
            return;
         }
         for each(var _loc2_ in param1)
         {
            switch(_loc2_.key)
            {
               case "illumina_chat_bubble:flipped":
                  flipped = Boolean(_loc2_.value);
                  break;
               case "illumina_chat_bubble:user_name":
                  userName = String(_loc2_.value);
                  break;
               case "illumina_chat_bubble:figure":
                  figure = String(_loc2_.value);
                  break;
               case "illumina_chat_bubble:message":
                  setMessages(getMessagesFromProperty(String(_loc2_.value)));
            }
         }
      }
      
      public function get flipped() : Boolean
      {
         return _SafeStr_8222;
      }
      
      public function set flipped(param1:Boolean) : void
      {
         _SafeStr_8222 = param1;
         refresh();
      }
      
      public function get userName() : String
      {
         return _userName.caption.slice(0,-1);
      }
      
      public function set userName(param1:String) : void
      {
         _userName.caption = param1 + ":";
      }
      
      public function get userId() : int
      {
         return _avatarWidget.userId;
      }
      
      public function set userId(param1:int) : void
      {
         _avatarWidget.userId = param1;
      }
      
      public function get figure() : String
      {
         return _avatarWidget.figure;
      }
      
      public function set figure(param1:String) : void
      {
         _avatarWidget.figure = param1;
      }
      
      public function get timeStamp() : Number
      {
         return _postTime.timeStamp;
      }
      
      public function set timeStamp(param1:Number) : void
      {
         _postTime.timeStamp = param1;
      }
      
      public function set friendOnlineStatus(param1:Boolean) : void
      {
         _offline.height = !param1 ? 16 : 0;
      }
      
      public function refresh() : void
      {
         if(_SafeStr_8151)
         {
            return;
         }
         _SafeStr_8151 = true;
         _SafeStr_2622.limits.minWidth = _SafeStr_2622.width;
         _SafeStr_2622.limits.maxWidth = _SafeStr_2622.width;
         _SafeStr_2622.height = _SafeStr_7463.bottom;
         _SafeStr_7463.width = _SafeStr_2622.width - _SafeStr_7663.width;
         var _loc2_:int = _SafeStr_7463.width / RESIZING_OFFSETS;
         if(_loc2_ != _SafeStr_10035)
         {
            var _loc1_:int = 0;
            while(0 < _SafeStr_6966.numListItems)
            {
               var _loc3_:ITextWindow = _SafeStr_6966.getListItemAt(0) as ITextWindow;
               null.width = _SafeStr_7463.width - 5;
               _loc1_ = 0 + 1;
            }
            _SafeStr_10035 = _loc2_;
         }
         _SafeStr_6966.width = _SafeStr_7463.width;
         _SafeStr_10091.width = _SafeStr_7463.width;
         _avatarWidget.direction = _SafeStr_8222 ? 4 : 2;
         if(_SafeStr_8222)
         {
            _SafeStr_7663.x = _SafeStr_2622.width - _SafeStr_7663.width;
            _arrowPoint.zoomX = 1;
            _arrowPoint.x = _SafeStr_7663.x;
            _SafeStr_7463.x = 0;
         }
         else
         {
            _SafeStr_7663.x = 0;
            _arrowPoint.zoomX = -1;
            _arrowPoint.x = _SafeStr_7663.right - _arrowPoint.width;
            _SafeStr_7463.x = _SafeStr_7663.right;
         }
         _SafeStr_2622.limits.setEmpty();
         _arrowPoint.invalidate();
         _SafeStr_8151 = false;
      }
      
      private function rootProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         switch(param1.type)
         {
            case "WE_RESIZED":
               refresh();
               break;
            case "WE_CHILD_RESIZED":
               refresh();
               break;
            case "WME_CLICK":
               if(userId > 0 && param2.name == "user_name_region")
               {
                  _windowManager.communication.connection.send(new _SafeCls_450(userId));
               }
         }
      }
      
      public function get numMessages() : int
      {
         return _SafeStr_6966.numListItems;
      }
      
      public function getMessage(param1:int) : String
      {
         return _SafeStr_6966.getListItemAt(param1).caption;
      }
      
      public function setMessage(param1:int, param2:String) : void
      {
         while(param1 >= numMessages)
         {
            _SafeStr_6966.addListItem(createMessage());
            _SafeStr_7984.push(0);
         }
         _SafeStr_6966.getListItemAt(param1).caption = param2;
      }
      
      public function appendMessage(param1:String, param2:Boolean = false, param3:int = 0) : void
      {
         var _loc4_:int = 0;
         if(param2)
         {
            _loc4_ = 0;
            _SafeStr_6966.addListItemAt(createMessage(),0);
            _SafeStr_7984.splice(_loc4_,0,0);
         }
         else
         {
            _loc4_ = numMessages;
         }
         setMessage(_loc4_,param1);
         setAwaitingConfirmationId(_loc4_,param3);
      }
      
      private function setMessages(param1:Array) : void
      {
         _SafeStr_6966.removeListItems();
         _SafeStr_7984.length = 0;
         for each(var _loc2_ in param1)
         {
            appendMessage(_loc2_);
         }
      }
      
      public function getMessages() : Array
      {
         var _loc2_:int = 0;
         var _loc1_:Array = [];
         _loc2_ = 0;
         while(_loc2_ < numMessages)
         {
            _loc1_.push(getMessage(_loc2_));
            _loc2_ += 1;
         }
         return _loc1_;
      }
      
      public function setAwaitingConfirmationId(param1:int, param2:int) : void
      {
         var _loc3_:ITextWindow = _SafeStr_6966.getListItemAt(param1) as ITextWindow;
         _loc3_.textColor = param2 > 0 ? 9079434 : 0;
         _SafeStr_7984[param1] = param2;
      }
      
      public function clearAwaitingConfirmationId(param1:int) : void
      {
         var _loc2_:ITextWindow = _SafeStr_6966.getListItemAt(param1) as ITextWindow;
         _loc2_.textColor = 0;
         _SafeStr_7984[param1] = 0;
      }
      
      public function getAwaitingConfirmationId(param1:int) : int
      {
         return _SafeStr_7984[param1];
      }
      
      private function createMessage() : ITextWindow
      {
         return _SafeStr_9164.clone() as ITextWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_450 = "_-PF"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6167 = "_-AY"
 * @identifier _SafeCls_6243 = "_-D2r"
 * @identifier _SafePkg_166 = "_-71J"
 * @identifier _SafeStr_2622 = "_-w1N"
 * @identifier _SafeStr_6691 = "_-f10"
 * @identifier _SafeStr_6966 = "_-E2A"
 * @identifier _SafeStr_7463 = "_-X19"
 * @identifier _SafeStr_7663 = "_-02b"
 * @identifier _SafeStr_7984 = "_-d1D"
 * @identifier _SafeStr_8151 = "_-a1h"
 * @identifier _SafeStr_8222 = "_-cy"
 * @identifier _SafeStr_9164 = "_-Q1o"
 * @identifier _SafeStr_10035 = "_-e4"
 * @identifier _SafeStr_10091 = "_-dA"
 * @identifier _SafeStr_10446 = "_-O1v"
 */
