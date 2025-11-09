package com.sulake.habbo.navigator
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events.WindowMouseEvent;
   
   public class SimpleAlertView extends AlertView
   {
      
      private var _text:String;
      
      public function SimpleAlertView(param1:_SafeCls_4297, param2:String, param3:String)
      {
         super(param1,"nav_simple_alert",param2);
         _text = param3;
      }
      
      override internal function setupAlertWindow(param1:_SafeCls_6138) : void
      {
         var _loc3_:_SafeCls_5986 = param1.content;
         ITextWindow(_loc3_.findChildByName("body_text")).text = _text;
         var _loc2_:_SafeCls_5959 = _loc3_.findChildByName("ok");
         if(_loc2_ != null)
         {
            _loc2_.addEventListener("WME_CLICK",onOk);
         }
         param1.tags.push("SimpleAlertView");
      }
      
      private function onOk(param1:WindowMouseEvent) : void
      {
         dispose();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4297 = "_-AX"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6138 = "_-pT"
 */
