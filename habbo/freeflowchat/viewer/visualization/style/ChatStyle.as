package com.sulake.habbo.freeflowchat.viewer.visualization.style
{
   import com.sulake.habbo.freeflowchat.HabboFreeFlowChat;
   import com.sulake.habbo.freeflowchat.style._SafeCls_6107;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.geom.ColorTransform;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.StyleSheet;
   import flash.text.TextFormat;
   
   public class ChatStyle implements _SafeCls_6107, _SafeCls_6108
   {
      
      private var _background:BitmapData;
      
      private var _scale9Grid:Rectangle;
      
      private var _SafeStr_7038:BitmapData;
      
      private var _pointerY:int;
      
      private var _pointerXMargins:Array;
      
      private var _SafeStr_9935:Rectangle;
      
      private var _SafeStr_8288:TextFormat;
      
      private var _SafeStr_7264:BitmapData;
      
      private var _iconOffset:Point;
      
      private var _SafeStr_9445:BitmapData;
      
      private var _color:BitmapData;
      
      private var _colorOffset:Point;
      
      private var _overlap:Rectangle;
      
      private var _SafeStr_9770:Boolean;
      
      private var _SafeStr_10017:Boolean;
      
      private var _SafeStr_9686:Boolean;
      
      private var _SafeStr_9786:Boolean;
      
      private var _SafeStr_9500:Boolean;
      
      private var _isAnonymous:Boolean;
      
      private var _allowHTML:Boolean;
      
      private var _SafeStr_9721:StyleSheet;
      
      private var _SafeStr_9890:Boolean;
      
      public function ChatStyle(param1:BitmapData, param2:Rectangle, param3:BitmapData, param4:int, param5:Array, param6:Rectangle, param7:TextFormat, param8:Boolean, param9:Point, param10:BitmapData, param11:BitmapData, param12:Boolean, param13:Boolean, param14:Boolean, param15:Boolean, param16:Boolean, param17:Boolean, param18:BitmapData = null, param19:Point = null, param20:Rectangle = null, param21:Boolean = false, param22:StyleSheet = null)
      {
         super();
         _background = param1;
         _scale9Grid = param2;
         _SafeStr_7038 = param3;
         _pointerY = param4;
         _pointerXMargins = param5;
         _SafeStr_9935 = param6;
         _SafeStr_8288 = param7;
         _isAnonymous = param8;
         _iconOffset = param9;
         _SafeStr_7264 = param10;
         _SafeStr_9445 = param11;
         _SafeStr_9770 = param12;
         _SafeStr_10017 = param13;
         _SafeStr_9686 = param14;
         _SafeStr_9786 = param16;
         _SafeStr_9500 = param15;
         _color = param18;
         _colorOffset = param19;
         _overlap = param20;
         _allowHTML = param21;
         _SafeStr_9721 = param22;
         _SafeStr_9890 = param17;
      }
      
      public function getNewBackgroundSprite(param1:uint = 16777215) : Sprite
      {
         var _loc4_:BitmapData = null;
         var _loc2_:* = 0;
         var _loc5_:* = 0;
         var _loc3_:* = 0;
         if(_color != null)
         {
            _loc4_ = new BitmapData(_background.width,_background.height,_background.transparent,0);
            _loc4_.copyPixels(_background,_background.rect,new Point(0,0));
            _loc2_ = uint(param1 >> 16 & 0xFF);
            _loc5_ = uint(param1 >> 8 & 0xFF);
            _loc3_ = uint(param1 >> 0 & 0xFF);
            _loc4_.draw(_color,null,new ColorTransform(_loc2_ / 255,_loc5_ / 255,_loc3_ / 255),"darken");
         }
         else
         {
            _loc4_ = _background;
         }
         return HabboFreeFlowChat.create9SliceSprite(_scale9Grid,_loc4_);
      }
      
      public function get textFormat() : TextFormat
      {
         return _SafeStr_8288;
      }
      
      public function get styleSheet() : StyleSheet
      {
         return _SafeStr_9721;
      }
      
      public function get pointer() : BitmapData
      {
         return _SafeStr_7038;
      }
      
      public function get pointerOffsetToBubbleBottom() : int
      {
         return _background.height - _pointerY;
      }
      
      public function getPointerLeftMargin(param1:int) : int
      {
         if(_pointerXMargins == null || _pointerXMargins.length < 1)
         {
            return param1;
         }
         return _pointerXMargins[0];
      }
      
      public function getPointerRightMargin(param1:int) : int
      {
         if(_pointerXMargins == null || _pointerXMargins.length < 2)
         {
            return param1;
         }
         return _pointerXMargins[1];
      }
      
      public function get isAnonymous() : Boolean
      {
         return _isAnonymous;
      }
      
      public function get faceOffset() : Point
      {
         return _iconOffset;
      }
      
      public function get iconImage() : BitmapData
      {
         return _SafeStr_7264;
      }
      
      public function get textFieldMargins() : Rectangle
      {
         return _SafeStr_9935;
      }
      
      public function get overlap() : Rectangle
      {
         return _overlap;
      }
      
      public function get selectorPreview() : BitmapData
      {
         return _SafeStr_9445;
      }
      
      public function get isSystemStyle() : Boolean
      {
         return _SafeStr_9770;
      }
      
      public function get purchasable() : Boolean
      {
         return _SafeStr_10017;
      }
      
      public function get isHcOnly() : Boolean
      {
         return _SafeStr_9686;
      }
      
      public function get isAmbassadorOnly() : Boolean
      {
         return _SafeStr_9786;
      }
      
      public function get isStaffOverrideable() : Boolean
      {
         return _SafeStr_9500;
      }
      
      public function get allowHTML() : Boolean
      {
         return _allowHTML;
      }
      
      public function get isNotification() : Boolean
      {
         return _SafeStr_9890;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6107 = "_-E1H"
 * @identifier _SafeCls_6108 = "_-q15"
 * @identifier _SafeStr_7038 = "_-Q1K"
 * @identifier _SafeStr_7264 = "_-k17"
 * @identifier _SafeStr_8288 = "_-51M"
 * @identifier _SafeStr_9445 = "_-C2E"
 * @identifier _SafeStr_9500 = "_-H1S"
 * @identifier _SafeStr_9686 = "_-m1X"
 * @identifier _SafeStr_9721 = "_-C2P"
 * @identifier _SafeStr_9770 = "_-q1z"
 * @identifier _SafeStr_9786 = "_-s1m"
 * @identifier _SafeStr_9890 = "_-z1W"
 * @identifier _SafeStr_9935 = "_-U1a"
 * @identifier _SafeStr_10017 = "_-r3"
 */
