package com.sulake.habbo.freeflowchat.viewer.visualization
{
   import com.sulake.habbo.freeflowchat.HabboFreeFlowChat;
   import com.sulake.habbo.freeflowchat.data.ChatItem;
   import com.sulake.habbo.freeflowchat.viewer.enum.ChatBubbleWidth;
   import com.sulake.habbo.freeflowchat.viewer.visualization.style._SafeCls_6108;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   
   public class PooledChatBubble extends Sprite
   {
      
      public static const MAX_WIDTH_DEFAULT:uint = 300;
      
      private static const DESKTOP_MARGIN_LEFT:int = 85;
      
      private static const DESKTOP_MARGIN_RIGHT:int = 190;
      
      private static const LINEAR_INTERPOLATION_MS:uint = 150;
      
      private static const MAX_HEIGHT:uint = 108;
      
      private static const _SafeStr_10624:int = 28;
      
      private static const POINTER_DEFAULT_MARGIN_RIGHT:int = 15;
      
      private static const POINTER_REPOSITION_INTERVAL_MS:int = 2000;
      
      private static const ZERO_POINT:Point = new Point(0,0);
      
      private var _SafeStr_6578:HabboFreeFlowChat;
      
      private var _SafeStr_6842:ChatItem;
      
      private var _background:Sprite;
      
      private var _SafeStr_7038:Bitmap;
      
      private var _SafeStr_7112:Bitmap;
      
      private var _SafeStr_7705:BitmapData;
      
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
      
      private var _SafeStr_8919:uint = 0;
      
      private var _SafeStr_6915:int = -1;
      
      public function PooledChatBubble(param1:HabboFreeFlowChat)
      {
         super();
         _SafeStr_6578 = param1;
         _SafeStr_7038 = new Bitmap();
         _SafeStr_7112 = new Bitmap();
         _SafeStr_6589 = new TextField();
         _SafeStr_7044 = new Sprite();
         this.addEventListener("addedToStage",onAddedToStage);
         this.addEventListener("removedFromStage",onRemovedFromStage);
      }
      
      public function set chatItem(param1:ChatItem) : void
      {
         _SafeStr_6842 = param1;
      }
      
      public function set face(param1:BitmapData) : void
      {
         _SafeStr_7705 = param1;
      }
      
      public function set style(param1:_SafeCls_6108) : void
      {
         _style = param1;
      }
      
      public function recreate(param1:String, param2:uint, param3:Boolean = false, param4:int = -1) : void
      {
         _background = _style.getNewBackgroundSprite(param2);
         _SafeStr_7038.bitmapData = _style.pointer;
         _SafeStr_9580 = param3;
         var _loc11_:int = int(_SafeStr_6578.roomChatSettings ? ChatBubbleWidth.accordingToRoomChatSetting(_SafeStr_6578.roomChatSettings.bubbleWidth) : 300);
         var _loc9_:int = _loc11_ - _style.textFieldMargins.x - _style.textFieldMargins.width;
         _SafeStr_6589.width = _loc9_;
         _SafeStr_6589.multiline = true;
         _SafeStr_6589.wordWrap = true;
         _SafeStr_6589.selectable = false;
         _SafeStr_6589.thickness = -15;
         _SafeStr_6589.sharpness = 80;
         _SafeStr_6589.antiAliasType = "advanced";
         _SafeStr_6589.embedFonts = true;
         _SafeStr_6589.gridFitType = "pixel";
         _SafeStr_6589.cacheAsBitmap = !_style.allowHTML;
         _SafeStr_6589.styleSheet = null;
         _SafeStr_6589.defaultTextFormat = _style.textFormat;
         _SafeStr_6589.styleSheet = _style.styleSheet;
         _SafeStr_6589.addEventListener("link",onTextLinkEvent);
         var _loc7_:* = _SafeStr_6842.chatType == 0;
         var _loc6_:* = _SafeStr_6842.chatType == 2;
         var _loc13_:Boolean = !_loc7_ && !_loc6_ && !_style.isAnonymous;
         if(_loc13_)
         {
            _SafeStr_6589.alpha = 0.6;
         }
         else
         {
            _SafeStr_6589.alpha = 1;
         }
         var _loc18_:String = (_loc13_ ? "<i>" : "") + (_style.isAnonymous ? "" : "<b>" + param1 + ": </b>");
         _loc18_ = _loc18_ + (_loc6_ ? "<b>" : "") + _SafeStr_6842.text + (_loc6_ ? "</b>" : "");
         _loc18_ = _loc18_ + (_loc13_ ? "</i>" : "");
         if(_SafeStr_6842.links == null || _SafeStr_6842.links[0] == null)
         {
            _SafeStr_6589.htmlText = _loc18_;
         }
         else
         {
            var _loc14_:int = -1;
            var _loc16_:Array = [];
            var _loc10_:int = 0;
            while(0 < _SafeStr_6842.links.length)
            {
               var _loc15_:String = _SafeStr_6842.links[0][0][1];
               var _loc19_:String = "<a href=\"" + null + "\">" + null + "</a>";
               var _loc20_:String = "{" + 0 + "}";
               var _loc8_:int = int(_SafeStr_6842.text.indexOf(null));
               _loc14_ = _loc8_ + null.length;
               null.push([0,0]);
               _loc18_ = _loc18_.replace(null,null);
               _loc10_++;
            }
            _SafeStr_6589.htmlText = _loc18_;
         }
         _SafeStr_6915 = param4;
         var _loc17_:int = Math.min(_loc11_,_SafeStr_6589.textWidth + _style.textFieldMargins.x + _style.textFieldMargins.width);
         var _loc5_:int = _SafeStr_6589.textHeight + _style.textFieldMargins.y + _style.textFieldMargins.height;
         if(!_style.isSystemStyle)
         {
            _loc5_ = Math.min(108,_loc5_);
         }
         if(param4 != -1)
         {
            _loc5_ = Math.max(param4,_loc5_);
         }
         _loc17_ = Math.max(_loc17_,_background.width);
         _loc5_ = Math.max(_loc5_,_background.height);
         _background.width = _loc17_;
         _background.height = _loc5_;
         _background.x = 0;
         _background.y = 0;
         _background.cacheAsBitmap = true;
         addChild(_background);
         if(!_style.isAnonymous)
         {
            _SafeStr_7038.x = Math.max(_style.getPointerLeftMargin(28),Math.min(_style.getPointerRightMargin(15),userRelativePosX));
            _SafeStr_7038.y = _loc5_ - _style.pointerOffsetToBubbleBottom;
            addChild(_SafeStr_7038);
         }
         if(_SafeStr_7705 != null && _style.faceOffset != null)
         {
            if(_SafeStr_7705.height > _loc5_)
            {
               var _loc12_:BitmapData = new BitmapData(_SafeStr_7705.width,_loc5_);
               _loc12_.copyPixels(_SafeStr_7705,new Rectangle(0,_SafeStr_7705.height - _loc5_,_SafeStr_7705.width,_loc5_),new Point(0,0));
            }
            else
            {
               _loc12_ = _SafeStr_7705;
            }
            _SafeStr_7112.bitmapData = null;
            _SafeStr_7112.x = _style.faceOffset.x - null.width / 2;
            _SafeStr_7112.y = Math.max(1,_style.faceOffset.y - null.height / 2);
            addChild(_SafeStr_7112);
         }
         _SafeStr_6589.width = Math.min(_loc9_,_SafeStr_6589.textWidth + _style.textFieldMargins.width);
         _SafeStr_6589.height = _SafeStr_6589.textHeight + _style.textFieldMargins.height;
         _SafeStr_6589.x = _style.textFieldMargins.x;
         _SafeStr_6589.y = _style.textFieldMargins.y;
         addChild(_SafeStr_6589);
         if(!_style.isSystemStyle && _SafeStr_6589.textHeight > 108)
         {
            _SafeStr_7044.graphics.clear();
            _SafeStr_7044.graphics.beginFill(16777215);
            _SafeStr_7044.graphics.drawRect(0,0,_SafeStr_6589.textWidth + 5,108 - _style.textFieldMargins.height);
            _SafeStr_7044.graphics.endFill();
            _SafeStr_6589.mask = _SafeStr_7044;
            addChild(_SafeStr_7044);
            _SafeStr_7044.x = _SafeStr_6589.x;
            _SafeStr_7044.y = _SafeStr_6589.y;
         }
         else
         {
            _SafeStr_7044.graphics.clear();
            _SafeStr_6589.mask = null;
         }
         if(_style.isNotification && _SafeStr_7112 != null)
         {
            _SafeStr_7112.y = Math.max(1,height / 2 - null.height / 2);
            _SafeStr_7112.x -= 0.5;
         }
         this.cacheAsBitmap = !_style.allowHTML;
         _SafeStr_9057 = false;
         _SafeStr_7445 = 0;
         _SafeStr_8919 = 0;
         visible = false;
      }
      
      public function unregister() : void
      {
         this.cacheAsBitmap = false;
         this.removeEventListener("click",onMouseClick);
         if(_SafeStr_7044.parent == this)
         {
            safelyRemoveChild(_SafeStr_7044);
         }
         safelyRemoveChild(_SafeStr_6589);
         if(_style.faceOffset != null && _SafeStr_7112.parent == this)
         {
            safelyRemoveChild(_SafeStr_7112);
            _SafeStr_7112.bitmapData = null;
         }
         if(_SafeStr_7038 && _SafeStr_7038.parent)
         {
            safelyRemoveChild(_SafeStr_7038);
         }
         safelyRemoveChild(_background);
         if(_SafeStr_6589)
         {
            _SafeStr_6589.removeEventListener("link",onTextLinkEvent);
         }
      }
      
      private function onTextLinkEvent(param1:TextEvent) : void
      {
         var _loc7_:String = null;
         var _loc4_:String = null;
         var _loc3_:TextField = null;
         var _loc2_:Point = null;
         var _loc5_:Rectangle = null;
         var _loc6_:String = null;
         if(param1.text && param1.text.length > 0)
         {
            _loc7_ = param1.text;
            _loc4_ = "highlight/";
            if(_loc7_.indexOf(_loc4_) > -1)
            {
               _loc3_ = param1.target as TextField;
               _loc2_ = new Point(_loc3_.mouseX,_loc3_.mouseY);
               _loc2_ = _loc3_.localToGlobal(_loc2_);
               _loc5_ = new Rectangle(_loc2_.x,_loc2_.y);
               _loc6_ = _loc7_.substr(_loc7_.indexOf(_loc4_) + _loc4_.length,_loc7_.length);
               _SafeStr_6578.windowManager.hideHint();
               _SafeStr_6578.windowManager.showHint(_loc6_.toLocaleUpperCase(),_loc5_);
            }
            else
            {
               _SafeStr_6578.context.createLinkEvent(param1.text);
            }
         }
      }
      
      private function safelyRemoveChild(param1:DisplayObject) : void
      {
         try
         {
            removeChild(param1);
         }
         catch(error:ArgumentError)
         {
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
      
      private function onRemovedFromStage(param1:Event) : void
      {
         this.removeEventListener("click",onMouseClick);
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
      }
      
      public function update(param1:uint) : void
      {
         var _loc2_:* = 0;
         _SafeStr_7445 += param1;
         if(proxyX != _SafeStr_7921 || y != _SafeStr_7949)
         {
            _loc2_ = uint(_SafeStr_7445 - _SafeStr_9901);
            if(_loc2_ < 150 && _loc2_ > 0)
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
         if(_SafeStr_7445 > _SafeStr_8919 + 2000)
         {
            repositionPointer();
            _SafeStr_8919 = _SafeStr_7445;
         }
         if(_SafeStr_7445 > 150 && !visible)
         {
            visible = true;
         }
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
      
      public function get minHeight() : int
      {
         return _SafeStr_6915;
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
 * @identifier _SafeStr_6915 = "_-T"
 * @identifier _SafeStr_7038 = "_-Q1K"
 * @identifier _SafeStr_7044 = "_-62M"
 * @identifier _SafeStr_7112 = "_-2W"
 * @identifier _SafeStr_7445 = "_-n13"
 * @identifier _SafeStr_7705 = "_-ET"
 * @identifier _SafeStr_7921 = "_-f7"
 * @identifier _SafeStr_7949 = "_-m1G"
 * @identifier _SafeStr_8713 = "_-n6"
 * @identifier _SafeStr_8919 = "_-G2o"
 * @identifier _SafeStr_8996 = "_-51U"
 * @identifier _SafeStr_9057 = "_-I2s"
 * @identifier _SafeStr_9422 = "_-J"
 * @identifier _SafeStr_9437 = "_-vI"
 * @identifier _SafeStr_9580 = "_-T7"
 * @identifier _SafeStr_9725 = "_-Or"
 * @identifier _SafeStr_9901 = "_-w1X"
 * @identifier _SafeStr_10002 = "_-rG"
 * @identifier _SafeStr_10624 = "_-02k"
 */
