package com.sulake.habbo.avatar.generic
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.avatar.common.CategoryBaseView;
   import com.sulake.habbo.avatar.common._SafeCls_6310;
   import com.sulake.habbo.avatar.common._SafeCls_6181;
   
   public class BodyView extends CategoryBaseView implements _SafeCls_6310
   {
      
      private const TAB_BOY_ID:String = "tab_boy";
      
      private const TAB_GIRL_ID:String = "tab_girl";
      
      public function BodyView(param1:_SafeCls_6181)
      {
         super(param1);
         _SafeStr_6637 = "hd";
      }
      
      override public function reset() : void
      {
         super.reset();
         _SafeStr_6637 = "hd";
      }
      
      override public function init() : void
      {
         if(!_window)
         {
            _window = _SafeStr_6558.controller.view.getCategoryContainer("generic") as _SafeCls_5986;
            _window.visible = false;
            _window.procedure = windowEventProc;
         }
         updateGridView("hd");
         _SafeStr_4000 = true;
         updateGenderTab();
      }
      
      override public function getWindowContainer() : _SafeCls_5986
      {
         if(!_SafeStr_4000)
         {
            init();
         }
         updateGenderTab();
         return _window;
      }
      
      public function updateGenderTab() : void
      {
         if(_SafeStr_6558 == null)
         {
            return;
         }
         switch(_SafeStr_6558.controller.gender)
         {
            case "M":
               activateTab("tab_boy");
               inactivateTab("tab_girl");
               break;
            case "F":
               activateTab("tab_girl");
               inactivateTab("tab_boy");
         }
      }
      
      public function switchCategory(param1:String) : void
      {
         updateGenderTab();
         updateGridView(param1 == "" ? _SafeStr_6637 : param1);
      }
      
      private function windowEventProc(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            switch(param2.name)
            {
               case "tab_boy":
                  _SafeStr_6558.controller.gender = "M";
                  param1.stopPropagation();
                  break;
               case "tab_girl":
                  _SafeStr_6558.controller.gender = "F";
                  param1.stopPropagation();
            }
         }
         else if(param1.type == "WME_OVER")
         {
            switch(param2.name)
            {
               case "tab_boy":
               case "tab_girl":
                  activateTab(param2.name);
            }
         }
         else if(param1.type == "WME_OUT")
         {
            switch(param2.name)
            {
               case "tab_boy":
               case "tab_girl":
                  updateGenderTab();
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
