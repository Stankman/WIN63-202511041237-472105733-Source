package com.sulake.core.window.components
{
   import com.sulake.core.window.WindowContext;
   import com.sulake.core.window.WindowController;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.enum.PivotPoint;
   import com.sulake.core.window.theme._SafeCls_6164;
   import com.sulake.core.window.utils.PropertyStruct;
   import com.sulake.core.window.utils._SafeCls_6125;
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class BitmapDataController extends WindowController implements _SafeCls_6125
   {
      
      protected var _bitmapData:BitmapData;
      
      protected var _SafeStr_7929:uint;
      
      protected var _SafeStr_7883:Boolean;
      
      protected var _SafeStr_7874:Boolean;
      
      protected var _SafeStr_7649:Number;
      
      protected var _SafeStr_7673:Number;
      
      protected var _SafeStr_8393:Boolean;
      
      protected var _etchingColor:uint;
      
      protected var _etchingPoint:Point = new Point(0,-1);
      
      protected var _SafeStr_8926:Boolean;
      
      private var _SafeStr_7920:Boolean;
      
      private var _SafeStr_7872:Boolean;
      
      private var _SafeStr_3717:Number;
      
      public function BitmapDataController(param1:String, param2:uint, param3:uint, param4:uint, param5:WindowContext, param6:Rectangle, param7:_SafeCls_5959, param8:Function = null, param9:Array = null, param10:Array = null, param11:uint = 0)
      {
         var _loc12_:_SafeCls_6164 = param5.getWindowFactory().getThemeManager().getPropertyDefaults(param3);
         _SafeStr_7929 = PivotPoint.pivotFromName(String(_loc12_._SafeStr_2484("pivot_point").value));
         _SafeStr_7883 = Boolean(_loc12_._SafeStr_2484("stretched_x").value);
         _SafeStr_7874 = Boolean(_loc12_._SafeStr_2484("stretched_y").value);
         _SafeStr_7649 = Number(_loc12_._SafeStr_2484("zoom_x").value);
         _SafeStr_7673 = Number(_loc12_._SafeStr_2484("zoom_y").value);
         _SafeStr_7920 = Boolean(_loc12_._SafeStr_2484("wrap_x").value);
         _SafeStr_7872 = Boolean(_loc12_._SafeStr_2484("wrap_y").value);
         _SafeStr_3717 = Number(_loc12_._SafeStr_2484("rotation").value);
         super(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
      }
      
      override public function dispose() : void
      {
         _bitmapData = null;
         super.dispose();
      }
      
      public function get bitmapData() : BitmapData
      {
         return _bitmapData;
      }
      
      public function get pivotPoint() : uint
      {
         return _SafeStr_7929;
      }
      
      public function set pivotPoint(param1:uint) : void
      {
         _SafeStr_7929 = param1;
      }
      
      public function get stretchedX() : Boolean
      {
         return _SafeStr_7883;
      }
      
      public function set stretchedX(param1:Boolean) : void
      {
         _SafeStr_7883 = param1;
      }
      
      public function get stretchedY() : Boolean
      {
         return _SafeStr_7874;
      }
      
      public function set stretchedY(param1:Boolean) : void
      {
         _SafeStr_7874 = param1;
      }
      
      public function get zoomX() : Number
      {
         return _SafeStr_7649;
      }
      
      public function set zoomX(param1:Number) : void
      {
         _SafeStr_7649 = param1;
         fitSize();
      }
      
      public function get zoomY() : Number
      {
         return _SafeStr_7673;
      }
      
      public function set zoomY(param1:Number) : void
      {
         _SafeStr_7673 = param1;
         fitSize();
      }
      
      public function get greyscale() : Boolean
      {
         return _SafeStr_8393;
      }
      
      public function set greyscale(param1:Boolean) : void
      {
         _SafeStr_8393 = param1;
      }
      
      public function get etchingColor() : uint
      {
         return _etchingColor;
      }
      
      public function set etchingColor(param1:uint) : void
      {
         _etchingColor = param1;
      }
      
      public function get fitSizeToContents() : Boolean
      {
         return _SafeStr_8926;
      }
      
      public function set fitSizeToContents(param1:Boolean) : void
      {
         _SafeStr_8926 = param1;
         fitSize();
      }
      
      override public function get etchingPoint() : Point
      {
         return _etchingPoint;
      }
      
      override public function set etching(param1:Array) : void
      {
         etchingColor = param1[0];
         _etchingPoint = new Point(param1[1],param1[2]);
      }
      
      public function get wrapX() : Boolean
      {
         return _SafeStr_7920;
      }
      
      public function set wrapX(param1:Boolean) : void
      {
         _SafeStr_7920 = param1;
      }
      
      public function get wrapY() : Boolean
      {
         return _SafeStr_7872;
      }
      
      public function set wrapY(param1:Boolean) : void
      {
         _SafeStr_7872 = param1;
      }
      
      public function get rotation() : Number
      {
         return _SafeStr_3717;
      }
      
      public function set rotation(param1:Number) : void
      {
         _SafeStr_3717 = param1;
      }
      
      protected function fitSize() : void
      {
         if(_SafeStr_8926 && _bitmapData != null)
         {
            width = Math.abs(_bitmapData.width * _SafeStr_7649);
            height = Math.abs(_bitmapData.height * _SafeStr_7673);
         }
      }
      
      override public function get properties() : Array
      {
         var _loc1_:Array = super.properties;
         _loc1_.push(createProperty("pivot_point",PivotPoint.PIVOT_NAMES[_SafeStr_7929]));
         _loc1_.push(createProperty("stretched_x",_SafeStr_7883));
         _loc1_.push(createProperty("stretched_y",_SafeStr_7874));
         _loc1_.push(createProperty("wrap_x",_SafeStr_7920));
         _loc1_.push(createProperty("wrap_y",_SafeStr_7872));
         _loc1_.push(createProperty("zoom_x",_SafeStr_7649));
         _loc1_.push(createProperty("zoom_y",_SafeStr_7673));
         _loc1_.push(createProperty("greyscale",_SafeStr_8393));
         _loc1_.push(createProperty("etching_color",_etchingColor));
         _loc1_.push(createProperty("fit_size_to_contents",_SafeStr_8926));
         _loc1_.push(createProperty("rotation",_SafeStr_3717));
         return _loc1_;
      }
      
      override public function set properties(param1:Array) : void
      {
         for each(var _loc2_ in param1)
         {
            switch(_loc2_.key)
            {
               case "pivot_point":
                  _SafeStr_7929 = PivotPoint.pivotFromName(String(_loc2_.value));
                  break;
               case "stretched_x":
                  _SafeStr_7883 = Boolean(_loc2_.value);
                  break;
               case "stretched_y":
                  _SafeStr_7874 = Boolean(_loc2_.value);
                  break;
               case "zoom_x":
                  _SafeStr_7649 = Number(_loc2_.value);
                  break;
               case "zoom_y":
                  _SafeStr_7673 = Number(_loc2_.value);
                  break;
               case "wrap_x":
                  _SafeStr_7920 = Boolean(_loc2_.value);
                  break;
               case "wrap_y":
                  _SafeStr_7872 = Boolean(_loc2_.value);
                  break;
               case "greyscale":
                  _SafeStr_8393 = Boolean(_loc2_.value);
                  break;
               case "etching_color":
                  _etchingColor = uint(_loc2_.value);
                  break;
               case "fit_size_to_contents":
                  fitSizeToContents = _loc2_.value as Boolean;
                  break;
               case "rotation":
                  _SafeStr_3717 = Number(_loc2_.value);
            }
         }
         super.properties = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_6125 = "_-O1n"
 * @identifier _SafeCls_6164 = "_-l1b"
 * @identifier _SafeStr_2484 = "get"
 * @identifier _SafeStr_3717 = "_-H1Q"
 * @identifier _SafeStr_7649 = "_-qE"
 * @identifier _SafeStr_7673 = "_-o3"
 * @identifier _SafeStr_7872 = "_-jh"
 * @identifier _SafeStr_7874 = "_-ZV"
 * @identifier _SafeStr_7883 = "_-72w"
 * @identifier _SafeStr_7920 = "_-kO"
 * @identifier _SafeStr_7929 = "_-pp"
 * @identifier _SafeStr_8393 = "_-TH"
 * @identifier _SafeStr_8926 = "_-x3"
 */
