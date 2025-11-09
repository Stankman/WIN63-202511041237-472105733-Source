package com.sulake.core.window.components
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.utils.IMargins;
   
   public interface _SafeCls_6138 extends _SafeCls_5986
   {
      
      function get title() : ILabelWindow;
      
      function get header() : _SafeCls_6126;
      
      function get content() : _SafeCls_5986;
      
      function get margins() : IMargins;
      
      function get scaler() : IScalerWindow;
      
      function resizeToFitContent() : void;
      
      function set helpButtonAction(param1:Function) : void;
      
      function get helpPage() : String;
      
      function set helpPage(param1:String) : void;
      
      function get menuButton() : _SafeCls_6168;
      
      function get menuButtonVisible() : Boolean;
      
      function set menuButtonVisible(param1:Boolean) : *;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6126 = "_-w8"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6168 = "_-O1u"
 */
