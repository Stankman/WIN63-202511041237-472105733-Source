package com.sulake.core.window.graphics.renderer
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.TextLabelController;
   import com.sulake.core.window.utils.TextFieldCache;
   import com.sulake.core.window.utils._SafeCls_6242;
   import flash.display.BitmapData;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   
   public class LabelRenderer extends SkinRenderer
   {
      
      private static const _SafeStr_8114:ColorTransform = new ColorTransform(0,0,0,1,255,255,255,0);
      
      protected var _SafeStr_6597:Matrix;
      
      protected var _SafeStr_9441:_SafeCls_6242;
      
      protected var _SafeStr_7432:TextField;
      
      public function LabelRenderer(param1:String)
      {
         super(param1);
         _SafeStr_6597 = new Matrix();
      }
      
      override public function draw(param1:_SafeCls_5959, param2:BitmapData, param3:Rectangle, param4:uint, param5:Boolean) : void
      {
         if(param2 != null)
         {
            var _loc9_:TextLabelController = TextLabelController(param1);
            var _loc8_:_SafeCls_6242 = _loc9_.textStyle;
            if(_loc8_ != _SafeStr_9441)
            {
               _SafeStr_7432 = TextFieldCache.getTextFieldByStyle(_loc8_);
               _SafeStr_9441 = _loc8_;
            }
            _SafeStr_6597.tx = null.drawOffsetX;
            _SafeStr_6597.ty = null.drawOffsetY;
            _SafeStr_7432.text = null.text;
            var _loc6_:uint = uint(_loc8_.color);
            _SafeStr_7432.textColor = null.hasTextColor ? null.textColor : 0;
            _SafeStr_7432.antiAliasType = "advanced";
            _SafeStr_7432.gridFitType = "pixel";
            if(null.vertical)
            {
               _SafeStr_6597.a = 0;
               _SafeStr_6597.b = -1;
               _SafeStr_6597.c = 1;
               _SafeStr_6597.d = 0;
               _SafeStr_6597.ty += null.height;
            }
            if((uint(_loc8_.etchingColor) & 0xFF000000) != 0)
            {
               _SafeStr_8114.redOffset = uint(_loc8_.etchingColor) >> 16 & 0xFF;
               _SafeStr_8114.greenOffset = uint(_loc8_.etchingColor) >> 8 & 0xFF;
               _SafeStr_8114.blueOffset = uint(_loc8_.etchingColor) & 0xFF;
               var _loc7_:Object = ETCHING_POSITION[_loc8_.etchingPosition];
               if(_loc7_ != null)
               {
                  if(null.vertical)
                  {
                     _SafeStr_6597.tx += null.y;
                     _SafeStr_6597.ty -= null.x;
                     param2.draw(_SafeStr_7432,_SafeStr_6597,_SafeStr_8114,null,null,false);
                     _SafeStr_6597.tx -= null.y;
                     _SafeStr_6597.ty += null.x;
                  }
                  else
                  {
                     _SafeStr_6597.tx += null.x;
                     _SafeStr_6597.ty += null.y;
                     param2.draw(_SafeStr_7432,_SafeStr_6597,_SafeStr_8114,null,null,false);
                     _SafeStr_6597.tx -= null.x;
                     _SafeStr_6597.ty -= null.y;
                  }
               }
            }
            if(param1.dynamicStyleColor)
            {
               var _loc10_:ColorTransform = param1.dynamicStyleColor;
            }
            param2.draw(_SafeStr_7432,_SafeStr_6597,null,null,null,false);
            if(null.vertical)
            {
               _SafeStr_6597.a = 1;
               _SafeStr_6597.b = 0;
               _SafeStr_6597.c = 0;
               _SafeStr_6597.d = 1;
               _SafeStr_6597.ty -= null.height;
            }
            _SafeStr_7432.textColor = 0;
         }
      }
      
      override public function isStateDrawable(param1:uint) : Boolean
      {
         return param1 == 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_6242 = "_-3Q"
 * @identifier _SafeStr_6597 = "_-uM"
 * @identifier _SafeStr_7432 = "_-L1m"
 * @identifier _SafeStr_8114 = "_-G1L"
 * @identifier _SafeStr_9441 = "_-82Z"
 */
