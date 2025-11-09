package com.sulake.core.window.graphics.renderer
{
   import com.sulake.core.window._SafeCls_5959;
   import flash.display.BitmapData;
   import flash.geom.Rectangle;
   
   public class FillSkinRenderer extends SkinRenderer
   {
      
      public function FillSkinRenderer(param1:String)
      {
         super(param1);
      }
      
      override public function draw(param1:_SafeCls_5959, param2:BitmapData, param3:Rectangle, param4:uint, param5:Boolean) : void
      {
         param2.fillRect(param3,param1.color);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 */
