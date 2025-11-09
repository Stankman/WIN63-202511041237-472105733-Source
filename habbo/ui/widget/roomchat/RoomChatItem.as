package com.sulake.habbo.ui.widget.roomchat
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ILabelWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.ui.widget.events.RoomWidgetChatUpdateEvent;
   import com.sulake.habbo.utils.HabboWebTools;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.display.BitmapData;
   import flash.geom.Rectangle;
   import flash.text.TextFormat;
   
   public class RoomChatItem
   {
      
      public static const CHAT_ITEM_STACKING_HEIGHT:Number = 18;
      
      private static const MESSAGE_TEXT_MARGIN_LEFT:int = 6;
      
      private static const MESSAGE_TEXT_MARGIN_RIGHT:int = 6;
      
      private static const RESPECT_ICON_MARGIN_RIGHT:int = 35;
      
      private static const _SafeStr_10280:int = 26;
      
      private static const NAME:String = "name";
      
      private static const MESSAGE:String = "message";
      
      private static const POINTER:String = "pointer";
      
      private static const BACKGROUND:String = "background";
      
      private static const TOOLTIP_DRAG_FOR_HISTORY:String = "${chat.history.drag.tooltip}";
      
      private var _SafeStr_6541:RoomChatWidget;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _SafeStr_2157:_SafeCls_52;
      
      private var _window:IRegionWindow;
      
      private var _SafeStr_7240:_SafeCls_55;
      
      private var _SafeStr_2485:String;
      
      private var _SafeStr_9268:String;
      
      private var _aboveLevels:int = 0;
      
      private var _SafeStr_9845:int = -1;
      
      private var _SafeStr_7133:int;
      
      private var _SafeStr_7914:int;
      
      private var _SafeStr_3130:int;
      
      private var _senderName:String = new String();
      
      private var _SafeStr_2512:String = new String();
      
      private var _SafeStr_7220:Array;
      
      private var _SafeStr_7997:Array;
      
      private var _SafeStr_3021:int;
      
      private var _SafeStr_8817:Number;
      
      private var _SafeStr_6801:BitmapData;
      
      private var _senderColor:uint;
      
      private var _SafeStr_2585:int;
      
      private var _SafeStr_3373:int;
      
      private var _SafeStr_9569:int;
      
      private var _SafeStr_8472:int;
      
      private var _width:Number = 0;
      
      private var _SafeStr_8726:Boolean = false;
      
      private var _topOffset:Number = 0;
      
      private var _originalBackgroundYOffset:Number = 0;
      
      private var _SafeStr_2146:Number = 0;
      
      private var _SafeStr_2143:Number = 0;
      
      private var _SafeStr_8971:Boolean = false;
      
      public function RoomChatItem(param1:RoomChatWidget, param2:_SafeCls_4295, param3:_SafeCls_55, param4:String, param5:_SafeCls_52, param6:String)
      {
         super();
         _SafeStr_6541 = param1;
         _windowManager = param2;
         _SafeStr_7240 = param3;
         _SafeStr_2485 = param4;
         _SafeStr_2157 = param5;
         _SafeStr_9268 = param6;
      }
      
      public function dispose() : void
      {
         if(_window != null)
         {
            _window.dispose();
            _window = null;
            _SafeStr_6541 = null;
            _windowManager = null;
            _SafeStr_2157 = null;
            _SafeStr_6801 = null;
         }
      }
      
      public function define(param1:RoomWidgetChatUpdateEvent) : void
      {
         _SafeStr_7133 = param1.chatType;
         _SafeStr_7914 = param1.styleId;
         _SafeStr_3130 = param1.userId;
         _senderName = param1.userName;
         _SafeStr_8472 = param1.userCategory;
         _SafeStr_2512 = param1.text;
         _SafeStr_7220 = param1.links;
         _SafeStr_8817 = param1.userX;
         _SafeStr_6801 = param1.userImage;
         _senderColor = param1.userColor;
         _SafeStr_2585 = param1.roomId;
         _SafeStr_3373 = param1.userType;
         _SafeStr_9569 = param1.petType;
         renderView();
      }
      
      public function set message(param1:String) : void
      {
         _SafeStr_2512 = param1;
      }
      
      public function set senderName(param1:String) : void
      {
         _senderName = param1;
      }
      
      public function set senderImage(param1:BitmapData) : void
      {
         _SafeStr_6801 = param1;
      }
      
      public function set senderColor(param1:uint) : void
      {
         _senderColor = param1;
      }
      
      public function set chatType(param1:int) : void
      {
         _SafeStr_7133 = param1;
      }
      
      public function get view() : _SafeCls_5986
      {
         return _window;
      }
      
      public function get screenLevel() : int
      {
         return _SafeStr_9845;
      }
      
      public function get timeStamp() : int
      {
         return _SafeStr_3021;
      }
      
      public function get senderX() : Number
      {
         return _SafeStr_8817;
      }
      
      public function set senderX(param1:Number) : void
      {
         _SafeStr_8817 = param1;
      }
      
      public function get width() : Number
      {
         return _width;
      }
      
      public function get height() : Number
      {
         return 18;
      }
      
      public function get message() : String
      {
         return _SafeStr_2512;
      }
      
      public function get x() : Number
      {
         return _SafeStr_2146;
      }
      
      public function get y() : Number
      {
         return _SafeStr_2143;
      }
      
      public function get aboveLevels() : int
      {
         return _aboveLevels;
      }
      
      public function set aboveLevels(param1:int) : void
      {
         _aboveLevels = param1;
      }
      
      public function set screenLevel(param1:int) : void
      {
         _SafeStr_9845 = param1;
      }
      
      public function set timeStamp(param1:int) : void
      {
         _SafeStr_3021 = param1;
      }
      
      public function set x(param1:Number) : void
      {
         _SafeStr_2146 = param1;
         if(_window != null)
         {
            _window.x = param1;
         }
      }
      
      public function set y(param1:Number) : void
      {
         _SafeStr_2143 = param1;
         if(_window != null)
         {
            _window.y = param1 - _topOffset + _originalBackgroundYOffset;
         }
      }
      
      public function hidePointer() : void
      {
         var _loc1_:_SafeCls_5959 = null;
         if(_window)
         {
            _loc1_ = _window.findChildByName("pointer");
            if(_loc1_)
            {
               _loc1_.visible = false;
            }
         }
      }
      
      public function setPointerOffset(param1:Number) : void
      {
         if(!_window || Boolean(_window.disposed))
         {
            return;
         }
         var _loc3_:_SafeCls_6139 = _window.findChildByName("pointer") as _SafeCls_6139;
         var _loc2_:_SafeCls_6139 = _window.findChildByName("middle") as _SafeCls_6139;
         if(_loc2_ == null || _loc3_ == null)
         {
            return;
         }
         _loc3_.visible = true;
         param1 += _window.width / 2;
         param1 = Math.min(param1,_loc2_.rectangle.right - _loc3_.width);
         param1 = Math.max(param1,_loc2_.rectangle.left);
         _loc3_.x = param1;
      }
      
      public function checkOverlap(param1:Number, param2:Number, param3:Number, param4:Number, param5:Number) : Boolean
      {
         var _loc6_:Rectangle = new Rectangle(_SafeStr_2146,_SafeStr_2143,width,param1);
         var _loc7_:Rectangle = new Rectangle(param2,param3,param4,param5);
         return _loc6_.intersects(_loc7_);
      }
      
      public function hideView() : void
      {
         if(_window)
         {
            _window.dispose();
         }
         _window = null;
         _SafeStr_8726 = false;
      }
      
      private function get isNotify() : Boolean
      {
         return _SafeStr_7914 == 1;
      }
      
      public function renderView() : void
      {
         if(_SafeStr_8726)
         {
            return;
         }
         _SafeStr_8726 = true;
         if(_window)
         {
            return;
         }
         _window = RoomChatWidget.chatBubbleFactory.getBubbleWindow(_SafeStr_7914,_SafeStr_7133);
         if(!_window)
         {
            return;
         }
         _window.toolTipIsDynamic = true;
         var _loc9_:_SafeCls_6139 = _window.findChildByName("background") as _SafeCls_6139;
         var _loc13_:ILabelWindow = _window.findChildByName("name") as ILabelWindow;
         var _loc5_:ITextWindow = _window.findChildByName("message") as ITextWindow;
         var _loc3_:_SafeCls_6139 = _window.findChildByName("pointer") as _SafeCls_6139;
         var _loc1_:Number = Number(_window.height);
         var _loc19_:BitmapData = RoomChatWidget.chatBubbleFactory.getPointerBitmapData(_SafeStr_7914);
         _originalBackgroundYOffset = _loc9_.y;
         var _loc8_:int = _loc5_.x <= 26 ? 0 : _loc5_.x - 26;
         if(_SafeStr_6801 != null)
         {
            _topOffset = Math.max(0,(_SafeStr_6801.height - _loc9_.height) / 2);
            _loc1_ = Math.max(_loc1_,_SafeStr_6801.height);
            _loc1_ = Math.max(_loc1_,_loc9_.height);
         }
         _width = 0;
         _window.x = _SafeStr_2146;
         _window.y = _SafeStr_2143;
         _window.width = 0;
         _window.height = _loc1_;
         enableDragTooltip();
         addEventListeners(_window);
         if(_SafeStr_6801 && !isNotify)
         {
            var _loc15_:_SafeCls_6139 = _window.findChildByName("user_image") as _SafeCls_6139;
            if(_loc15_)
            {
               null.width = _SafeStr_6801.width;
               null.height = _SafeStr_6801.height;
               null.bitmap = _SafeStr_6801;
               null.disposesBitmap = false;
               var _loc14_:int = null.x - _SafeStr_6801.width / 2;
               var _loc12_:int = Math.max(0,(_loc9_.height - _SafeStr_6801.height) / 2);
               if(_SafeStr_3373 == 2)
               {
                  if(_SafeStr_9569 == 15)
                  {
                     if(_SafeStr_6801.height > _loc9_.height)
                     {
                        _loc12_ = (_SafeStr_6801.height - _loc9_.height) / 2;
                     }
                  }
               }
               null.x = 0;
               null.y += 0;
               _width += null.x + _SafeStr_6801.width;
            }
         }
         if(_loc13_ != null)
         {
            if(!isNotify)
            {
               _loc13_.text = _senderName + ": ";
               _loc13_.y += _topOffset;
               _loc13_.width = _loc13_.textWidth + 6;
            }
            else
            {
               _loc13_.text = "";
               _loc13_.width = 0;
            }
            _width += _loc13_.width;
         }
         if(_SafeStr_7133 == 3)
         {
            _loc5_.text = _SafeStr_2157.registerParameter("widgets.chatbubble.respect","username",_senderName);
            _width = 35;
         }
         else if(_SafeStr_7133 == 4)
         {
            _loc5_.text = _SafeStr_2157.registerParameter("widget.chatbubble.petrespect","petname",_senderName);
            _width = 35;
         }
         else if(_SafeStr_7133 == 6)
         {
            _loc5_.text = _SafeStr_2157.registerParameter("widget.chatbubble.pettreat","petname",_senderName);
            _width = 35;
         }
         else if(_SafeStr_7133 == 7)
         {
            _loc5_.text = message;
            _width = 35;
         }
         else if(_SafeStr_7133 == 8)
         {
            _loc5_.text = message;
            _width = 35;
         }
         else if(_SafeStr_7133 == 9)
         {
            _loc5_.text = message;
            _width = 35;
         }
         else if(_SafeStr_7133 == 5)
         {
            _loc5_.text = message;
            _width = 35;
         }
         else if(_SafeStr_7220 == null)
         {
            _loc5_.text = message;
         }
         else
         {
            _SafeStr_7997 = [];
            var _loc7_:int = -1;
            var _loc4_:int = 0;
            while(0 < _SafeStr_7220.length)
            {
               var _loc17_:String = _SafeStr_7220[0][1];
               var _loc18_:String = "{" + 0 + "}";
               var _loc2_:int = int(_SafeStr_2512.indexOf(null));
               _loc7_ = 0 + null.length;
               _SafeStr_7997.push([0,0]);
               _SafeStr_2512 = _SafeStr_2512.replace(null,null);
               _loc4_++;
            }
            _loc5_.text = message;
            _loc5_.immediateClickMode = true;
            _loc5_.setParamFlag(16,false);
            _loc5_.setParamFlag(1073741824,true);
            var _loc20_:TextFormat = _loc5_.getTextFormat();
            switch(_SafeStr_7914 - 2)
            {
               case 0:
                  null.color = 14540253;
                  break;
               default:
                  null.color = 2710438;
            }
            null.underline = true;
            _loc4_ = 0;
            while(0 < _SafeStr_7997.length)
            {
               var _loc10_:Array = _SafeStr_7997[0];
               try
               {
                  _loc5_.setTextFormat(null,null[0],null[1]);
               }
               catch(e:RangeError)
               {
                  _SafeCls_48.log("Chat message links were malformed. Could not set TextFormat");
               }
               _loc4_++;
            }
         }
         if(_loc5_.visible)
         {
            _loc5_.x = _width + _loc8_;
            if(_loc13_ != null)
            {
               _loc5_.x = _loc13_.x + _loc13_.width;
               if(_loc13_.width > 6)
               {
                  _loc5_.x -= 6 - 1;
               }
            }
            _loc5_.y += _topOffset;
            var _loc16_:int = _loc5_.textWidth;
            _loc5_.width = 0 + 6;
            _width += _loc5_.width;
         }
         if(_loc3_ != null && Boolean(_loc3_.visible))
         {
            _loc3_.bitmap = _loc19_;
            _loc3_.disposesBitmap = false;
            _loc3_.x = _width / 2;
            _loc3_.y += _topOffset;
         }
         var _loc6_:int = int(_loc5_.width);
         if(_loc13_)
         {
            _loc6_ += _loc13_.width;
         }
         var _loc11_:BitmapData = RoomChatWidget.chatBubbleFactory.buildBubbleImage(_SafeStr_7914,_SafeStr_7133,_loc6_,_loc9_.height,_senderColor);
         _window.width = _loc11_.width;
         _window.y -= _topOffset;
         _window.y += _originalBackgroundYOffset;
         _width = _window.width;
         _loc9_.bitmap = _loc11_;
         _loc9_.y = _topOffset;
      }
      
      public function enableDragTooltip() : void
      {
         _SafeStr_8971 = true;
         refreshTooltip();
      }
      
      public function disableDragTooltip() : void
      {
         _SafeStr_8971 = false;
         refreshTooltip();
      }
      
      private function refreshTooltip() : void
      {
         if(_window == null)
         {
            return;
         }
         _window.toolTipCaption = "";
         if(_SafeStr_6541.isGameSession)
         {
            return;
         }
         if(_SafeStr_8971)
         {
            _window.toolTipCaption = "${chat.history.drag.tooltip}";
         }
         _window.toolTipDelay = 500;
      }
      
      private function addEventListeners(param1:_SafeCls_5986) : void
      {
         param1.setParamFlag(1,true);
         param1.addEventListener("WME_CLICK",onBubbleMouseClick);
         param1.addEventListener("WME_DOWN",onBubbleMouseDown);
         param1.addEventListener("WME_OVER",onBubbleMouseOver);
         param1.addEventListener("WME_OUT",onBubbleMouseOut);
         param1.addEventListener("WME_UP",onBubbleMouseUp);
      }
      
      private function testMessageLinkMouseClick(param1:int, param2:int) : Boolean
      {
         var _loc3_:int = 0;
         var _loc4_:ITextWindow = _window.getChildByName("message") as ITextWindow;
         var _loc5_:int = _loc4_.getCharIndexAtPoint(param1 - _loc4_.x,param2 - _loc4_.y);
         if(_loc5_ > -1)
         {
            _loc3_ = 0;
            while(_loc3_ < _SafeStr_7997.length)
            {
               if(_loc5_ >= _SafeStr_7997[_loc3_][0] && _loc5_ <= _SafeStr_7997[_loc3_][1])
               {
                  if(_SafeStr_7220[_loc3_][2] == 0)
                  {
                     HabboWebTools.openExternalLinkWarning(_SafeStr_7220[_loc3_][0]);
                  }
                  else if(_SafeStr_7220[_loc3_][2] == 1)
                  {
                     HabboWebTools.openWebPage(_SafeStr_9268 + _SafeStr_7220[_loc3_][0],"habboMain");
                  }
                  else
                  {
                     HabboWebTools.openWebPage(_SafeStr_9268 + _SafeStr_7220[_loc3_][0]);
                  }
                  return true;
               }
               _loc3_++;
            }
         }
         return false;
      }
      
      private function onBubbleMouseClick(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_7220 && _SafeStr_7220.length > 0)
         {
            if(testMessageLinkMouseClick(param1.localX,param1.localY))
            {
               return;
            }
         }
         _SafeStr_6541.onItemMouseClick(_SafeStr_3130,_senderName,_SafeStr_8472,_SafeStr_2585,param1);
      }
      
      private function onBubbleMouseDown(param1:WindowMouseEvent) : void
      {
         _SafeStr_6541.onItemMouseDown(_SafeStr_3130,_SafeStr_8472,_SafeStr_2585,param1);
      }
      
      private function onBubbleMouseOver(param1:WindowMouseEvent) : void
      {
         _SafeStr_6541.onItemMouseOver(_SafeStr_3130,_SafeStr_8472,_SafeStr_2585,param1);
      }
      
      private function onBubbleMouseOut(param1:WindowMouseEvent) : void
      {
         _SafeStr_6541.onItemMouseOut(_SafeStr_3130,_SafeStr_8472,_SafeStr_2585,param1);
      }
      
      private function onBubbleMouseUp(param1:WindowMouseEvent) : void
      {
         _SafeStr_6541.mouseUp();
      }
      
      public function get chatStyle() : int
      {
         return _SafeStr_7914;
      }
      
      public function get originalBackgroundYOffset() : Number
      {
         return _originalBackgroundYOffset;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_2143 = "_-35"
 * @identifier _SafeStr_2146 = "_-B2y"
 * @identifier _SafeStr_2157 = "_-01s"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_2512 = "_-zR"
 * @identifier _SafeStr_2585 = "_-s1W"
 * @identifier _SafeStr_3021 = "_-LP"
 * @identifier _SafeStr_3130 = "_-v6"
 * @identifier _SafeStr_3373 = "_-D1G"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_6801 = "_-xI"
 * @identifier _SafeStr_7133 = "_-M2t"
 * @identifier _SafeStr_7220 = "_-iR"
 * @identifier _SafeStr_7240 = "_-825"
 * @identifier _SafeStr_7914 = "_-wy"
 * @identifier _SafeStr_7997 = "_-N1z"
 * @identifier _SafeStr_8472 = "_-j1J"
 * @identifier _SafeStr_8726 = "_-7Y"
 * @identifier _SafeStr_8817 = "_-A2j"
 * @identifier _SafeStr_8971 = "_-Z1J"
 * @identifier _SafeStr_9268 = "_-V1K"
 * @identifier _SafeStr_9569 = "_-A1Y"
 * @identifier _SafeStr_9845 = "_-g1z"
 * @identifier _SafeStr_10280 = "_-k1K"
 */
