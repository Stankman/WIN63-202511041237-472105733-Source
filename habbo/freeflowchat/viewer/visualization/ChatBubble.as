package com.sulake.habbo.freeflowchat.viewer.visualization
{
   import com.sulake.habbo.freeflowchat.HabboFreeFlowChat;
   import com.sulake.habbo.freeflowchat.data.ChatItem;
   import com.sulake.habbo.freeflowchat.viewer.enum.ChatBubbleWidth;
   import com.sulake.habbo.freeflowchat.viewer.visualization.style._SafeCls_6108;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   
   public class ChatBubble extends Sprite
   {
      
      public static const MAX_WIDTH_DEFAULT:uint = 300;
      
      public static const _SafeStr_10920:int = 15;
      
      private static const DESKTOP_MARGIN_LEFT:int = 85;
      
      private static const DESKTOP_MARGIN_RIGHT:int = 190;
      
      private static const LINEAR_INTERPOLATION_MS:uint = 150;
      
      private static const MAX_HEIGHT:uint = 108;
      
      private static const _SafeStr_10624:int = 28;
      
      private static const POINTER_DEFAULT_MARGIN_RIGHT:int = 15;
      
      private static const ZERO_POINT:Point = new Point(0,0);
      
      private var _SafeStr_6578:HabboFreeFlowChat;
      
      private var _SafeStr_6842:ChatItem;
      
      private var _background:Sprite;
      
      private var _SafeStr_7038:Bitmap;
      
      private var _SafeStr_7112:Bitmap;
      
      private var _SafeStr_6589:TextField;
      
      private var _style:_SafeCls_6108;
      
      private var _SafeStr_7445:uint = 0;
      
      private var _SafeStr_9901:uint;
      
      private var _SafeStr_7921:int;
      
      private var _SafeStr_7949:int;
      
      private var _SafeStr_9422:int;
      
      private var _SafeStr_9725:int;
      
      private var _SafeStr_9437:Number;
      
      private var _SafeStr_10002:Number;
      
      private var _SafeStr_9057:Boolean = false;
      
      private var _SafeStr_8713:int = 0;
      
      private var _SafeStr_8996:int;
      
      private var _SafeStr_9580:Boolean = false;
      
      private var _hasHitDesktopMargin:Boolean = false;
      
      private var _SafeStr_7044:Sprite;
      
      public function ChatBubble(param1:ChatItem, param2:_SafeCls_6108, param3:BitmapData, param4:String, param5:uint, param6:HabboFreeFlowChat, param7:int = -1, param8:Boolean = false, param9:int = -1)
      {
         super();
         _SafeStr_6578 = param6;
         _SafeStr_6842 = param1;
         _style = param2;
         _background = param2.getNewBackgroundSprite(param5);
         _SafeStr_7038 = param2.isAnonymous ? null : new Bitmap(param2.pointer);
         _SafeStr_9580 = param8;
         var _loc22_:int = 300;
         if(param7 != -1)
         {
            _loc22_ = ChatBubbleWidth.accordingToRoomChatSetting(param7);
         }
         else if(param6.roomChatSettings)
         {
            _loc22_ = ChatBubbleWidth.accordingToRoomChatSetting(param6.roomChatSettings.bubbleWidth);
         }
         _loc22_ -= 15;
         this.cacheAsBitmap = true;
         var _loc12_:int = _loc22_ - param2.textFieldMargins.x - param2.textFieldMargins.width;
         _SafeStr_6589 = new TextField();
         _SafeStr_6589.width = _loc12_;
         _SafeStr_6589.multiline = true;
         _SafeStr_6589.wordWrap = true;
         _SafeStr_6589.selectable = false;
         _SafeStr_6589.thickness = -15;
         _SafeStr_6589.sharpness = 80;
         _SafeStr_6589.antiAliasType = "advanced";
         _SafeStr_6589.embedFonts = true;
         _SafeStr_6589.gridFitType = "pixel";
         _SafeStr_6589.cacheAsBitmap = true;
         _SafeStr_6589.defaultTextFormat = param2.textFormat;
         _SafeStr_6589.styleSheet = _style.styleSheet;
         _SafeStr_6589.addEventListener("link",onTextLinkEvent);
         var _loc11_:* = param1.chatType == 0;
         var _loc19_:* = param1.chatType == 2;
         var _loc13_:Boolean = !_loc11_ && !_loc19_ && !_style.isAnonymous;
         if(_loc13_)
         {
            _SafeStr_6589.alpha = 0.6;
         }
         var _loc16_:String = (_loc13_ ? "<i>" : "") + (_style.isAnonymous ? "" : "<b>" + param4 + ": </b>");
         _loc16_ = _loc16_ + (_loc19_ ? "<b>" : "") + param1.text + (_loc19_ ? "</b>" : "");
         _loc16_ = _loc16_ + (_loc13_ ? "</i>" : "");
         if(param1.links == null || param1.links[0] == null)
         {
            _SafeStr_6589.htmlText = _loc16_;
         }
         else
         {
            var _loc24_:int = -1;
            var _loc25_:Array = [];
            var _loc21_:int = 0;
            while(0 < param1.links.length)
            {
               var _loc14_:String = param1.links[0][0][1];
               var _loc17_:String = "<a href=\"" + null + "\">" + null + "</a>";
               var _loc18_:String = "{" + 0 + "}";
               var _loc20_:int = int(param1.text.indexOf(null));
               _loc24_ = _loc20_ + null.length;
               null.push([0,0]);
               _loc16_ = _loc16_.replace(null,null);
               _loc21_++;
            }
            _SafeStr_6589.htmlText = _loc16_;
         }
         var _loc15_:int = Math.min(_loc22_,_SafeStr_6589.textWidth + param2.textFieldMargins.x + param2.textFieldMargins.width);
         var _loc10_:int = _SafeStr_6589.textHeight + param2.textFieldMargins.y + param2.textFieldMargins.height;
         if(!_style.isSystemStyle)
         {
            _loc10_ = Math.min(108,_loc10_);
         }
         if(param9 != -1)
         {
            _loc10_ = Math.max(param9,_loc10_);
         }
         _loc15_ = Math.max(_loc15_,_background.width);
         _loc10_ = Math.max(_loc10_,_background.height);
         _background.width = _loc15_;
         _background.height = _loc10_;
         _background.x = 0;
         _background.y = 0;
         _background.cacheAsBitmap = true;
         addChild(_background);
         if(!_style.isAnonymous)
         {
            _SafeStr_7038.x = Math.max(param2.getPointerLeftMargin(28),Math.min(param2.getPointerRightMargin(15),userRelativePosX));
            _SafeStr_7038.y = _loc10_ - param2.pointerOffsetToBubbleBottom;
            addChild(_SafeStr_7038);
         }
         if(param3 != null && param2.faceOffset != null)
         {
            if(param3.height > _loc10_)
            {
               var _loc23_:* = new BitmapData(param3.width,_loc10_);
               _loc23_.copyPixels(param3,new Rectangle(0,param3.height - _loc10_,param3.width,_loc10_),new Point(0,0));
            }
            else
            {
               _loc23_ = param3;
            }
            _SafeStr_7112 = new Bitmap(null);
            _SafeStr_7112.x = param2.faceOffset.x - null.width / 2;
            _SafeStr_7112.y = Math.max(1,param2.faceOffset.y - null.height / 2);
            addChild(_SafeStr_7112);
         }
         _SafeStr_6589.width = Math.min(_loc12_,_SafeStr_6589.textWidth + _style.textFieldMargins.width);
         _SafeStr_6589.height = _SafeStr_6589.textHeight + _style.textFieldMargins.height;
         _SafeStr_6589.x = param2.textFieldMargins.x;
         _SafeStr_6589.y = param2.textFieldMargins.y;
         addChild(_SafeStr_6589);
         if(_style.isNotification && _SafeStr_7112 != null)
         {
            _SafeStr_7112.y = Math.max(1,height / 2 - null.height / 2);
         }
         if(!_style.isSystemStyle && _SafeStr_6589.textHeight > 108)
         {
            _SafeStr_7044 = new Sprite();
            _SafeStr_7044.graphics.clear();
            _SafeStr_7044.graphics.beginFill(16777215);
            _SafeStr_7044.graphics.drawRect(0,0,_SafeStr_6589.textWidth + 5,108 - param2.textFieldMargins.height);
            _SafeStr_6589.mask = _SafeStr_7044;
            addChild(_SafeStr_7044);
         }
         this.addEventListener("addedToStage",onAddedToStage);
      }
      
      public function dispose() : void
      {
         this.removeEventListener("addedToStage",onAddedToStage);
         this.removeEventListener("click",onMouseClick);
         if(_SafeStr_7044)
         {
            removeChild(_SafeStr_7044);
         }
         if(_SafeStr_6589)
         {
            _SafeStr_6589.removeEventListener("link",onTextLinkEvent);
         }
         removeChild(_SafeStr_6589);
         if(_SafeStr_7112 != null && _style.faceOffset != null)
         {
            removeChild(_SafeStr_7112);
         }
         if(_SafeStr_7038 && _SafeStr_7038.parent)
         {
            removeChild(_SafeStr_7038);
         }
         removeChild(_background);
         _SafeStr_7044 = null;
         _SafeStr_6589 = null;
         _SafeStr_7112 = null;
         _SafeStr_7038 = null;
         _background = null;
         _style = null;
      }
      
      private function onTextLinkEvent(param1:TextEvent) : void
      {
         if(param1.text && param1.text.length > 0)
         {
            _SafeStr_6578.context.createLinkEvent(param1.text);
         }
      }
      
      public function get displayedHeight() : Number
      {
         return _style.isSystemStyle ? height : Math.min(108,height);
      }
      
      private function onAddedToStage(param1:Event) : void
      {
         this.addEventListener("click",onMouseClick);
      }
      
      public function moveTo(param1:int, param2:int) : void
      {
         if(_SafeStr_7921 != param1 || _SafeStr_7949 != param2)
         {
            _SafeStr_9901 = _SafeStr_7445;
            _SafeStr_9422 = proxyX;
            _SafeStr_9725 = y;
            _SafeStr_7921 = param1;
            _SafeStr_7949 = param2;
            _SafeStr_9437 = (param1 - proxyX) / 150;
            _SafeStr_10002 = (param2 - y) / 150;
         }
      }
      
      public function warpTo(param1:int, param2:int) : void
      {
         _SafeStr_7921 = param1;
         _SafeStr_7949 = param2;
         proxyX = param1;
         y = param2;
         repositionPointer();
      }
      
      public function update(param1:uint) : void
      {
         var _loc2_:* = 0;
         _SafeStr_7445 += param1;
         if(proxyX != _SafeStr_7921 || y != _SafeStr_7949)
         {
            _loc2_ = uint(_SafeStr_7445 - _SafeStr_9901);
            if(_loc2_ < 150)
            {
               proxyX = _SafeStr_9422 + _loc2_ * _SafeStr_9437;
               y = int(_SafeStr_9725 + _loc2_ * _SafeStr_10002);
            }
            else
            {
               proxyX = _SafeStr_7921;
               y = _SafeStr_7949;
            }
         }
         repositionPointer();
      }
      
      public function get proxyX() : int
      {
         return _SafeStr_8996;
      }
      
      public function set proxyX(param1:int) : void
      {
         _SafeStr_8996 = param1;
         if(_SafeStr_9580 && stage)
         {
            var _loc2_:int = _SafeStr_8996 + _SafeStr_8713;
            _hasHitDesktopMargin = false;
            var _loc3_:int = stage.stageWidth - 190 - width;
            _loc2_ = 85;
            _hasHitDesktopMargin = true;
            x = 0;
         }
         else
         {
            x = _SafeStr_8996 + _SafeStr_8713;
         }
      }
      
      public function repositionPointer() : void
      {
         if(_SafeStr_7038 && _SafeStr_7038.parent)
         {
            _SafeStr_7038.x = Math.max(_style.getPointerLeftMargin(28),Math.min(_background.width - _style.getPointerRightMargin(15),userRelativePosX));
            _SafeStr_7038.y = _background.height - _style.pointerOffsetToBubbleBottom;
         }
      }
      
      public function get readyToRecycle() : Boolean
      {
         return _SafeStr_9057;
      }
      
      public function set readyToRecycle(param1:Boolean) : void
      {
         _SafeStr_9057 = param1;
         if(param1)
         {
            this.removeEventListener("click",onMouseClick);
         }
      }
      
      public function get timeStamp() : uint
      {
         return _SafeStr_6842.timeStamp;
      }
      
      public function set component(param1:HabboFreeFlowChat) : void
      {
         _SafeStr_6578 = param1;
      }
      
      private function get userRelativePosX() : int
      {
         return userScreenPos.x - this.x;
      }
      
      public function get userScreenPos() : Point
      {
         if(_SafeStr_6842.forcedScreenLocation)
         {
            if(_SafeStr_6578.displayObject.stage == null)
            {
               return ZERO_POINT;
            }
            return new Point(_SafeStr_6578.displayObject.stage.stageWidth / 2 + _SafeStr_6842.forcedScreenLocation,500);
         }
         return _SafeStr_6578.getScreenPointFromRoomLocation(_SafeStr_6842.roomId,_SafeStr_6842.userLocation);
      }
      
      public function get roomId() : int
      {
         return _SafeStr_6842.roomId;
      }
      
      public function set roomPanOffsetX(param1:int) : void
      {
         if(_SafeStr_8713 != param1)
         {
            _SafeStr_8713 = param1;
            warpTo(_SafeStr_7921,_SafeStr_7949);
         }
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         if(_style && _style.isAnonymous)
         {
            return;
         }
         if(!_SafeStr_6578.clickHasToPropagate(param1))
         {
            _SafeStr_6578.selectAvatarWithChatItem(_SafeStr_6842);
            param1.stopImmediatePropagation();
         }
      }
      
      public function get overlap() : Rectangle
      {
         return _style.overlap;
      }
      
      public function get hasHitDesktopMargin() : Boolean
      {
         return _hasHitDesktopMargin;
      }
      
      public function drawToBitmap(param1:BitmapData) : void
      {
         param1.draw(this);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6108 = "_-q15"
 * @identifier _SafeStr_6578 = "_-w1v"
 * @identifier _SafeStr_6589 = "_-c11"
 * @identifier _SafeStr_6842 = "_-31N"
 * @identifier _SafeStr_7038 = "_-Q1K"
 * @identifier _SafeStr_7044 = "_-62M"
 * @identifier _SafeStr_7112 = "_-2W"
 * @identifier _SafeStr_7445 = "_-n13"
 * @identifier _SafeStr_7921 = "_-f7"
 * @identifier _SafeStr_7949 = "_-m1G"
 * @identifier _SafeStr_8713 = "_-n6"
 * @identifier _SafeStr_8996 = "_-51U"
 * @identifier _SafeStr_9057 = "_-I2s"
 * @identifier _SafeStr_9422 = "_-J"
 * @identifier _SafeStr_9437 = "_-vI"
 * @identifier _SafeStr_9580 = "_-T7"
 * @identifier _SafeStr_9725 = "_-Or"
 * @identifier _SafeStr_9901 = "_-w1X"
 * @identifier _SafeStr_10002 = "_-rG"
 * @identifier _SafeStr_10624 = "_-02k"
 * @identifier _SafeStr_10920 = "_-88"
 */
