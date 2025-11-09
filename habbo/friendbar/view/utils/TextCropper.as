package com.sulake.habbo.friendbar.view.utils
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window.components.ITextWindow;
   import flash.text.TextField;
   import flash.text.TextFormat;
   
   public class TextCropper implements _SafeCls_47
   {
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_6589:TextField;
      
      private var _SafeStr_8288:TextFormat;
      
      private var _SafeStr_10215:String = "...";
      
      private var _SafeStr_10162:int = 20;
      
      public function TextCropper()
      {
         super();
         _SafeStr_6589 = new TextField();
         _SafeStr_6589.autoSize = "left";
         _SafeStr_6589.antiAliasType = "advanced";
         _SafeStr_6589.gridFitType = "pixel";
         _SafeStr_8288 = _SafeStr_6589.defaultTextFormat;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            _SafeStr_6589 = null;
            _disposed = true;
         }
      }
      
      public function crop(param1:ITextWindow) : void
      {
         _SafeStr_8288.font = param1.fontFace;
         _SafeStr_8288.size = param1.fontSize;
         _SafeStr_8288.bold = param1.bold;
         _SafeStr_8288.italic = param1.italic;
         _SafeStr_6589.setTextFormat(_SafeStr_8288);
         _SafeStr_6589.text = param1.getLineText(0);
         var _loc3_:int = _SafeStr_6589.textWidth;
         if(_loc3_ > param1.width)
         {
            var _loc2_:int = _SafeStr_6589.getCharIndexAtPoint(param1.width - _SafeStr_10162,_SafeStr_6589.textHeight / 2);
            param1.text = param1.text.slice(0,0) + _SafeStr_10215;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeStr_6589 = "_-c11"
 * @identifier _SafeStr_8288 = "_-51M"
 * @identifier _SafeStr_10162 = "_-G2P"
 * @identifier _SafeStr_10215 = "_-51L"
 */
