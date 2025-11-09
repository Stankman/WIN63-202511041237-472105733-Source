package com.sulake.habbo.window.widgets
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils.IIterator;
   import com.sulake.core.window.utils.PropertyStruct;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   import flash.display.BitmapData;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   
   public class IlluminaBorderWidget implements IIlluminaBorderWidget
   {
      
      public static const TYPE:String = "illumina_border";
      
      public static const BORDER_STYLE_ILLUMINA_LIGHT:String = "illumina_light";
      
      public static const BORDER_STYLE_ILLUMINA_DARK:String = "illumina_dark";
      
      public static const BORDER_STYLE_KEY:String = "illumina_border:border_style";
      
      private static const CONTENT_CHILD_KEY:String = "illumina_border:content_child";
      
      private static const CONTENT_PADDING_KEY:String = "illumina_border:content_padding";
      
      private static const SIDE_PADDING_KEY:String = "illumina_border:side_padding";
      
      private static const CHILD_MARGIN_KEY:String = "illumina_border:child_margin";
      
      private static const TOP_LEFT_CHILD_KEY:String = "illumina_border:top_left_child";
      
      private static const TOP_CENTER_CHILD_KEY:String = "illumina_border:top_center_child";
      
      private static const TOP_RIGHT_CHILD_KEY:String = "illumina_border:top_right_child";
      
      private static const BOTTOM_LEFT_CHILD_KEY:String = "illumina_border:bottom_left_child";
      
      private static const BOTTOM_CENTER_CHILD_KEY:String = "illumina_border:bottom_center_child";
      
      private static const BOTTOM_RIGHT_CHILD_KEY:String = "illumina_border:bottom_right_child";
      
      private static const LANDING_VIEW_MODE_KEY:String = "illumina_border:landing_view_mode";
      
      private static const TOP_LEFT:String = "top_left";
      
      private static const TOP:String = "top_center";
      
      private static const TOP_RIGHT:String = "top_right";
      
      private static const RIGHT:String = "center_right";
      
      private static const BOTTOM_RIGHT:String = "bottom_right";
      
      private static const BOTTOM:String = "bottom_center";
      
      private static const BOTTOM_LEFT:String = "bottom_left";
      
      private static const _SafeStr_9723:String = "center_left";
      
      public static const BORDER_STYLES:Array = ["illumina_light","illumina_dark"];
      
      private static const CONTENT_CHILD_DEFAULT:PropertyStruct = new PropertyStruct("illumina_border:content_child","","String");
      
      private static const CONTENT_PADDING_DEFAULT:PropertyStruct = new PropertyStruct("illumina_border:content_padding",5,"uint");
      
      private static const SIDE_PADDING_DEFAULT:PropertyStruct = new PropertyStruct("illumina_border:side_padding",15,"uint");
      
      private static const CHILD_MARGIN_DEFAULT:PropertyStruct = new PropertyStruct("illumina_border:child_margin",3,"uint");
      
      private static const TOP_LEFT_CHILD_DEFAULT:PropertyStruct = new PropertyStruct("illumina_border:top_left_child","","String");
      
      private static const TOP_CENTER_CHILD_DEFAULT:PropertyStruct = new PropertyStruct("illumina_border:top_center_child","","String");
      
      private static const TOP_RIGHT_CHILD_DEFAULT:PropertyStruct = new PropertyStruct("illumina_border:top_right_child","","String");
      
      private static const BOTTOM_LEFT_CHILD_DEFAULT:PropertyStruct = new PropertyStruct("illumina_border:bottom_left_child","","String");
      
      private static const BOTTOM_CENTER_CHILD_DEFAULT:PropertyStruct = new PropertyStruct("illumina_border:bottom_center_child","","String");
      
      private static const BOTTOM_RIGHT_CHILD_DEFAULT:PropertyStruct = new PropertyStruct("illumina_border:bottom_right_child","","String");
      
      private static const LANDING_VIEW_MODE_DEFAULT:PropertyStruct = new PropertyStruct("illumina_border:landing_view_mode",false,"Boolean");
      
      private static const MATRIX:Matrix = new Matrix();
      
      private static const BORDER_PIECES:Array = ["top_left","top_center","top_right","center_right","bottom_right","bottom_center","bottom_left","center_left"];
      
      private var _SafeStr_8279:Dictionary;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_6691:_SafeCls_6062;
      
      private var _windowManager:HabboWindowManagerComponent;
      
      private var _SafeStr_2622:_SafeCls_5986;
      
      private var _SafeStr_6617:_SafeCls_6139;
      
      private var _SafeStr_6784:BitmapData;
      
      private var _children:_SafeCls_5986;
      
      private var _SafeStr_9029:Boolean = false;
      
      private var _SafeStr_7045:Boolean = false;
      
      private var _SafeStr_8905:String;
      
      private var _SafeStr_7863:String = String(CONTENT_CHILD_DEFAULT.value);
      
      private var _SafeStr_7848:uint = uint(CONTENT_PADDING_DEFAULT.value);
      
      private var _SafeStr_7795:uint = uint(SIDE_PADDING_DEFAULT.value);
      
      private var _childMargin:uint = uint(CHILD_MARGIN_DEFAULT.value);
      
      private var _SafeStr_7801:String = String(TOP_LEFT_CHILD_DEFAULT.value);
      
      private var _SafeStr_7907:String = String(TOP_CENTER_CHILD_DEFAULT.value);
      
      private var _SafeStr_7782:String = String(TOP_RIGHT_CHILD_DEFAULT.value);
      
      private var _SafeStr_7864:String = String(BOTTOM_LEFT_CHILD_DEFAULT.value);
      
      private var _SafeStr_7951:String = String(BOTTOM_CENTER_CHILD_DEFAULT.value);
      
      private var _SafeStr_7899:String = String(BOTTOM_RIGHT_CHILD_DEFAULT.value);
      
      private var _SafeStr_7760:Boolean = Boolean(LANDING_VIEW_MODE_DEFAULT.value);
      
      public function IlluminaBorderWidget(param1:_SafeCls_6062, param2:HabboWindowManagerComponent)
      {
         super();
         _SafeStr_6691 = param1;
         _windowManager = param2;
         _SafeStr_2622 = _windowManager.buildFromXML(_windowManager.assets.getAssetByName("illumina_border_xml").content as XML) as _SafeCls_5986;
         _SafeStr_6617 = _SafeStr_2622.getChildByName("canvas") as _SafeCls_6139;
         _children = _SafeStr_2622.getChildByName("children") as _SafeCls_5986;
         borderStyle = String(_SafeStr_6691.getDefaultProperty("illumina_border:border_style").value);
         _SafeStr_6691.addEventListener("WE_RESIZE",onChange);
         _SafeStr_6691.addEventListener("WE_RESIZED",onChange);
         _children.addEventListener("WE_CHILD_ADDED",onChange);
         _children.addEventListener("WE_CHILD_REMOVED",onChange);
         _children.addEventListener("WE_CHILD_RELOCATED",onChange);
         _children.addEventListener("WE_CHILD_RESIZED",onChange);
         _SafeStr_6691.rootWindow = _SafeStr_2622;
         _SafeStr_2622.width = _SafeStr_6691.width;
         _SafeStr_2622.height = _SafeStr_6691.height;
      }
      
      private function onChange(param1:_SafeCls_5966) : void
      {
         refresh();
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_SafeStr_6784 != null)
            {
               _SafeStr_6784.dispose();
               _SafeStr_6784 = null;
            }
            if(_SafeStr_6617 != null)
            {
               _SafeStr_6617.removeEventListener("WE_RESIZE",onChange);
               _SafeStr_6617.removeEventListener("WE_RESIZED",onChange);
               _SafeStr_6617 = null;
            }
            if(_children != null)
            {
               _children.removeEventListener("WE_CHILD_ADDED",onChange);
               _children.removeEventListener("WE_CHILD_REMOVED",onChange);
               _children.removeEventListener("WE_CHILD_RELOCATED",onChange);
               _children.removeEventListener("WE_CHILD_RESIZED",onChange);
               _children = null;
            }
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
            _SafeStr_8279 = null;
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
         return _children.iterator;
      }
      
      public function get properties() : Array
      {
         var _loc1_:Array = [];
         if(_disposed)
         {
            return _loc1_;
         }
         _loc1_.push(_SafeStr_6691.createProperty("illumina_border:border_style",_SafeStr_8905));
         _loc1_.push(CONTENT_CHILD_DEFAULT.withValue(_SafeStr_7863));
         _loc1_.push(CONTENT_PADDING_DEFAULT.withValue(_SafeStr_7848));
         _loc1_.push(SIDE_PADDING_DEFAULT.withValue(_SafeStr_7795));
         _loc1_.push(CHILD_MARGIN_DEFAULT.withValue(_childMargin));
         _loc1_.push(TOP_LEFT_CHILD_DEFAULT.withValue(_SafeStr_7801));
         _loc1_.push(TOP_CENTER_CHILD_DEFAULT.withValue(_SafeStr_7907));
         _loc1_.push(TOP_RIGHT_CHILD_DEFAULT.withValue(_SafeStr_7782));
         _loc1_.push(BOTTOM_LEFT_CHILD_DEFAULT.withValue(_SafeStr_7864));
         _loc1_.push(BOTTOM_CENTER_CHILD_DEFAULT.withValue(_SafeStr_7951));
         _loc1_.push(BOTTOM_RIGHT_CHILD_DEFAULT.withValue(_SafeStr_7899));
         _loc1_.push(LANDING_VIEW_MODE_DEFAULT.withValue(_SafeStr_7760));
         return _loc1_;
      }
      
      public function set properties(param1:Array) : void
      {
         if(_disposed)
         {
            return;
         }
         _SafeStr_9029 = true;
         for each(var _loc2_ in param1)
         {
            switch(_loc2_.key)
            {
               case "illumina_border:border_style":
                  borderStyle = String(_loc2_.value);
                  break;
               case "illumina_border:content_child":
                  contentChild = String(_loc2_.value);
                  break;
               case "illumina_border:content_padding":
                  contentPadding = uint(_loc2_.value);
                  break;
               case "illumina_border:side_padding":
                  sidePadding = uint(_loc2_.value);
                  break;
               case "illumina_border:child_margin":
                  childMargin = uint(_loc2_.value);
                  break;
               case "illumina_border:top_left_child":
                  topLeftChild = String(_loc2_.value);
                  break;
               case "illumina_border:top_center_child":
                  topCenterChild = String(_loc2_.value);
                  break;
               case "illumina_border:top_right_child":
                  topRightChild = String(_loc2_.value);
                  break;
               case "illumina_border:bottom_left_child":
                  bottomLeftChild = String(_loc2_.value);
                  break;
               case "illumina_border:bottom_center_child":
                  bottomCenterChild = String(_loc2_.value);
                  break;
               case "illumina_border:bottom_right_child":
                  bottomRightChild = String(_loc2_.value);
                  break;
               case "illumina_border:landing_view_mode":
                  landingViewMode = Boolean(_loc2_.value);
            }
         }
         _SafeStr_9029 = false;
         refresh();
      }
      
      public function get borderStyle() : String
      {
         return _SafeStr_8905;
      }
      
      public function set borderStyle(param1:String) : void
      {
         _SafeStr_8905 = param1;
         _SafeStr_8279 = new Dictionary();
         for each(var _loc2_ in BORDER_PIECES)
         {
            _SafeStr_8279[_loc2_] = _windowManager.assets.getAssetByName(_SafeStr_8905 + "_border_" + _loc2_);
         }
         refresh();
      }
      
      public function get contentChild() : String
      {
         return _SafeStr_7863;
      }
      
      public function set contentChild(param1:String) : void
      {
         _SafeStr_7863 = param1 ?? "";
         refresh();
      }
      
      public function get contentPadding() : uint
      {
         return _SafeStr_7848;
      }
      
      public function set contentPadding(param1:uint) : void
      {
         _SafeStr_7848 = param1;
         refresh();
      }
      
      public function get sidePadding() : uint
      {
         return _SafeStr_7795;
      }
      
      public function set sidePadding(param1:uint) : void
      {
         _SafeStr_7795 = param1;
         refresh();
      }
      
      public function get childMargin() : uint
      {
         return _childMargin;
      }
      
      public function set childMargin(param1:uint) : void
      {
         _childMargin = param1;
         refresh();
      }
      
      public function get topLeftChild() : String
      {
         return _SafeStr_7801;
      }
      
      public function set topLeftChild(param1:String) : void
      {
         _SafeStr_7801 = param1 ?? "";
         refresh();
      }
      
      public function get topCenterChild() : String
      {
         return _SafeStr_7907;
      }
      
      public function set topCenterChild(param1:String) : void
      {
         _SafeStr_7907 = param1 ?? "";
         refresh();
      }
      
      public function get topRightChild() : String
      {
         return _SafeStr_7782;
      }
      
      public function set topRightChild(param1:String) : void
      {
         _SafeStr_7782 = param1 ?? "";
         refresh();
      }
      
      public function get bottomLeftChild() : String
      {
         return _SafeStr_7864;
      }
      
      public function set bottomLeftChild(param1:String) : void
      {
         _SafeStr_7864 = param1 ?? "";
         refresh();
      }
      
      public function get bottomCenterChild() : String
      {
         return _SafeStr_7951;
      }
      
      public function set bottomCenterChild(param1:String) : void
      {
         _SafeStr_7951 = param1 ?? "";
         refresh();
      }
      
      public function get bottomRightChild() : String
      {
         return _SafeStr_7899;
      }
      
      public function set bottomRightChild(param1:String) : void
      {
         _SafeStr_7899 = param1 ?? "";
         refresh();
      }
      
      public function get landingViewMode() : Boolean
      {
         return _SafeStr_7760;
      }
      
      public function set landingViewMode(param1:Boolean) : void
      {
         _SafeStr_7760 = param1;
         refresh();
      }
      
      private function getPiece(param1:String) : BitmapDataAsset
      {
         return _SafeStr_8279[param1];
      }
      
      private function getChildHeight(param1:String) : int
      {
         var _loc2_:_SafeCls_5959 = _children.getChildByName(param1);
         return param1 != null && param1.length > 0 && _loc2_ != null ? _loc2_.height : 0;
      }
      
      private function get topPadding() : int
      {
         return Math.max(getChildHeight(_SafeStr_7907),Math.max(getChildHeight(_SafeStr_7801),getChildHeight(_SafeStr_7782))) / 2;
      }
      
      private function get bottomPadding() : int
      {
         return Math.max(getChildHeight(_SafeStr_7951),Math.max(getChildHeight(_SafeStr_7864),getChildHeight(_SafeStr_7899))) / 2;
      }
      
      private function refresh() : void
      {
         if(_SafeStr_9029 || _SafeStr_7045 || disposed)
         {
            return;
         }
         _SafeStr_2622.limits.setEmpty();
         _SafeStr_2622.width = _SafeStr_6691.width;
         _SafeStr_2622.height = _SafeStr_6691.height;
         var _loc2_:_SafeCls_5959 = _children.getChildByName(_SafeStr_7863);
         if(_loc2_ != null)
         {
            var _loc3_:int = Math.max(1,_loc2_.width + 2 * _SafeStr_7848);
            var _loc9_:int = Math.max(1,_loc2_.height + 2 * _SafeStr_7848 + topPadding + bottomPadding);
            _SafeStr_7045 = true;
            if(_SafeStr_6691.testParamFlag(131072))
            {
               _SafeStr_2622.limits.minWidth = 0;
               _SafeStr_2622.limits.minHeight = 0;
            }
            if(_SafeStr_6691.testParamFlag(147456))
            {
               _SafeStr_2622.limits.minWidth = 0;
               _SafeStr_2622.limits.minHeight = 0;
               _SafeStr_2622.limits.maxWidth = 0;
               _SafeStr_2622.limits.maxHeight = 0;
            }
            _SafeStr_7045 = false;
         }
         if(_SafeStr_6784 == null || _SafeStr_6784.width != _SafeStr_2622.width || _SafeStr_6784.height != _SafeStr_2622.height)
         {
            _SafeStr_6617.width = _SafeStr_2622.width;
            _SafeStr_6617.height = _SafeStr_2622.height;
            _children.width = _SafeStr_2622.width;
            _children.height = _SafeStr_2622.height;
            if(_SafeStr_6784 != null)
            {
               _SafeStr_6784.dispose();
            }
            _SafeStr_6784 = new BitmapData(_SafeStr_6617.width,_SafeStr_6617.height,true,0);
            _SafeStr_6617.bitmap = _SafeStr_6784;
         }
         var _loc12_:Rectangle = _SafeStr_6617.rectangle;
         _loc12_.y = _loc12_.y + topPadding;
         _loc12_.height -= topPadding + bottomPadding;
         _SafeStr_6784.lock();
         _SafeStr_6784.fillRect(new Rectangle(0,0,_SafeStr_6617.width,_SafeStr_6617.height),0);
         for(var _loc5_ in _SafeStr_8279)
         {
            var _loc10_:BitmapDataAsset = getPiece(_loc5_);
            if(!(_loc10_ == null || _SafeStr_7760 && (_loc5_ == "top_left" || _loc5_ == "center_left" || _loc5_ == "bottom_left")))
            {
               var _loc6_:BitmapData = null.content as BitmapData;
               var _loc13_:Rectangle = null.rectangle;
               var _loc4_:Rectangle = new Rectangle(_loc12_.x,_loc12_.y,null.width,null.height);
               switch(_loc5_)
               {
                  case "top_center":
                     null.x += getPiece("top_left").rectangle.width;
                     null.width = _loc12_.width - getPiece("top_left").rectangle.width - getPiece("top_right").rectangle.width;
                     break;
                  case "top_right":
                     null.x += _loc12_.width - null.width;
                     break;
                  case "center_right":
                     null.x += _loc12_.width - null.width;
                     null.y += getPiece("top_right").rectangle.height;
                     null.height = _loc12_.height - getPiece("top_right").rectangle.height - getPiece("bottom_right").rectangle.height;
                     break;
                  case "bottom_right":
                     null.x += _loc12_.width - null.width;
                     null.y += _loc12_.height - null.height;
                     break;
                  case "bottom_center":
                     null.x += getPiece("bottom_left").rectangle.width;
                     null.y += _loc12_.height - null.height;
                     null.width = _loc12_.width - getPiece("bottom_left").rectangle.width - getPiece("bottom_right").rectangle.width;
                     if(_SafeStr_7760)
                     {
                        var _loc1_:int = null.width / 2;
                        null.x += 0;
                        null.width -= 0;
                     }
                     break;
                  case "bottom_left":
                     null.y += _loc12_.height - null.height;
                     break;
                  case "center_left":
                     null.y += getPiece("top_left").rectangle.height;
                     null.height = _loc12_.height - getPiece("top_left").rectangle.height - getPiece("bottom_left").rectangle.height;
                     break;
                  case "top_left":
                     break;
                  default:
                     continue;
               }
               MATRIX.a = null.width / null.width;
               MATRIX.d = null.height / null.height;
               MATRIX.tx = null.x - null.x * MATRIX.a;
               MATRIX.ty = null.y - null.y * MATRIX.d;
               _SafeStr_6784.draw(null,MATRIX,null,null,null,false);
            }
         }
         var _loc11_:Array = [_SafeStr_7801,_SafeStr_7907,_SafeStr_7782,_SafeStr_7864,_SafeStr_7951,_SafeStr_7899];
         for each(var _loc7_ in _children.iterator)
         {
            if(_loc7_.name != null && _loc7_.name.length > 0)
            {
               var _loc8_:int = int(_loc11_.indexOf(_loc7_.name));
               if(_loc8_ < 0)
               {
                  if(_loc7_.name == _SafeStr_7863)
                  {
                     _loc7_.x = _loc12_.x + contentPadding;
                     _loc7_.y = _loc12_.y + contentPadding;
                     _loc7_.visible = true;
                  }
                  else
                  {
                     _loc7_.visible = false;
                  }
               }
               else
               {
                  switch(0 % 3)
                  {
                     case 0:
                        _loc7_.x = Math.min(_SafeStr_7795,_SafeStr_6617.width - _loc7_.width);
                        break;
                     case 1:
                        _loc7_.x = Math.max(_SafeStr_6617.width - _loc7_.width,0) / 2;
                        break;
                     case 2:
                        _loc7_.x = Math.max(_SafeStr_6617.width - _loc7_.width - _SafeStr_7795,0);
                  }
                  _loc7_.y = topPadding - _loc7_.height / 2;
                  _loc7_.visible = true;
                  _SafeStr_6784.fillRect(new Rectangle(_loc7_.x - _childMargin,_loc7_.y,_loc7_.width + _childMargin * 2,_loc7_.height),0);
               }
            }
            else
            {
               _loc7_.visible = false;
            }
         }
         _SafeStr_6784.unlock();
         _SafeStr_6617.invalidate();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_2622 = "_-w1N"
 * @identifier _SafeStr_6617 = "_-1R"
 * @identifier _SafeStr_6691 = "_-f10"
 * @identifier _SafeStr_6784 = "_-D2j"
 * @identifier _SafeStr_7045 = "_-z19"
 * @identifier _SafeStr_7760 = "_-G1N"
 * @identifier _SafeStr_7782 = "_-kB"
 * @identifier _SafeStr_7795 = "_-C2n"
 * @identifier _SafeStr_7801 = "_-f1p"
 * @identifier _SafeStr_7848 = "_-j1l"
 * @identifier _SafeStr_7863 = "_-h1z"
 * @identifier _SafeStr_7864 = "_-42J"
 * @identifier _SafeStr_7899 = "_-W1r"
 * @identifier _SafeStr_7907 = "_-Qs"
 * @identifier _SafeStr_7951 = "_-d1j"
 * @identifier _SafeStr_8279 = "_-ze"
 * @identifier _SafeStr_8905 = "_-vA"
 * @identifier _SafeStr_9029 = "_-i1e"
 * @identifier _SafeStr_9723 = "_-R1v"
 */
