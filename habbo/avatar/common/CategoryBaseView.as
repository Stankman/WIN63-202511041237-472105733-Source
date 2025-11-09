package com.sulake.habbo.avatar.common
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   
   public class CategoryBaseView
   {
      
      protected var _window:_SafeCls_5986;
      
      protected var _SafeStr_6637:String = "";
      
      protected var _currentTabName:String = "";
      
      protected var _SafeStr_6558:_SafeCls_6181;
      
      protected var _SafeStr_4000:Boolean;
      
      public function CategoryBaseView(param1:_SafeCls_6181)
      {
         super();
         _SafeStr_6558 = param1;
      }
      
      public function dispose() : void
      {
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         _SafeStr_6558 = null;
         _SafeStr_4000 = false;
      }
      
      public function init() : void
      {
      }
      
      public function reset() : void
      {
         _SafeStr_6637 = "";
         _currentTabName = "";
         _SafeStr_4000 = false;
      }
      
      public function getWindowContainer() : _SafeCls_5986
      {
         if(!_SafeStr_4000)
         {
            init();
         }
         return _window;
      }
      
      public function showPalettes(param1:String, param2:int) : void
      {
         _SafeStr_6558.controller.view.gridView.showPalettes(param2);
      }
      
      protected function updateGridView(param1:String) : void
      {
         _SafeStr_6558.controller.view.gridView.initFromList(_SafeStr_6558,param1);
      }
      
      protected function activateTab(param1:String) : void
      {
         var _loc2_:IStaticBitmapWrapperWindow = null;
         if(!_window)
         {
            return;
         }
         var _loc3_:_SafeCls_5986 = _window.findChildByName(param1) as _SafeCls_5986;
         if(_loc3_)
         {
            _loc2_ = _loc3_.findChildByTag("BITMAP") as IStaticBitmapWrapperWindow;
            TabUtils.setElementImage(_loc2_,true);
         }
      }
      
      protected function inactivateTab(param1:String) : void
      {
         var _loc2_:IStaticBitmapWrapperWindow = null;
         if(!_window)
         {
            return;
         }
         var _loc3_:_SafeCls_5986 = _window.findChildByName(param1) as _SafeCls_5986;
         if(_loc3_)
         {
            _loc2_ = _loc3_.findChildByTag("BITMAP") as IStaticBitmapWrapperWindow;
            TabUtils.setElementImage(_loc2_,false);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6181 = "_-y15"
 * @identifier _SafeStr_4000 = "_-31B"
 * @identifier _SafeStr_6558 = "_-b1t"
 * @identifier _SafeStr_6637 = "_-B13"
 */
