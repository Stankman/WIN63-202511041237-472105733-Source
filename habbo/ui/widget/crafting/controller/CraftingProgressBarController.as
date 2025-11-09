package com.sulake.habbo.ui.widget.crafting.controller
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.ui.widget.crafting.CraftingWidget;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class CraftingProgressBarController
   {
      
      private var _SafeStr_6541:CraftingWidget;
      
      private var _SafeStr_8440:Timer;
      
      private var _SafeStr_8406:Number;
      
      public function CraftingProgressBarController(param1:CraftingWidget)
      {
         super();
         _SafeStr_6541 = param1;
         _SafeStr_8440 = new Timer(70);
         _SafeStr_8440.addEventListener("timer",onProgressTimerEvent);
      }
      
      public function dispose() : void
      {
         _SafeStr_6541 = null;
      }
      
      private function setProgress(param1:Number) : void
      {
         var _loc3_:_SafeCls_5959 = null;
         var _loc2_:_SafeCls_5959 = container.findChildByName("btn_cancel");
         if(container ? container.findChildByName("bar") : null)
         {
            _loc3_ = null.parent;
            null.width = _loc2_.width * param1;
         }
      }
      
      private function onProgressTimerEvent(param1:TimerEvent) : void
      {
         var _temp_3:* = §§findproperty(setProgress);
         var _temp_1:* = §§findproperty(_SafeStr_8406);
         setProgress(_SafeStr_8406 = _SafeStr_8406 + 0.02);
         if(_SafeStr_8406 >= 1)
         {
            hide();
            _SafeStr_6541.infoCtrl.onProgressBarComplete();
         }
      }
      
      public function hide() : void
      {
         if(_SafeStr_8440)
         {
            _SafeStr_8440.stop();
         }
         if(container)
         {
            container.visible = false;
            container.procedure = null;
         }
      }
      
      public function show() : void
      {
         _SafeStr_8440.start();
         _SafeStr_8406 = 0;
         if(container)
         {
            container.visible = true;
            container.procedure = onTriggered;
         }
      }
      
      private function onTriggered(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_DOWN")
         {
            return;
         }
         _SafeStr_6541.infoCtrl.cancelCrafting();
      }
      
      private function get container() : _SafeCls_5986
      {
         if(!_SafeStr_6541 || !_SafeStr_6541.window)
         {
            return null;
         }
         return _SafeStr_6541.window.findChildByName("progress_bar") as _SafeCls_5986;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_8406 = "_-11l"
 * @identifier _SafeStr_8440 = "_-Q1R"
 */
