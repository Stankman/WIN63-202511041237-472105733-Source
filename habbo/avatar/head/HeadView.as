package com.sulake.habbo.avatar.head
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.avatar.common.CategoryBaseView;
   import com.sulake.habbo.avatar.common._SafeCls_6310;
   import com.sulake.habbo.avatar.common._SafeCls_6181;
   
   public class HeadView extends CategoryBaseView implements _SafeCls_6310
   {
      
      public function HeadView(param1:_SafeCls_6181)
      {
         super(param1);
      }
      
      override public function init() : void
      {
         if(!_window)
         {
            _window = _SafeStr_6558.controller.view.getCategoryContainer("head") as _SafeCls_5986;
            _window.visible = false;
            _window.procedure = windowEventProc;
         }
         _SafeStr_4000 = true;
         if(_SafeStr_6558 && _SafeStr_6637 == "")
         {
            _SafeStr_6558.switchCategory("hr");
         }
      }
      
      public function switchCategory(param1:String) : void
      {
         if(_window == null)
         {
            return;
         }
         if(_window.disposed)
         {
            return;
         }
         inactivateTab(_currentTabName);
         param1 = param1 == "" ? _SafeStr_6637 : param1;
         switch(param1)
         {
            case "hr":
               _currentTabName = "tab_hair";
               break;
            case "ha":
               _currentTabName = "tab_hat";
               break;
            case "he":
               _currentTabName = "tab_accessories";
               break;
            case "ea":
               _currentTabName = "tab_eyewear";
               break;
            case "fa":
               _currentTabName = "tab_masks";
               break;
            default:
               throw new Error("[HeadView] Unknown item category: \"" + param1 + "\"");
         }
         _SafeStr_6637 = param1;
         activateTab(_currentTabName);
         if(!_SafeStr_4000)
         {
            init();
         }
         updateGridView(param1);
      }
      
      private function windowEventProc(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            switch(param2.name)
            {
               case "tab_hair":
                  switchCategory("hr");
                  break;
               case "tab_hat":
                  switchCategory("ha");
                  break;
               case "tab_accessories":
                  switchCategory("he");
                  break;
               case "tab_eyewear":
                  switchCategory("ea");
                  break;
               case "tab_masks":
                  switchCategory("fa");
            }
         }
         else if(param1.type == "WME_OVER")
         {
            switch(param2.name)
            {
               case "tab_hair":
               case "tab_hat":
               case "tab_accessories":
               case "tab_eyewear":
               case "tab_masks":
                  activateTab(param2.name);
            }
         }
         else if(param1.type == "WME_OUT")
         {
            switch(param2.name)
            {
               case "tab_hair":
               case "tab_hat":
               case "tab_accessories":
               case "tab_eyewear":
               case "tab_masks":
                  if(_currentTabName != param2.name)
                  {
                     inactivateTab(param2.name);
                  }
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6181 = "_-y15"
 * @identifier _SafeCls_6310 = "_-q1t"
 * @identifier _SafeStr_4000 = "_-31B"
 * @identifier _SafeStr_6558 = "_-b1t"
 * @identifier _SafeStr_6637 = "_-B13"
 */
