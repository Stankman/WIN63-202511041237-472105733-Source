package com.sulake.habbo.avatar.effects
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.avatar.common.CategoryBaseView;
   import com.sulake.habbo.avatar.common._SafeCls_6310;
   import com.sulake.habbo.avatar.common._SafeCls_6181;
   
   public class EffectsView extends CategoryBaseView implements _SafeCls_6310
   {
      
      public function EffectsView(param1:_SafeCls_6181)
      {
         super(param1);
      }
      
      override public function init() : void
      {
         if(!_window)
         {
            _window = _SafeStr_6558.controller.view.getCategoryContainer("effects") as _SafeCls_5986;
            _window.visible = false;
         }
         if(_SafeStr_6558 && _SafeStr_6637 == "")
         {
            _SafeStr_6558.switchCategory("effects");
         }
         _SafeStr_4000 = true;
         updateGridView(_SafeStr_6637);
      }
      
      override public function reset() : void
      {
         updateGridView(_SafeStr_6637);
         _SafeStr_6558.selectPart(_SafeStr_6637,-1);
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
         param1 = param1 == "" ? _SafeStr_6637 : param1;
         _SafeStr_6637 = param1;
         if(!_SafeStr_4000)
         {
            init();
         }
         updateGridView(_SafeStr_6637);
      }
      
      public function updateSelectionVisual(param1:String, param2:int, param3:Boolean) : void
      {
         AvatarEditorGridViewEffects(_SafeStr_6558.controller.view.effectsGridView).updateSelection(param2,param3);
      }
      
      public function getGridIndex(param1:int) : int
      {
         return AvatarEditorGridViewEffects(_SafeStr_6558.controller.view.effectsGridView).getGridIndex(param1);
      }
      
      override protected function updateGridView(param1:String) : void
      {
         _SafeStr_6558.controller.view.effectsGridView.initFromList(_SafeStr_6558,param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6181 = "_-y15"
 * @identifier _SafeCls_6310 = "_-q1t"
 * @identifier _SafeStr_4000 = "_-31B"
 * @identifier _SafeStr_6558 = "_-b1t"
 * @identifier _SafeStr_6637 = "_-B13"
 */
