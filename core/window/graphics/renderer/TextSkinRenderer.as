package com.sulake.core.window.graphics.renderer
{
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.utils.ITextFieldContainer;
   import com.sulake.core.window.utils._SafeCls_6268;
   import flash.display.BitmapData;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   
   public class TextSkinRenderer extends SkinRenderer
   {
      
      private static const _SafeStr_8114:ColorTransform = new ColorTransform(0,0,0,1,255,255,255,0);
      
      protected var _SafeStr_6597:Matrix;
      
      public function TextSkinRenderer(param1:String)
      {
         super(param1);
         _SafeStr_6597 = new Matrix();
      }
      
      override public function parse(param1:IAsset, param2:XMLList, param3:_SafeCls_55) : void
      {
         var _loc4_:String = param1.content.toString();
         _SafeCls_6268.setStyles(_SafeCls_6268.parseCSS(_loc4_));
      }
      
      override public function draw(param1:_SafeCls_5959, param2:BitmapData, param3:Rectangle, param4:uint, param5:Boolean) : void
      {
         if(param2 != null)
         {
            var _loc7_:ITextFieldContainer = ITextFieldContainer(param1);
            var _loc10_:ITextWindow = ITextWindow(param1);
            var _loc6_:String = _loc10_.autoSize;
            var _loc8_:TextField = null.textField;
            _SafeStr_6597.tx = null.margins.left;
            _SafeStr_6597.ty = null.margins.top;
            if(_loc6_ == "right")
            {
               _SafeStr_6597.tx = Math.floor(param1.width - _loc8_.width - null.margins.right);
            }
            else if(_loc6_ == "center")
            {
               _SafeStr_6597.tx = Math.floor(param1.width / 2 - _loc8_.width / 2);
            }
            if((_loc10_.etchingColor & 0xFF000000) != 0)
            {
               _SafeStr_8114.redOffset = _loc10_.etchingColor >> 16 & 0xFF;
               _SafeStr_8114.greenOffset = _loc10_.etchingColor >> 8 & 0xFF;
               _SafeStr_8114.blueOffset = _loc10_.etchingColor & 0xFF;
               _SafeStr_8114.alphaMultiplier = (_loc10_.etchingColor >> 24 & 0xFF) / 255;
               var _loc9_:Object = ETCHING_POSITION[_loc10_.etchingPosition];
               if(_loc9_ != null)
               {
                  _SafeStr_6597.tx += null.x;
                  _SafeStr_6597.ty += null.y;
                  param2.draw(_loc8_,_SafeStr_6597,_SafeStr_8114,null,null,false);
                  _SafeStr_6597.tx -= null.x;
                  _SafeStr_6597.ty -= null.y;
               }
            }
            if(param1.dynamicStyleColor)
            {
               var _loc11_:ColorTransform = param1.dynamicStyleColor;
            }
            param2.draw(_loc8_,_SafeStr_6597,null,null,null,false);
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
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_6268 = "_-G2b"
 * @identifier _SafeStr_6597 = "_-uM"
 * @identifier _SafeStr_8114 = "_-G1L"
 */
